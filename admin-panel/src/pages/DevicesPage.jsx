import { useState, useEffect } from 'react'
import { Monitor, Wifi, WifiOff, Ban, LogOut, Eye, X, Loader } from 'lucide-react'
import { getDevices, getActiveSessions, terminateSession } from '../services/api'

function DevicesPage() {
    const [devices, setDevices] = useState([])
    const [sessions, setSessions] = useState([])
    const [loading, setLoading] = useState(true)
    const [filter, setFilter] = useState('all')
    const [selectedDevice, setSelectedDevice] = useState(null)

    useEffect(() => {
        loadData()
    }, [])

    const loadData = async () => {
        try {
            setLoading(true)
            const [devResult, sessResult] = await Promise.all([
                getDevices(),
                getActiveSessions()
            ])
            if (devResult.success) {
                setDevices(devResult.data)
            }
            if (sessResult.success) {
                setSessions(sessResult.data)
            }
        } catch (err) {
            console.error('Error loading data:', err)
        } finally {
            setLoading(false)
        }
    }

    // Merge devices with sessions for display
    const devicesWithSessions = devices.map(device => {
        const activeSession = sessions.find(s => s.device_id === device.id)
        return {
            ...device,
            online: !!activeSession,
            session: activeSession
        }
    })

    const filteredDevices = devicesWithSessions.filter(device => {
        if (filter === 'all') return true
        if (filter === 'online') return device.online
        if (filter === 'offline') return !device.online
        return true
    })

    const handleDisconnect = async (sessionId) => {
        if (!confirm('Desconectar esta sessão?')) return
        try {
            const result = await terminateSession(sessionId)
            if (result.success) {
                await loadData()
            }
        } catch (err) {
            console.error('Error disconnecting:', err)
            alert('Erro ao desconectar')
        }
    }

    const formatDate = (dateStr) => {
        if (!dateStr) return 'N/A'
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
                <span style={{ marginLeft: '12px' }}>Carregando dispositivos...</span>
            </div>
        )
    }

    return (
        <div>
            {/* Header */}
            <div className="flex items-center justify-between mb-xl">
                <div className="flex items-center gap-md">
                    <select
                        className="form-select"
                        value={filter}
                        onChange={(e) => setFilter(e.target.value)}
                        style={{ width: '150px' }}
                    >
                        <option value="all">Todos ({devices.length})</option>
                        <option value="online">Online ({devicesWithSessions.filter(d => d.online).length})</option>
                        <option value="offline">Offline ({devicesWithSessions.filter(d => !d.online).length})</option>
                    </select>
                </div>
                <div className="flex items-center gap-sm">
                    <span className="badge badge--success">
                        <Wifi size={12} /> {sessions.length} sessões ativas
                    </span>
                </div>
            </div>

            {/* Devices Table */}
            <div className="card">
                <div className="table-container">
                    <table className="table">
                        <thead>
                            <tr>
                                <th>Dispositivo</th>
                                <th>Device Key</th>
                                <th>Plataforma</th>
                                <th>Status</th>
                                <th>Última Atividade</th>
                                <th>Ações</th>
                            </tr>
                        </thead>
                        <tbody>
                            {filteredDevices.length === 0 ? (
                                <tr>
                                    <td colSpan={6} style={{ textAlign: 'center', padding: '40px' }}>
                                        Nenhum dispositivo encontrado
                                    </td>
                                </tr>
                            ) : (
                                filteredDevices.map(device => (
                                    <tr key={device.id}>
                                        <td>
                                            <div style={{ display: 'flex', alignItems: 'center', gap: 'var(--spacing-md)' }}>
                                                <div style={{
                                                    width: 40,
                                                    height: 40,
                                                    background: 'var(--color-bg-tertiary)',
                                                    borderRadius: 'var(--radius-md)',
                                                    display: 'flex',
                                                    alignItems: 'center',
                                                    justifyContent: 'center'
                                                }}>
                                                    <Monitor size={20} />
                                                </div>
                                                <div>
                                                    <div style={{ fontWeight: 500 }}>{device.model || 'Desconhecido'}</div>
                                                    <div style={{ fontSize: 'var(--font-size-xs)', color: 'var(--color-text-muted)' }}>
                                                        v{device.app_version || '?'}
                                                    </div>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <code style={{
                                                background: 'var(--color-bg-tertiary)',
                                                padding: '2px 6px',
                                                borderRadius: 'var(--radius-sm)',
                                                fontSize: 'var(--font-size-xs)'
                                            }}>
                                                {device.device_key}
                                            </code>
                                        </td>
                                        <td>{device.platform?.toUpperCase() || 'N/A'}</td>
                                        <td>
                                            {device.online ? (
                                                <span className="badge badge--success">
                                                    <Wifi size={12} /> Online
                                                </span>
                                            ) : (
                                                <span className="badge badge--default">
                                                    <WifiOff size={12} /> Offline
                                                </span>
                                            )}
                                        </td>
                                        <td className="text-muted">{formatDate(device.last_active)}</td>
                                        <td>
                                            <div className="flex gap-sm">
                                                <button
                                                    className="btn btn-secondary btn-sm"
                                                    title="Detalhes"
                                                    onClick={() => setSelectedDevice(device)}
                                                >
                                                    <Eye size={14} />
                                                </button>
                                                {device.session && (
                                                    <button
                                                        className="btn btn-secondary btn-sm"
                                                        title="Desconectar"
                                                        onClick={() => handleDisconnect(device.session.id)}
                                                    >
                                                        <LogOut size={14} />
                                                    </button>
                                                )}
                                            </div>
                                        </td>
                                    </tr>
                                ))
                            )}
                        </tbody>
                    </table>
                </div>
            </div>

            {/* Device Details Modal */}
            {selectedDevice && (
                <div className="modal-overlay" onClick={() => setSelectedDevice(null)}>
                    <div className="modal" onClick={e => e.stopPropagation()} style={{ maxWidth: '600px' }}>
                        <div className="modal__header">
                            <h3 className="modal__title">Detalhes do Dispositivo</h3>
                            <button className="btn btn-icon btn-secondary" onClick={() => setSelectedDevice(null)}>
                                <X size={18} />
                            </button>
                        </div>
                        <div className="modal__body">
                            <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 'var(--spacing-lg)' }}>
                                <div>
                                    <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)', marginBottom: '4px' }}>
                                        Modelo
                                    </div>
                                    <div style={{ fontWeight: 500 }}>{selectedDevice.model || 'N/A'}</div>
                                </div>
                                <div>
                                    <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)', marginBottom: '4px' }}>
                                        Plataforma
                                    </div>
                                    <div style={{ fontWeight: 500 }}>{selectedDevice.platform?.toUpperCase() || 'N/A'}</div>
                                </div>
                                <div>
                                    <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)', marginBottom: '4px' }}>
                                        Device Key
                                    </div>
                                    <code style={{ fontSize: 'var(--font-size-sm)' }}>{selectedDevice.device_key}</code>
                                </div>
                                <div>
                                    <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)', marginBottom: '4px' }}>
                                        MAC Address
                                    </div>
                                    <code style={{ fontSize: 'var(--font-size-sm)' }}>{selectedDevice.mac_address || 'N/A'}</code>
                                </div>
                                <div>
                                    <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)', marginBottom: '4px' }}>
                                        Versão do App
                                    </div>
                                    <div>v{selectedDevice.app_version || '?'}</div>
                                </div>
                                <div>
                                    <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)', marginBottom: '4px' }}>
                                        Status
                                    </div>
                                    <div>{selectedDevice.status === 'active' ? '✅ Ativo' : '❌ Bloqueado'}</div>
                                </div>
                                <div>
                                    <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)', marginBottom: '4px' }}>
                                        Criado em
                                    </div>
                                    <div>{formatDate(selectedDevice.created_at)}</div>
                                </div>
                                <div>
                                    <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)', marginBottom: '4px' }}>
                                        Última Atividade
                                    </div>
                                    <div>{formatDate(selectedDevice.last_active)}</div>
                                </div>
                            </div>

                            {selectedDevice.session && (
                                <div style={{ marginTop: 'var(--spacing-xl)', padding: 'var(--spacing-lg)', background: 'var(--color-bg-tertiary)', borderRadius: 'var(--radius-md)' }}>
                                    <h4 style={{ marginBottom: 'var(--spacing-md)' }}>Sessão Ativa</h4>
                                    <div style={{ display: 'grid', gridTemplateColumns: '1fr 1fr', gap: 'var(--spacing-md)' }}>
                                        <div>
                                            <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)' }}>Código</div>
                                            <code>{selectedDevice.session.activation_code}</code>
                                        </div>
                                        <div>
                                            <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)' }}>IP</div>
                                            <div>{selectedDevice.session.ip_address || 'N/A'}</div>
                                        </div>
                                        <div>
                                            <div className="text-muted" style={{ fontSize: 'var(--font-size-xs)' }}>Expira em</div>
                                            <div>{formatDate(selectedDevice.session.expires_at)}</div>
                                        </div>
                                    </div>
                                </div>
                            )}
                        </div>
                        <div className="modal__footer">
                            <button className="btn btn-secondary" onClick={() => setSelectedDevice(null)}>
                                Fechar
                            </button>
                        </div>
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

export default DevicesPage
