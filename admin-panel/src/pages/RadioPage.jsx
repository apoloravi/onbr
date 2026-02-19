
import React, { useState, useEffect } from 'react'
import { getRadio } from '../services/api'
import { Search, Radio, Music, Filter } from 'lucide-react'

export default function RadioPage() {
    const [stations, setStations] = useState([])
    const [categories, setCategories] = useState([])
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')
    const [search, setSearch] = useState('')
    const [selectedCategory, setSelectedCategory] = useState('')

    useEffect(() => {
        loadData()
    }, [])

    async function loadData() {
        try {
            setLoading(true)
            const result = await getRadio()
            if (result.success) {
                setStations(result.stations || [])
                setCategories(result.categories || [])
            }
        } catch (err) {
            console.error('Error loading radio:', err)
            setError('Erro ao carregar rádio. Verifique se o backend está conectado.')
        } finally {
            setLoading(false)
        }
    }

    const filteredStations = stations.filter(station => {
        const matchesSearch = station.name.toLowerCase().includes(search.toLowerCase())
        const matchesCategory = selectedCategory ? station.category_id === selectedCategory : true
        return matchesSearch && matchesCategory
    })

    return (
        <div className="page">
            <div className="page__header">
                <h1 className="page__title">
                    <Radio size={24} />
                    Rádios
                    <span className="badge">{filteredStations.length}</span>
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
                            placeholder="Buscar rádios..."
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
                    {filteredStations.map(station => (
                        <div key={station.stream_id} className="card card-hover">
                            <div style={{ display: 'flex', padding: '16px', alignItems: 'center', gap: '16px' }}>
                                <div style={{
                                    width: '60px', height: '60px',
                                    background: 'var(--color-bg-secondary)',
                                    borderRadius: '50%',
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    flexShrink: 0, overflow: 'hidden'
                                }}>
                                    {station.stream_icon ? (
                                        <img
                                            src={station.stream_icon}
                                            alt={station.name}
                                            style={{ width: '100%', height: '100%', objectFit: 'cover' }}
                                            onError={e => (e.target.style.display = 'none')}
                                        />
                                    ) : (
                                        <Music size={24} color="var(--color-primary)" />
                                    )}
                                </div>
                                <div style={{ flex: 1, overflow: 'hidden' }}>
                                    <h3 className="text-truncate mb-1" title={station.name} style={{ fontSize: '15px' }}>
                                        {station.name}
                                    </h3>
                                    <div className="text-muted text-xs">
                                        {categories.find(c => c.category_id === station.category_id)?.category_name || 'Sem Categoria'}
                                    </div>
                                </div>
                            </div>
                        </div>
                    ))}

                    {filteredStations.length === 0 && (
                        <div className="col-12 text-center p-5 text-muted">
                            <Radio size={48} className="mb-3 opacity-50" />
                            <p>Nenhuma rádio encontrada</p>
                        </div>
                    )}
                </div>
            )}
        </div>
    )
}
