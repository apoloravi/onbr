import { useState, useEffect } from 'react'
import { Plus, Edit, Trash2, CheckCircle, XCircle, Clock, Ban, X, Copy, Loader } from 'lucide-react'
import { getActivationCodes, createActivationCode, updateActivationCode, deleteActivationCode, getXtreamServers } from '../services/api'

function CodesPage() {
    const [codes, setCodes] = useState([])
    const [servers, setServers] = useState([])
    const [loading, setLoading] = useState(true)
    const [filter, setFilter] = useState('all')
    const [searchQuery, setSearchQuery] = useState('')
    const [showModal, setShowModal] = useState(false)
    const [editingCode, setEditingCode] = useState(null)
    const [saving, setSaving] = useState(false)
    const [error, setError] = useState('')
    const [formData, setFormData] = useState({
        code: '',
        xtream_server_id: '',
        max_devices: 2,
        expiration_date: '',
        notes: ''
    })

    useEffect(() => {
        loadData()
    }, [])

    const loadData = async () => {
        try {
            setLoading(true)
            const [codesResult, serversResult] = await Promise.all([
                getActivationCodes(),
                getXtreamServers()
            ])
            if (codesResult.success) {
                setCodes(codesResult.data)
            }
            if (serversResult.success) {
                setServers(serversResult.data)
            }
        } catch (err) {
            console.error('Error loading data:', err)
        } finally {
            setLoading(false)
        }
    }

    const filteredCodes = codes.filter(code => {
        const matchesFilter = filter === 'all' || code.status === filter
        const matchesSearch = code.code.toLowerCase().includes(searchQuery.toLowerCase()) ||
            code.notes?.toLowerCase().includes(searchQuery.toLowerCase())
        return matchesFilter && matchesSearch
    })

    const statusConfig = {
        active: { label: 'Ativo', class: 'badge--success', icon: CheckCircle },
        expired: { label: 'Expirado', class: 'badge--warning', icon: Clock },
        blocked: { label: 'Bloqueado', class: 'badge--error', icon: Ban },
        inactive: { label: 'Inativo', class: 'badge--default', icon: XCircle }
    }

    const generateCode = () => {
        const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
        let code = ''
        for (let i = 0; i < 6; i++) {
            code += chars.charAt(Math.floor(Math.random() * chars.length))
        }
        setFormData({ ...formData, code })
    }

    const openCreateModal = () => {
        setEditingCode(null)
        setFormData({
            code: '',
            xtream_server_id: servers[0]?.id || '',
            max_devices: 2,
            expiration_date: '',
            notes: ''
        })
        setShowModal(true)
        setError('')
    }

    const openEditModal = (code) => {
        setEditingCode(code)
        setFormData({
            code: code.code,
            xtream_server_id: code.xtream_server_id,
            max_devices: code.max_devices,
            expiration_date: code.expiration_date ? code.expiration_date.split('T')[0] : '',
            notes: code.notes || ''
        })
        setShowModal(true)
        setError('')
    }

    const handleSubmit = async (e) => {
        e.preventDefault()
        setSaving(true)
        setError('')

        try {
            if (editingCode) {
                const result = await updateActivationCode(editingCode.id, {
                    max_devices: parseInt(formData.max_devices),
                    expiration_date: formData.expiration_date || null,
                    notes: formData.notes || null
                })
                if (result.success) {
                    await loadData()
                    setShowModal(false)
                }
            } else {
                const result = await createActivationCode({
                    code: formData.code,
                    xtream_server_id: formData.xtream_server_id,
                    max_devices: parseInt(formData.max_devices),
                    expiration_date: formData.expiration_date || null,
                    notes: formData.notes || null
                })
                if (result.success) {
                    await loadData()
                    setShowModal(false)
                }
            }
        } catch (err) {
            console.error('Error saving code:', err)
            setError(err.response?.data?.message || 'Erro ao salvar código')
        } finally {
            setSaving(false)
        }
    }

    const handleDelete = async (id) => {
        if (!confirm('Excluir código? Todas as sessões ativas serão encerradas.')) return

        try {
            const result = await deleteActivationCode(id)
            if (result.success) {
                setCodes(prev => prev.filter(c => c.id !== id))
            }
        } catch (err) {
            console.error('Error deleting code:', err)
            alert(err.response?.data?.message || 'Erro ao excluir código')
        }
    }

    const copyCode = (code) => {
        navigator.clipboard.writeText(code)
        alert('Código copiado!')
    }

    const formatDate = (dateStr) => {
        if (!dateStr) return 'Sem expiração'
        try {
            return new Date(dateStr).toLocaleDateString('pt-BR')
        } catch {
            return dateStr
        }
    }

    if (loading) {
        return (
            <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', height: '300px' }}>
                <Loader className="spin" size={32} />
                <span style={{ marginLeft: '12px' }}>Carregando códigos...</span>
            </div>
        )
    }

    return (
        <div>
            {/* Header */}
            <div className="flex items-center justify-between mb-xl">
                <div className="flex items-center gap-md">
                    <input
                        type="text"
                        className="form-input"
                        placeholder="Buscar código..."
                        value={searchQuery}
                        onChange={(e) => setSearchQuery(e.target.value)}
                        style={{ width: '250px' }}
                    />
                    <select
                        className="form-select"
                        value={filter}
                        onChange={(e) => setFilter(e.target.value)}
                        style={{ width: '150px' }}
                    >
                        <option value="all">Todos</option>
                        <option value="active">Ativos</option>
                        <option value="expired">Expirados</option>
                        <option value="blocked">Bloqueados</option>
                    </select>
                </div>
                <button className="btn btn-primary" onClick={openCreateModal}>
                    <Plus size={18} />
                    Novo Código
                </button>
            </div>

            {/* Stats */}
            <div className="flex gap-lg mb-lg">
                <div className="card" style={{ padding: '12px 20px', display: 'flex', alignItems: 'center', gap: '8px' }}>
                    <CheckCircle size={18} color="var(--color-success)" />
                    <span>{codes.filter(c => c.status === 'active').length} ativos</span>
                </div>
                <div className="card" style={{ padding: '12px 20px', display: 'flex', alignItems: 'center', gap: '8px' }}>
                    <Clock size={18} color="var(--color-warning)" />
                    <span>{codes.filter(c => c.status === 'expired').length} expirados</span>
                </div>
                <div className="card" style={{ padding: '12px 20px', display: 'flex', alignItems: 'center', gap: '8px' }}>
                    <Ban size={18} color="var(--color-error)" />
                    <span>{codes.filter(c => c.status === 'blocked').length} bloqueados</span>
                </div>
            </div>

            {/* Codes Table */}
            <div className="card">
                <div className="table-container">
                    <table className="table">
                        <thead>
                            <tr>
                                <th>Código</th>
                                <th>Servidor</th>
                                <th>Status</th>
                                <th>Dispositivos</th>
                                <th>Expiração</th>
                                <th>Notas</th>
                                <th>Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            {filteredCodes.length === 0 ? (
                                <tr>
                                    <td colSpan={7} style={{ textAlign: 'center', padding: '40px' }}>
                                        Nenhum código encontrado
                                    </td>
                                </tr>
                            ) : (
                                filteredCodes.map(code => {
                                    const status = statusConfig[code.status] || statusConfig.inactive
                                    const StatusIcon = status.icon
                                    return (
                                        <tr key={code.id}>
                                            <td>
                                                <div className="flex items-center gap-sm">
                                                    <code style={{
                                                        background: 'var(--color-bg-tertiary)',
                                                        padding: '4px 8px',
                                                        borderRadius: 'var(--radius-sm)',
                                                        fontWeight: 600
                                                    }}>
                                                        {code.code}
                                                    </code>
                                                    <button
                                                        className="btn btn-icon btn-secondary btn-sm"
                                                        onClick={() => copyCode(code.code)}
                                                        title="Copiar"
                                                    >
                                                        <Copy size={14} />
                                                    </button>
                                                </div>
                                            </td>
                                            <td>{code.server_name || 'N/A'}</td>
                                            <td>
                                                <span className={`badge ${status.class}`}>
                                                    <StatusIcon size={12} />
                                                    {status.label}
                                                </span>
                                            </td>
                                            <td>0/{code.max_devices}</td>
                                            <td>{formatDate(code.expiration_date)}</td>
                                            <td style={{ maxWidth: '200px' }}>
                                                <span className="text-muted" style={{
                                                    whiteSpace: 'nowrap',
                                                    overflow: 'hidden',
                                                    textOverflow: 'ellipsis',
                                                    display: 'block'
                                                }}>
                                                    {code.notes || '-'}
                                                </span>
                                            </td>
                                            <td>
                                                <div className="flex gap-sm">
                                                    <button
                                                        className="btn btn-secondary btn-sm"
                                                        onClick={() => openEditModal(code)}
                                                    >
                                                        <Edit size={14} />
                                                    </button>
                                                    <button
                                                        className="btn btn-danger btn-sm"
                                                        onClick={() => handleDelete(code.id)}
                                                    >
                                                        <Trash2 size={14} />
                                                    </button>
                                                </div>
                                            </td>
                                        </tr>
                                    )
                                })
                            )}
                        </tbody>
                    </table>
                </div>
            </div>

            {/* Modal */}
            {showModal && (
                <div className="modal-overlay" onClick={() => setShowModal(false)}>
                    <div className="modal" onClick={e => e.stopPropagation()}>
                        <div className="modal__header">
                            <h3 className="modal__title">
                                {editingCode ? 'Editar Código' : 'Novo Código'}
                            </h3>
                            <button className="btn btn-icon btn-secondary" onClick={() => setShowModal(false)}>
                                <X size={18} />
                            </button>
                        </div>
                        <form onSubmit={handleSubmit}>
                            <div className="modal__body">
                                {error && (
                                    <div className="alert alert--error" style={{ marginBottom: '16px' }}>
                                        {error}
                                    </div>
                                )}
                                {!editingCode && (
                                    <>
                                        <div className="form-group">
                                            <label className="form-label">Servidor</label>
                                            <select
                                                className="form-select"
                                                value={formData.xtream_server_id}
                                                onChange={(e) => setFormData({ ...formData, xtream_server_id: e.target.value })}
                                                required
                                            >
                                                <option value="">Selecione...</option>
                                                {servers.map(server => (
                                                    <option key={server.id} value={server.id}>{server.name}</option>
                                                ))}
                                            </select>
                                        </div>
                                        <div className="form-group">
                                            <label className="form-label">Código</label>
                                            <div className="flex gap-sm">
                                                <input
                                                    type="text"
                                                    className="form-input"
                                                    placeholder="ABC123"
                                                    value={formData.code}
                                                    onChange={(e) => setFormData({ ...formData, code: e.target.value.toUpperCase() })}
                                                    required
                                                    style={{ flex: 1 }}
                                                />
                                                <button type="button" className="btn btn-secondary" onClick={generateCode}>
                                                    Gerar
                                                </button>
                                            </div>
                                        </div>
                                    </>
                                )}
                                <div className="form-group">
                                    <label className="form-label">Limite de Dispositivos</label>
                                    <input
                                        type="number"
                                        className="form-input"
                                        min="1"
                                        max="10"
                                        value={formData.max_devices}
                                        onChange={(e) => setFormData({ ...formData, max_devices: e.target.value })}
                                        required
                                    />
                                </div>
                                <div className="form-group">
                                    <label className="form-label">Data de Expiração</label>
                                    <input
                                        type="date"
                                        className="form-input"
                                        value={formData.expiration_date}
                                        onChange={(e) => setFormData({ ...formData, expiration_date: e.target.value })}
                                    />
                                    <small className="text-muted">Deixe vazio para sem expiração</small>
                                </div>
                                <div className="form-group">
                                    <label className="form-label">Notas</label>
                                    <input
                                        type="text"
                                        className="form-input"
                                        placeholder="Cliente João Silva"
                                        value={formData.notes}
                                        onChange={(e) => setFormData({ ...formData, notes: e.target.value })}
                                    />
                                </div>
                            </div>
                            <div className="modal__footer">
                                <button type="button" className="btn btn-secondary" onClick={() => setShowModal(false)}>
                                    Cancelar
                                </button>
                                <button type="submit" className="btn btn-primary" disabled={saving}>
                                    {saving && <Loader size={16} className="spin" />}
                                    {editingCode ? 'Salvar' : 'Criar'}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            )}

            <style>{`
                .spin {
                    animation: spin 1s linear infinite;
                }
                @keyframes spin {
                    from { transform: rotate(0deg); }
                    to { transform: rotate(360deg); }
                }
            `}</style>
        </div>
    )
}

export default CodesPage
