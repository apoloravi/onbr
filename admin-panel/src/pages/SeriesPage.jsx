
import { useState, useEffect } from 'react'
import { PlaySquare, Plus, Search, Eye, X, Layers } from 'lucide-react'
import { getSeries } from '../services/api'

function SeriesPage() {
    const [series, setSeries] = useState([])
    const [categories, setCategories] = useState([])
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')
    const [searchQuery, setSearchQuery] = useState('')
    const [selectedCategory, setSelectedCategory] = useState('')
    const [selectedSeries, setSelectedSeries] = useState(null)

    useEffect(() => {
        loadData()
    }, [])

    async function loadData() {
        try {
            setLoading(true)
            const result = await getSeries()
            if (result.success) {
                setSeries(result.series || [])
                setCategories(result.categories || [])
            }
        } catch (err) {
            console.error('Error loading series:', err)
            setError('Erro ao carregar séries. Verifique a conexão com o servidor.')
        } finally {
            setLoading(false)
        }
    }

    const filteredSeries = series.filter(item => {
        const matchesCategory = selectedCategory ? item.category_id === selectedCategory : true
        const matchesSearch = item.name && item.name.toLowerCase().includes(searchQuery.toLowerCase())
        return matchesCategory && matchesSearch
    })

    if (loading) return <div className="flex-center p-5"><div className="spinner"></div></div>

    return (
        <div>
            <div className="page__header">
                <h1 className="page__title">
                    <PlaySquare size={24} />
                    Séries
                    <span className="badge">{filteredSeries.length}</span>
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
                            placeholder="Buscar séries..."
                            className="input"
                            style={{ paddingLeft: '40px', width: '100%' }}
                            value={searchQuery}
                            onChange={e => setSearchQuery(e.target.value)}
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

            <div className="grid grid-sm">
                {filteredSeries.length > 0 ? (
                    filteredSeries.slice(0, 100).map(item => (
                        <div key={item.series_id} className="card card-hover" onClick={() => setSelectedSeries(item)}>
                            <div style={{ display: 'flex', padding: '12px', alignItems: 'center', gap: '12px' }}>
                                <div style={{
                                    width: '60px', height: '80px',
                                    background: 'var(--color-bg-secondary)',
                                    borderRadius: '6px',
                                    display: 'flex', alignItems: 'center', justifyContent: 'center',
                                    flexShrink: 0, overflow: 'hidden'
                                }}>
                                    {item.cover ? (
                                        <img
                                            src={item.cover}
                                            alt={item.name}
                                            style={{ width: '100%', height: '100%', objectFit: 'cover' }}
                                            onError={e => e.target.style.display = 'none'}
                                        />
                                    ) : (
                                        <Layers size={20} color="var(--color-text-muted)" />
                                    )}
                                </div>
                                <div style={{ flex: 1, overflow: 'hidden' }}>
                                    <h3 className="text-truncate mb-0" title={item.name} style={{ fontSize: '13px', fontWeight: 500 }}>
                                        {item.name}
                                    </h3>
                                    <div className="text-muted text-xs">
                                        {categories.find(c => c.category_id === item.category_id)?.category_name || 'Geral'}
                                    </div>
                                    {item.rating && (
                                        <div style={{ fontSize: '10px', color: 'var(--color-warning)', marginTop: '2px' }}>
                                            ★ {item.rating}
                                        </div>
                                    )}
                                </div>
                            </div>
                        </div>
                    ))
                ) : (
                    <div className="col-12 text-center p-5 text-muted">
                        <PlaySquare size={48} className="mb-3 opacity-50" />
                        <p>Nenhuma série encontrada</p>
                    </div>
                )}
            </div>

            {/* Modal */}
            {selectedSeries && (
                <div className="modal-backdrop" onClick={() => setSelectedSeries(null)}>
                    <div className="modal" onClick={e => e.stopPropagation()} style={{ maxWidth: '600px' }}>
                        <div className="modal__header">
                            <h2 className="modal__title">Detalhes da Série</h2>
                            <button className="btn-icon" onClick={() => setSelectedSeries(null)}>×</button>
                        </div>
                        <div className="modal__body">
                            <div className="flex gap-4">
                                <div style={{ width: '180px', flexShrink: 0 }}>
                                    {selectedSeries.cover ? (
                                        <img src={selectedSeries.cover} alt="" style={{ width: '100%', borderRadius: '8px' }} />
                                    ) : (
                                        <div style={{ width: '100%', height: '270px', background: '#eee', borderRadius: '8px' }} />
                                    )}
                                </div>
                                <div className="flex-1">
                                    <h3 className="text-xl mb-2">{selectedSeries.name}</h3>
                                    <p className="text-muted text-sm mb-4">{selectedSeries.plot || 'Sem descrição disponível.'}</p>

                                    <div className="grid grid-cols-2 gap-4 text-sm">
                                        <div>
                                            <strong>Gênero:</strong> {selectedSeries.genre || '-'}
                                        </div>
                                        <div>
                                            <strong>Lançamento:</strong> {selectedSeries.releaseDate || '-'}
                                        </div>
                                        <div>
                                            <strong>Diretor:</strong> {selectedSeries.director || '-'}
                                        </div>
                                        <div>
                                            <strong>Cast:</strong> {selectedSeries.cast || '-'}
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div className="modal__footer">
                            <button className="btn btn-secondary" onClick={() => setSelectedSeries(null)}>Fechar</button>
                        </div>
                    </div>
                </div>
            )}
        </div>
    )
}

export default SeriesPage
