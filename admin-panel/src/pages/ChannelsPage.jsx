
import React, { useState, useEffect } from 'react'
import { getChannels } from '../services/api'
import { Search, Monitor, Wifi, Filter, Play } from 'lucide-react'

export default function ChannelsPage() {
    const [channels, setChannels] = useState([])
    const [categories, setCategories] = useState([])
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')
    const [search, setSearch] = useState('')
    const [selectedCategory, setSelectedCategory] = useState('')
    const [selectedChannel, setSelectedChannel] = useState(null)

    useEffect(() => {
        loadData()
    }, [])

    async function loadData() {
        try {
            setLoading(true)
            const result = await getChannels()
            if (result.success) {
                setChannels(result.channels || [])
                setCategories(result.categories || [])
            }
        } catch (err) {
            console.error('Error loading channels:', err)
            setError('Erro ao carregar canais. Verifique se o backend está conectado.')
        } finally {
            setLoading(false)
        }
    }

    const filteredChannels = channels.filter(channel => {
        const matchesSearch = channel.name.toLowerCase().includes(search.toLowerCase())
        const matchesCategory = selectedCategory ? channel.category_id === selectedCategory : true
        return matchesSearch && matchesCategory
    })

    return (
        <div className="page">
            <div className="page__header">
                <h1 className="page__title">
                    <Monitor size={24} />
                    Canais de TV
                    <span className="badge">{filteredChannels.length}</span>
                </h1>
                <div className="page__actions">
                    <button className="btn btn-primary" onClick={loadData}>
                        Atualizar Lista
                    </button>
                </div>
            </div>

            <div className="card mb-4">
                <div className="card__body" style={{ display: 'flex', gap: '16px', alignItems: 'center' }}>
                    <div style={{ position: 'relative', flex: 1 }}>
                        <Search size={20} style={{ position: 'absolute', left: '12px', top: '50%', transform: 'translateY(-50%)', color: 'var(--color-text-muted)' }} />
                        <input
                            type="text"
                            placeholder="Buscar canais..."
                            className="input"
                            style={{ paddingLeft: '40px', width: '100%' }}
                            value={search}
                            onChange={e => setSearch(e.target.value)}
                        />
                    </div>
                    <div style={{ width: '250px' }}>
                        <select
                            className="input"
                            value={selectedCategory}
                            onChange={e => setSelectedCategory(e.target.value)}
                        >
                            <option value="">Todas as Categorias</option>
                            {categories.map(cat => (
                                <option key={cat.category_id} value={cat.category_id}>
                                    {cat.category_name}
                                </option>
                            ))}
                        </select>
                    </div>
                </div>
            </div>

            {loading ? (
                <div className="flex-center p-5">
                    <div className="spinner"></div>
                </div>
            ) : error ? (
                <div className="card p-4 text-center text-danger border-danger">
                    {error}
                </div>
            ) : (
                <div className="grid grid-sm">
                    {filteredChannels.map(channel => (
                        <div key={channel.stream_id} className="card card-hover" onClick={() => setSelectedChannel(channel)}>
                            <div style={{ display: 'flex', padding: '12px', alignItems: 'center', gap: '12px' }}>
                                <div style={{
                                    width: '50px', height: '50px',
                                    background: 'var(--color-bg-secondary)',
                                    borderRadius: '8px',
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    flexShrink: 0, overflow: 'hidden'
                                }}>
                                    {channel.stream_icon ? (
                                        <img
                                            src={channel.stream_icon}
                                            alt={channel.name}
                                            style={{ width: '100%', height: '100%', objectFit: 'contain' }}
                                            onError={e => (e.target.style.display = 'none')}
                                        />
                                    ) : (
                                        <Monitor size={20} color="var(--color-text-muted)" />
                                    )}
                                </div>
                                <div style={{ flex: 1, overflow: 'hidden' }}>
                                    <h3 className="text-truncate mb-0" title={channel.name} style={{ fontSize: '13px', fontWeight: 500 }}>
                                        {channel.name}
                                    </h3>
                                    <div className="text-muted text-xs">
                                        {categories.find(c => c.category_id === channel.category_id)?.category_name || 'Sem Categoria'}
                                    </div>
                                </div>
                                <div style={{ fontSize: '10px', color: 'var(--color-text-muted)' }}>
                                    #{channel.stream_id}
                                </div>
                            </div>
                        </div>
                    ))}

                    {filteredChannels.length === 0 && (
                        <div className="col-12 text-center p-5 text-muted">
                            <Monitor size={48} className="mb-3 opacity-50" />
                            <p>Nenhum canal encontrado</p>
                        </div>
                    )}
                </div>
            )}

            {/* Modal de Detalhes (Simples) */}
            {selectedChannel && (
                <div className="modal-backdrop" onClick={() => setSelectedChannel(null)}>
                    <div className="modal" onClick={e => e.stopPropagation()} style={{ maxWidth: '400px' }}>
                        <div className="modal__header">
                            <h2 className="modal__title">{selectedChannel.name}</h2>
                            <button className="btn-icon" onClick={() => setSelectedChannel(null)}>×</button>
                        </div>
                        <div className="modal__body text-center">
                            {selectedChannel.stream_icon && (
                                <img
                                    src={selectedChannel.stream_icon}
                                    alt={selectedChannel.name}
                                    style={{ maxWidth: '100px', margin: '0 auto 16px', display: 'block' }}
                                />
                            )}
                            <div className="mb-3">
                                <strong>Categoria:</strong> {categories.find(c => c.category_id === selectedChannel.category_id)?.category_name}
                            </div>
                            <div className="mb-3">
                                <strong>Stream ID:</strong> {selectedChannel.stream_id}
                            </div>
                            <div className="alert alert-info text-sm">
                                Para assistir, utilize o aplicativo WebOS.
                            </div>
                        </div>
                        <div className="modal__footer">
                            <button className="btn btn-secondary" onClick={() => setSelectedChannel(null)}>Fechar</button>
                        </div>
                    </div>
                </div>
            )}
        </div>
    )
}
