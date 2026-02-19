import { useState, useEffect } from 'react'
import { RefreshCw, Ban, CheckCircle, XCircle, Loader, Monitor, Smartphone, Laptop } from 'lucide-react'
import { getActiveSessions, terminateSession } from '../services/api'

function UsersPage() {
    const [sessions, setSessions] = useState([])
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')

    useEffect(() => {
        loadSessions()
    }, [])

    const loadSessions = async () => {
        try {
            setLoading(true)
            setError('')
            const result = await getActiveSessions()
            if (result.success) {
                setSessions(result.data || [])
            }
        } catch (err) {
            console.error('Error loading sessions:', err)
            setError('Erro ao carregar sessões')
        } finally {
            setLoading(false)
        }
    }

    const handleTerminate = async (id) => {
        if (!confirm('Tem certeza que deseja encerrar esta sessão?')) return

        try {
            const result = await terminateSession(id)
            if (result.success) {
                setSessions(prev => prev.filter(s => s.id !== id))
            }
        } catch (err) {
            console.error('Error terminating session:', err)
            alert('Erro ao encerrar sessão')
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

    const getPlatformIcon = (platform) => {
        switch (platform) {
            case 'webos':
            case 'tizen':
                return <Monitor size={16} />
            case 'roku':
                return <Laptop size={16} />
            default:
                return <Smartphone size={16} />
        }
    }

    if (loading) {
        return (
            <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', height: '300px' }}>
                <Loader className="spin" size={32} />
                <span style={{ marginLeft: '12px' }}>Carregando sessões...</span>
            </div>
        )
    }

    return (
        <div>
            {/* Header */}
            <div className="flex items-center justify-between mb-xl">
                <div>
                    <p className="text-muted">Usuários conectados ao sistema (sessões ativas)</p>
                </div>
                <button className="btn btn-secondary" onClick={loadSessions}>
                    <RefreshCw size={18} />
                    Atualizar
                </button>
            </div>

            {error && (
                <div className="alert alert--error" style={{ marginBottom: '16px' }}>
                    {error}
                </div>
            )}

            {/* Sessions Table */}
            <div className="card">
                <div className="table-container">
                    <table className="table">
                        <thead>
                            <tr>
                                <th>Usuário</th>
                                <th>Servidor</th>
                                <th>Dispositivo</th>
                                <th>Plataforma</th>
                                <th>Último Acesso</th>
                                <th>Status</th>
                                <th>Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            {sessions.length === 0 ? (
                                <tr>
                                    <td colSpan={7} style={{ textAlign: 'center', padding: '40px' }}>
                                        <p className="text-muted">Nenhuma sessão ativa</p>
                                    </td>
                                </tr>
                            ) : (
                                sessions.map(session => (
                                    <tr key={session.id}>
                                        <td>
                                            <div style={{ display: 'flex', alignItems: 'center', gap: 'var(--spacing-md)' }}>
                                                <div style={{
                                                    width: 36,
                                                    height: 36,
                                                    background: 'var(--gradient-primary)',
                                                    borderRadius: '50%',
                                                    display: 'flex',
                                                    alignItems: 'center',
                                                    justifyContent: 'center',
                                                    color: 'white',
                                                    fontWeight: 600,
                                                    fontSize: 'var(--font-size-sm)'
                                                }}>
                                                    {session.user_id?.charAt(0).toUpperCase() || '?'}
                                                </div>
                                                <div>
                                                    <div style={{ fontWeight: 500 }}>{session.user_id}</div>
                                                    <div style={{ fontSize: 'var(--font-size-xs)', color: 'var(--color-text-muted)' }}>
                                                        {session.ip_address || 'IP desconhecido'}
                                                    </div>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            {session.server_code ? (
                                                <code style={{
                                                    background: 'var(--color-bg-tertiary)',
                                                    padding: '2px 6px',
                                                    borderRadius: 'var(--radius-sm)',
                                                    fontSize: 'var(--font-size-xs)'
                                                }}>
                                                    {session.server_code}
                                                </code>
                                            ) : (
                                                <span className="text-muted">{session.server_name || '-'}</span>
                                            )}
                                        </td>
                                        <td>
                                            <span style={{ fontSize: 'var(--font-size-sm)' }}>
                                                {session.model || 'Dispositivo desconhecido'}
                                            </span>
                                        </td>
                                        <td>
                                            <span className="flex items-center gap-sm">
                                                {getPlatformIcon(session.platform)}
                                                {session.platform || 'web'}
                                            </span>
                                        </td>
                                        <td className="text-muted" style={{ fontSize: 'var(--font-size-sm)' }}>
                                            {formatDate(session.last_activity)}
                                        </td>
                                        <td>
                                            <span className="badge badge--success">
                                                <CheckCircle size={12} /> Ativo
                                            </span>
                                        </td>
                                        <td>
                                            <button
                                                className="btn btn-danger btn-sm"
                                                title="Encerrar Sessão"
                                                onClick={() => handleTerminate(session.id)}
                                            >
                                                <Ban size={14} />
                                            </button>
                                        </td>
                                    </tr>
                                ))
                            )}
                        </tbody>
                    </table>
                </div>
            </div>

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

export default UsersPage
