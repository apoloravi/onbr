import { useState, useEffect } from 'react'
import { Plus, Edit, Trash2, CheckCircle, XCircle, RefreshCw, ExternalLink, X, Loader, Tv, Film, Monitor, Radio } from 'lucide-react'
import api, { getXtreamServers, createXtreamServer, updateXtreamServer, deleteXtreamServer, testXtreamServer } from '../services/api'

function ServersPage() {
    const [servers, setServers] = useState([])
    const [loading, setLoading] = useState(true)
    const [showModal, setShowModal] = useState(false)
    const [editingServer, setEditingServer] = useState(null)
    const [formData, setFormData] = useState({ name: '', url: '', server_code: '', test_username: '', test_password: '', description: '', status: 'active' })
    const [saving, setSaving] = useState(false)
    const [testingId, setTestingId] = useState(null)
    const [error, setError] = useState('')
    const [serverStats, setServerStats] = useState({}) // { [serverId]: stats }

    // Load servers on mount
    useEffect(() => {
        loadServers()
    }, [])

    const loadServers = async () => {
        try {
            setLoading(true)
            const result = await getXtreamServers()
            if (result.success) {
                setServers(result.data)
            }
        } catch (err) {
            console.error('Error loading servers:', err)
            setError('Erro ao carregar servidores')
        } finally {
            setLoading(false)
        }
    }

    const openCreateModal = () => {
        setEditingServer(null)
        setFormData({ name: '', url: '', server_code: '', test_username: '', test_password: '', description: '', status: 'active' })
        setShowModal(true)
        setError('')
    }

    const openEditModal = (server) => {
        setEditingServer(server)
        setFormData({
            name: server.name,
            url: server.url,
            server_code: server.server_code || '',
            test_username: server.test_username || '',
            test_password: server.test_password || '',
            description: server.description || '',
            status: server.status
        })
        setShowModal(true)
        setError('')
    }

    const handleSubmit = async (e) => {
        e.preventDefault()
        setSaving(true)
        setError('')

        try {
            if (editingServer) {
                const result = await updateXtreamServer(editingServer.id, formData)
                if (result.success) {
                    await loadServers()
                    setShowModal(false)
                }
            } else {
                const result = await createXtreamServer(formData)
                if (result.success) {
                    await loadServers()
                    setShowModal(false)
                }
            }
        } catch (err) {
            console.error('Error saving server:', err)
            setError(err.response?.data?.message || 'Erro ao salvar servidor')
        } finally {
            setSaving(false)
        }
    }

    const handleDelete = async (id) => {
        if (!confirm('Tem certeza que deseja excluir este servidor?')) return

        try {
            const result = await deleteXtreamServer(id)
            if (result.success) {
                setServers(prev => prev.filter(s => s.id !== id))
            }
        } catch (err) {
            console.error('Error deleting server:', err)
            alert(err.response?.data?.message || 'Erro ao excluir servidor')
        }
    }

    const handleTestConnection = async (server) => {
        setTestingId(server.id)
        try {
            const result = await testXtreamServer(server.url)
            if (result.success) {
                alert(`✅ Conexão OK! Tempo de resposta: ${result.responseTime}ms`)
            } else {
                alert(`❌ Falha na conexão: ${result.error}`)
            }
        } catch (err) {
            console.error('Error testing server:', err)
            alert('❌ Erro ao testar conexão')
        } finally {
            setTestingId(null)
        }
    }

    const handleLoadStats = async (server) => {
        setTestingId(server.id)
        try {
            const response = await api.get(`/admin/servers/${server.id}/stats`)
            if (response.data.success) {
                setServerStats(prev => ({
                    ...prev,
                    [server.id]: response.data.stats
                }))
                await loadServers() // Refresh to update last_health_check
            }
        } catch (err) {
            console.error('Error loading stats:', err)
            alert(err.response?.data?.message || '❌ Erro ao carregar estatísticas')
        } finally {
            setTestingId(null)
        }
    }

    const formatDate = (dateStr) => {
        if (!dateStr) return 'Nunca'
        try {
            return new Date(dateStr).toLocaleString('pt-BR')
        } catch {
            return dateStr
        }
    }

    if (loading) {
        return (
            <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', height: '300px' }}>
                <Loader className="spin" size={32} />
                <span style={{ marginLeft: '12px' }}>Carregando servidores...</span>
            </div>
        )
    }

    return (
        <div>
            {/* Header */}
            <div className="flex items-center justify-between mb-xl">
                <div>
                    <p className="text-muted">Gerencie seus servidores Xtream Codes</p>
                </div>
                <button className="btn btn-primary" onClick={openCreateModal}>
                    <Plus size={18} />
                    Novo Servidor
                </button>
            </div>

            {/* Servers List */}
            {servers.length === 0 ? (
                <div className="card">
                    <div className="card__body" style={{ textAlign: 'center', padding: '60px' }}>
                        <p className="text-muted">Nenhum servidor cadastrado</p>
                        <button className="btn btn-primary" onClick={openCreateModal} style={{ marginTop: '16px' }}>
                            <Plus size={18} />
                            Adicionar Primeiro Servidor
                        </button>
                    </div>
                </div>
            ) : (
                <div style={{ display: 'grid', gap: 'var(--spacing-lg)' }}>
                    {servers.map(server => (
                        <div key={server.id} className="card">
                            <div className="card__body">
                                <div style={{ display: 'flex', alignItems: 'flex-start', justifyContent: 'space-between' }}>
                                    <div style={{ flex: 1 }}>
                                        <div style={{ display: 'flex', alignItems: 'center', gap: 'var(--spacing-md)', marginBottom: 'var(--spacing-sm)' }}>
                                            <h3 style={{ fontSize: 'var(--font-size-lg)', fontWeight: 600 }}>{server.name}</h3>
                                            <span className={`badge ${server.status === 'active' ? 'badge--success' : server.status === 'error' ? 'badge--error' : 'badge--warning'}`}>
                                                {server.status === 'active' ? (
                                                    <><CheckCircle size={12} /> Ativo</>
                                                ) : server.status === 'error' ? (
                                                    <><XCircle size={12} /> Erro</>
                                                ) : (
                                                    <><XCircle size={12} /> Inativo</>
                                                )}
                                            </span>
                                        </div>

                                        <div style={{ display: 'flex', alignItems: 'center', gap: 'var(--spacing-sm)', marginBottom: 'var(--spacing-md)' }}>
                                            <code style={{
                                                background: 'var(--color-bg-tertiary)',
                                                padding: '4px 8px',
                                                borderRadius: 'var(--radius-sm)',
                                                fontSize: 'var(--font-size-sm)'
                                            }}>
                                                {server.url}
                                            </code>
                                            <a href={server.url} target="_blank" rel="noopener noreferrer" style={{ color: 'var(--color-primary)' }}>
                                                <ExternalLink size={14} />
                                            </a>
                                            {server.server_code && (
                                                <span style={{
                                                    background: 'var(--color-primary-light)',
                                                    color: 'var(--color-primary)',
                                                    padding: '4px 10px',
                                                    borderRadius: 'var(--radius-sm)',
                                                    fontSize: 'var(--font-size-sm)',
                                                    fontWeight: 600,
                                                    marginLeft: '8px'
                                                }}>
                                                    Código: {server.server_code}
                                                </span>
                                            )}
                                        </div>

                                        {server.description && (
                                            <p style={{ color: 'var(--color-text-secondary)', fontSize: 'var(--font-size-sm)', marginBottom: 'var(--spacing-md)' }}>
                                                {server.description}
                                            </p>
                                        )}

                                        <div style={{ display: 'flex', gap: 'var(--spacing-xl)', fontSize: 'var(--font-size-sm)' }}>
                                            <div>
                                                <span className="text-muted">Última verificação: </span>
                                                <span>{formatDate(server.last_health_check)}</span>
                                            </div>
                                            <div>
                                                <span className="text-muted">Criado em: </span>
                                                <span>{formatDate(server.created_at)}</span>
                                            </div>
                                        </div>

                                        {/* Server Stats Display */}
                                        {serverStats[server.id] && (
                                            <div style={{
                                                marginTop: 'var(--spacing-md)',
                                                padding: 'var(--spacing-md)',
                                                background: 'var(--color-bg-tertiary)',
                                                borderRadius: 'var(--radius-md)',
                                                border: '1px solid var(--color-border)'
                                            }}>
                                                <div style={{
                                                    display: 'grid',
                                                    gridTemplateColumns: 'repeat(4, 1fr)',
                                                    gap: 'var(--spacing-md)',
                                                    fontSize: 'var(--font-size-sm)'
                                                }}>
                                                    <div style={{ textAlign: 'center' }}>
                                                        <Tv size={18} style={{ marginBottom: '4px', color: 'var(--color-primary)' }} />
                                                        <div style={{ fontSize: 'var(--font-size-xl)', fontWeight: 700, color: 'var(--color-primary)' }}>
                                                            {serverStats[server.id].total_channels}
                                                        </div>
                                                        <div className="text-muted">Canais TV</div>
                                                    </div>
                                                    <div style={{ textAlign: 'center' }}>
                                                        <Film size={18} style={{ marginBottom: '4px', color: 'var(--color-success)' }} />
                                                        <div style={{ fontSize: 'var(--font-size-xl)', fontWeight: 700, color: 'var(--color-success)' }}>
                                                            {serverStats[server.id].total_movies}
                                                        </div>
                                                        <div className="text-muted">Filmes</div>
                                                    </div>
                                                    <div style={{ textAlign: 'center' }}>
                                                        <Monitor size={18} style={{ marginBottom: '4px', color: 'var(--color-warning)' }} />
                                                        <div style={{ fontSize: 'var(--font-size-xl)', fontWeight: 700, color: 'var(--color-warning)' }}>
                                                            {serverStats[server.id].total_series}
                                                        </div>
                                                        <div className="text-muted">Séries</div>
                                                    </div>
                                                    <div style={{ textAlign: 'center' }}>
                                                        <Radio size={18} style={{ marginBottom: '4px', color: 'var(--color-info)' }} />
                                                        <div style={{ fontSize: 'var(--font-size-xl)', fontWeight: 700, color: 'var(--color-info)' }}>
                                                            {serverStats[server.id].total_radio}
                                                        </div>
                                                        <div className="text-muted">Rádios</div>
                                                    </div>
                                                </div>
                                                <div style={{ marginTop: 'var(--spacing-sm)', textAlign: 'center', fontSize: 'var(--font-size-xs)', color: 'var(--color-text-muted)' }}>
                                                    Total: {serverStats[server.id].total_content} itens
                                                </div>
                                            </div>
                                        )}
                                    </div>

                                    <div style={{ display: 'flex', gap: 'var(--spacing-sm)' }}>
                                        <button
                                            className="btn btn-secondary btn-sm"
                                            title="Carregar Estatísticas"
                                            onClick={() => handleLoadStats(server)}
                                            disabled={testingId === server.id}
                                        >
                                            {testingId === server.id ? (
                                                <Loader size={16} className="spin" />
                                            ) : (
                                                <RefreshCw size={16} />
                                            )}
                                        </button>
                                        <button className="btn btn-secondary btn-sm" onClick={() => openEditModal(server)}>
                                            <Edit size={16} />
                                        </button>
                                        <button className="btn btn-danger btn-sm" onClick={() => handleDelete(server.id)}>
                                            <Trash2 size={16} />
                                        </button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    ))}
                </div>
            )}

            {/* Modal */}
            {showModal && (
                <div className="modal-overlay" onClick={() => setShowModal(false)}>
                    <div className="modal" onClick={e => e.stopPropagation()}>
                        <div className="modal__header">
                            <h3 className="modal__title">
                                {editingServer ? 'Editar Servidor' : 'Novo Servidor'}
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
                                <div className="form-group">
                                    <label className="form-label">Nome</label>
                                    <input
                                        type="text"
                                        className="form-input"
                                        placeholder="Servidor Principal"
                                        value={formData.name}
                                        onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                                        required
                                    />
                                </div>
                                <div className="form-group">
                                    <label className="form-label">URL Base</label>
                                    <input
                                        type="url"
                                        className="form-input"
                                        placeholder="http://xtream.exemplo.com"
                                        value={formData.url}
                                        onChange={(e) => setFormData({ ...formData, url: e.target.value })}
                                        required
                                    />
                                </div>
                                <div className="form-group">
                                    <label className="form-label">Código do Servidor</label>
                                    <input
                                        type="text"
                                        className="form-input"
                                        placeholder="00759"
                                        value={formData.server_code}
                                        onChange={(e) => setFormData({ ...formData, server_code: e.target.value.toUpperCase() })}
                                    />
                                    <small className="text-muted">Código que os clientes digitam para acessar este servidor</small>
                                </div>
                                <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: '16px' }}>
                                    <div className="form-group">
                                        <label className="form-label">Usuário de Teste (Opcional)</label>
                                        <input
                                            type="text"
                                            className="form-input"
                                            placeholder="usuario_teste"
                                            value={formData.test_username || ''}
                                            onChange={(e) => setFormData({ ...formData, test_username: e.target.value })}
                                        />
                                    </div>
                                    <div className="form-group">
                                        <label className="form-label">Senha de Teste (Opcional)</label>
                                        <input
                                            type="text"
                                            className="form-input"
                                            placeholder="senha_teste"
                                            value={formData.test_password || ''}
                                            onChange={(e) => setFormData({ ...formData, test_password: e.target.value })}
                                        />
                                    </div>
                                </div>
                                <small className="text-muted" style={{ marginTop: '-12px', display: 'block', marginBottom: '16px' }}>
                                    Credenciais opcionais para visualizar o catálogo deste servidor no painel admin
                                </small>
                                <div className="form-group">
                                    <label className="form-label">Descrição</label>
                                    <input
                                        type="text"
                                        className="form-input"
                                        placeholder="Descrição do servidor"
                                        value={formData.description}
                                        onChange={(e) => setFormData({ ...formData, description: e.target.value })}
                                    />
                                </div>
                                <div className="form-group">
                                    <label className="form-label">Status</label>
                                    <select
                                        className="form-select"
                                        value={formData.status}
                                        onChange={(e) => setFormData({ ...formData, status: e.target.value })}
                                    >
                                        <option value="active">Ativo</option>
                                        <option value="inactive">Inativo</option>
                                    </select>
                                </div>
                            </div>
                            <div className="modal__footer">
                                <button type="button" className="btn btn-secondary" onClick={() => setShowModal(false)}>
                                    Cancelar
                                </button>
                                <button type="submit" className="btn btn-primary" disabled={saving}>
                                    {saving ? <Loader size={16} className="spin" /> : null}
                                    {editingServer ? 'Salvar' : 'Criar'}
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

export default ServersPage
