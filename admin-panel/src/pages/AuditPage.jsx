import { useState } from 'react'
import { Download, Filter, LogIn, LogOut, Play, Heart, Search, AlertTriangle, Key } from 'lucide-react'
import { mockAuditLogs } from '../data/mockData'

function AuditPage() {
    const [logs, setLogs] = useState(mockAuditLogs)
    const [typeFilter, setTypeFilter] = useState('all')

    const typeConfig = {
        LOGIN: { icon: LogIn, color: 'var(--color-success)', bg: 'rgba(16, 185, 129, 0.1)' },
        LOGOUT: { icon: LogOut, color: 'var(--color-text-muted)', bg: 'var(--color-bg-tertiary)' },
        PLAY: { icon: Play, color: 'var(--color-primary)', bg: 'rgba(99, 102, 241, 0.1)' },
        FAVORITE_ADD: { icon: Heart, color: 'var(--color-error)', bg: 'rgba(239, 68, 68, 0.1)' },
        SEARCH: { icon: Search, color: 'var(--color-info)', bg: 'rgba(59, 130, 246, 0.1)' },
        ERROR: { icon: AlertTriangle, color: 'var(--color-error)', bg: 'rgba(239, 68, 68, 0.1)' },
        CODE_CREATE: { icon: Key, color: 'var(--color-warning)', bg: 'rgba(245, 158, 11, 0.1)' }
    }

    const filteredLogs = logs.filter(log =>
        typeFilter === 'all' || log.type === typeFilter
    )

    const eventTypes = ['all', ...new Set(logs.map(l => l.type))]

    return (
        <div>
            {/* Header */}
            <div className="flex items-center justify-between mb-xl">
                <div className="flex items-center gap-md">
                    <select
                        className="form-select"
                        value={typeFilter}
                        onChange={(e) => setTypeFilter(e.target.value)}
                        style={{ width: '180px' }}
                    >
                        <option value="all">Todos os eventos</option>
                        {eventTypes.filter(t => t !== 'all').map(type => (
                            <option key={type} value={type}>{type}</option>
                        ))}
                    </select>
                    <input
                        type="date"
                        className="form-input"
                        style={{ width: '160px' }}
                    />
                </div>
                <div className="flex gap-sm">
                    <button className="btn btn-secondary">
                        <Download size={18} />
                        Exportar CSV
                    </button>
                    <button className="btn btn-secondary">
                        <Download size={18} />
                        Exportar PDF
                    </button>
                </div>
            </div>

            {/* Logs Table */}
            <div className="card">
                <div className="table-container">
                    <table className="table">
                        <thead>
                            <tr>
                                <th style={{ width: '180px' }}>Data/Hora</th>
                                <th style={{ width: '120px' }}>Tipo</th>
                                <th>Usuário</th>
                                <th>Código</th>
                                <th>Dispositivo</th>
                                <th>Detalhes</th>
                                <th>IP</th>
                            </tr>
                        </thead>
                        <tbody>
                            {filteredLogs.map(log => {
                                const config = typeConfig[log.type] || { icon: Filter, color: 'var(--color-text-muted)', bg: 'var(--color-bg-tertiary)' }
                                const Icon = config.icon
                                return (
                                    <tr key={log.id}>
                                        <td style={{ fontFamily: 'monospace', fontSize: 'var(--font-size-xs)' }}>
                                            {log.timestamp}
                                        </td>
                                        <td>
                                            <div style={{
                                                display: 'inline-flex',
                                                alignItems: 'center',
                                                gap: 'var(--spacing-xs)',
                                                padding: '4px 8px',
                                                borderRadius: 'var(--radius-sm)',
                                                background: config.bg,
                                                color: config.color,
                                                fontSize: 'var(--font-size-xs)',
                                                fontWeight: 500
                                            }}>
                                                <Icon size={12} />
                                                {log.type}
                                            </div>
                                        </td>
                                        <td style={{ fontWeight: 500 }}>{log.user}</td>
                                        <td>
                                            <code style={{
                                                background: 'var(--color-bg-tertiary)',
                                                padding: '2px 6px',
                                                borderRadius: 'var(--radius-sm)',
                                                fontSize: 'var(--font-size-xs)'
                                            }}>
                                                {log.code}
                                            </code>
                                        </td>
                                        <td className="text-muted" style={{ fontSize: 'var(--font-size-sm)' }}>
                                            {log.device}
                                        </td>
                                        <td style={{
                                            maxWidth: '250px',
                                            whiteSpace: 'nowrap',
                                            overflow: 'hidden',
                                            textOverflow: 'ellipsis',
                                            fontSize: 'var(--font-size-sm)'
                                        }}>
                                            {log.details}
                                        </td>
                                        <td style={{ fontFamily: 'monospace', fontSize: 'var(--font-size-xs)' }}>
                                            {log.ip}
                                        </td>
                                    </tr>
                                )
                            })}
                        </tbody>
                    </table>
                </div>
            </div>

            {/* Legend */}
            <div style={{
                marginTop: 'var(--spacing-xl)',
                padding: 'var(--spacing-lg)',
                background: 'var(--color-bg-secondary)',
                borderRadius: 'var(--radius-md)',
                border: '1px solid var(--color-border)'
            }}>
                <div style={{ fontSize: 'var(--font-size-sm)', color: 'var(--color-text-muted)', marginBottom: 'var(--spacing-md)' }}>
                    Tipos de eventos
                </div>
                <div style={{ display: 'flex', flexWrap: 'wrap', gap: 'var(--spacing-md)' }}>
                    {Object.entries(typeConfig).map(([type, config]) => {
                        const Icon = config.icon
                        return (
                            <div
                                key={type}
                                style={{
                                    display: 'flex',
                                    alignItems: 'center',
                                    gap: 'var(--spacing-xs)',
                                    fontSize: 'var(--font-size-xs)'
                                }}
                            >
                                <Icon size={14} style={{ color: config.color }} />
                                <span>{type}</span>
                            </div>
                        )
                    })}
                </div>
            </div>
        </div>
    )
}

export default AuditPage
