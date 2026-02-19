import { useState, useEffect } from 'react'
import { Users, Monitor, Key, Server, Loader, RefreshCw } from 'lucide-react'
import { getDashboardStats, getAuditLogs } from '../services/api'

function DashboardPage() {
    const [stats, setStats] = useState(null)
    const [recentLogs, setRecentLogs] = useState([])
    const [loading, setLoading] = useState(true)

    useEffect(() => {
        loadData()
    }, [])

    const loadData = async () => {
        try {
            setLoading(true)
            const [statsResult, logsResult] = await Promise.all([
                getDashboardStats(),
                getAuditLogs(10, 0)
            ])
            if (statsResult.success) {
                setStats(statsResult.stats)
            }
            if (logsResult.success) {
                setRecentLogs(logsResult.data)
            }
        } catch (err) {
            console.error('Error loading dashboard:', err)
        } finally {
            setLoading(false)
        }
    }

    const statCards = stats ? [
        {
            label: 'Sessões Ativas',
            value: stats.active_sessions || 0,
            icon: Monitor,
            iconClass: 'stat-card__icon--success'
        },
        {
            label: 'Dispositivos',
            value: stats.total_devices || 0,
            icon: Server,
            iconClass: 'stat-card__icon--warning'
        },
        {
            label: 'Códigos Ativos',
            value: stats.active_codes || 0,
            icon: Key,
            iconClass: 'stat-card__icon--primary'
        },
        {
            label: 'Logins (24h)',
            value: stats.recent_logins_24h || 0,
            icon: Users,
            iconClass: 'stat-card__icon--primary'
        }
    ] : []

    const formatDate = (dateStr) => {
        if (!dateStr) return ''
        try {
            const date = new Date(dateStr)
            const now = new Date()
            const diff = now - date

            if (diff < 60000) return 'agora'
            if (diff < 3600000) return `${Math.floor(diff / 60000)}min atrás`
            if (diff < 86400000) return `${Math.floor(diff / 3600000)}h atrás`
            return date.toLocaleDateString('pt-BR')
        } catch {
            return dateStr
        }
    }

    const getEventIcon = (type) => {
        switch (type) {
            case 'LOGIN': return '🔐'
            case 'LOGOUT': return '🚪'
            case 'FAVORITE_ADD': return '❤️'
            case 'FAVORITE_REMOVE': return '💔'
            default: return '📌'
        }
    }

    if (loading) {
        return (
            <div style={{ display: 'flex', justifyContent: 'center', alignItems: 'center', height: '300px' }}>
                <Loader className="spin" size={32} />
                <span style={{ marginLeft: '12px' }}>Carregando dashboard...</span>
            </div>
        )
    }

    return (
        <div>
            {/* Header with Refresh */}
            <div className="flex items-center justify-between mb-lg">
                <h2>Visão Geral</h2>
                <button className="btn btn-secondary" onClick={loadData}>
                    <RefreshCw size={16} />
                    Atualizar
                </button>
            </div>

            {/* Stats Grid */}
            <div className="stats-grid">
                {statCards.map((stat, index) => {
                    const Icon = stat.icon
                    return (
                        <div key={index} className="stat-card">
                            <div className="stat-card__header">
                                <div className={`stat-card__icon ${stat.iconClass}`}>
                                    <Icon size={24} />
                                </div>
                            </div>
                            <div className="stat-card__value">{stat.value}</div>
                            <div className="stat-card__label">{stat.label}</div>
                        </div>
                    )
                })}
            </div>

            {/* Two Column Layout */}
            <div style={{ display: 'grid', gridTemplateColumns: '2fr 1fr', gap: 'var(--spacing-xl)', marginTop: 'var(--spacing-xl)' }}>
                {/* Server Status */}
                <div className="card">
                    <div className="card__header">
                        <h3 className="card__title">Status dos Servidores</h3>
                    </div>
                    <div className="card__body">
                        {stats?.servers_by_status ? (
                            <div style={{ display: 'flex', gap: 'var(--spacing-lg)' }}>
                                <div style={{
                                    flex: 1,
                                    padding: 'var(--spacing-lg)',
                                    background: 'rgba(16, 185, 129, 0.1)',
                                    border: '1px solid rgba(16, 185, 129, 0.3)',
                                    borderRadius: 'var(--radius-md)',
                                    textAlign: 'center'
                                }}>
                                    <div style={{ fontSize: 'var(--font-size-2xl)', fontWeight: 700, color: 'var(--color-success)' }}>
                                        {stats.servers_by_status.active || 0}
                                    </div>
                                    <div style={{ fontSize: 'var(--font-size-sm)', color: 'var(--color-text-secondary)' }}>
                                        Ativos
                                    </div>
                                </div>
                                <div style={{
                                    flex: 1,
                                    padding: 'var(--spacing-lg)',
                                    background: 'rgba(245, 158, 11, 0.1)',
                                    border: '1px solid rgba(245, 158, 11, 0.3)',
                                    borderRadius: 'var(--radius-md)',
                                    textAlign: 'center'
                                }}>
                                    <div style={{ fontSize: 'var(--font-size-2xl)', fontWeight: 700, color: 'var(--color-warning)' }}>
                                        {stats.servers_by_status.inactive || 0}
                                    </div>
                                    <div style={{ fontSize: 'var(--font-size-sm)', color: 'var(--color-text-secondary)' }}>
                                        Inativos
                                    </div>
                                </div>
                                <div style={{
                                    flex: 1,
                                    padding: 'var(--spacing-lg)',
                                    background: 'rgba(239, 68, 68, 0.1)',
                                    border: '1px solid rgba(239, 68, 68, 0.3)',
                                    borderRadius: 'var(--radius-md)',
                                    textAlign: 'center'
                                }}>
                                    <div style={{ fontSize: 'var(--font-size-2xl)', fontWeight: 700, color: 'var(--color-error)' }}>
                                        {stats.servers_by_status.error || 0}
                                    </div>
                                    <div style={{ fontSize: 'var(--font-size-sm)', color: 'var(--color-text-secondary)' }}>
                                        Com Erro
                                    </div>
                                </div>
                            </div>
                        ) : (
                            <p className="text-muted">Nenhum servidor cadastrado</p>
                        )}
                    </div>
                </div>

                {/* Recent Activity */}
                <div className="card">
                    <div className="card__header">
                        <h3 className="card__title">Atividade Recente</h3>
                    </div>
                    <div className="card__body" style={{ padding: 0 }}>
                        {recentLogs.length === 0 ? (
                            <p className="text-muted" style={{ padding: 'var(--spacing-lg)' }}>
                                Nenhuma atividade recente
                            </p>
                        ) : (
                            <ul className="activity-list" style={{ padding: 'var(--spacing-lg)' }}>
                                {recentLogs.map((log, index) => (
                                    <li key={index} className="activity-item">
                                        <div
                                            className="activity-item__icon"
                                            style={{
                                                background: 'var(--color-bg-tertiary)',
                                                fontSize: '18px'
                                            }}
                                        >
                                            {getEventIcon(log.event_type)}
                                        </div>
                                        <div className="activity-item__content">
                                            <div className="activity-item__title">
                                                <strong>{log.event_type}</strong>
                                                {log.user_id && <span> - {log.user_id.substring(0, 8)}...</span>}
                                            </div>
                                            <div className="activity-item__time">{formatDate(log.created_at)}</div>
                                        </div>
                                    </li>
                                ))}
                            </ul>
                        )}
                    </div>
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

export default DashboardPage
