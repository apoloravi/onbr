
import { useState, useEffect } from 'react'
import { Plus, Edit, Trash2, CheckCircle, XCircle, Eye, Star, Clock, Film, X } from 'lucide-react'
import { getMovies } from '../services/api'

function MoviesPage() {
    const [movies, setMovies] = useState([])
    const [categories, setCategories] = useState([])
    const [loading, setLoading] = useState(true)
    const [error, setError] = useState('')
    const [categoryFilter, setCategoryFilter] = useState('all')
    const [searchQuery, setSearchQuery] = useState('')
    const [showModal, setShowModal] = useState(false)
    const [selectedMovie, setSelectedMovie] = useState(null)

    useEffect(() => {
        loadData()
    }, [])

    async function loadData() {
        try {
            setLoading(true)
            const result = await getMovies()
            if (result.success) {
                setMovies(result.movies || [])
                setCategories(result.categories || [])
            }
        } catch (err) {
            console.error('Error loading movies:', err)
            setError('Erro ao carregar filmes. Verifique a conexão com o servidor.')
        } finally {
            setLoading(false)
        }
    }

    const filteredMovies = movies.filter(movie => {
        const matchesCategory = categoryFilter === 'all' || movie.category_id === categoryFilter
        const matchesSearch = movie.name && movie.name.toLowerCase().includes(searchQuery.toLowerCase())
        return matchesCategory && matchesSearch
    })

    const toggleStatus = (id) => {
        // Implementation for status toggle if API supports it
        console.log('Toggle status for', id)
    }

    const deleteMovie = (id) => {
        if (confirm('Tem certeza que deseja excluir este filme?')) {
            // efficient deletion logic or API call
            console.log('Delete', id)
        }
    }

    // Calcular estatísticas baseadas nos dados reais (ou placeholders se dados faltarem)
    const totalMovies = movies.length
    const totalViews = movies.reduce((acc, m) => acc + (m.views || 0), 0) // Xtream doesn't send views usually, defaulting to 0
    const avgRating = movies.length > 0 ? (movies.reduce((acc, m) => acc + (parseFloat(m.rating) || 0), 0) / movies.length).toFixed(1) : '0.0'

    if (loading) return <div className="flex-center p-5"><div className="spinner"></div></div>

    return (
        <div>
            {/* Header */}
            <div className="flex items-center justify-between mb-xl">
                <div className="flex items-center gap-md">
                    <input
                        type="text"
                        className="form-input"
                        placeholder="Buscar filme..."
                        value={searchQuery}
                        onChange={(e) => setSearchQuery(e.target.value)}
                        style={{ width: '250px' }}
                    />
                    <select
                        className="form-select"
                        value={categoryFilter}
                        onChange={(e) => setCategoryFilter(e.target.value)}
                        style={{ width: '180px' }}
                    >
                        <option value="all">Todas Categorias</option>
                        {categories.map(cat => (
                            <option key={cat.category_id} value={cat.category_id}>
                                {cat.category_name}
                            </option>
                        ))}
                    </select>
                </div>
                <button className="btn btn-primary" onClick={loadData}>
                    Atualizar Lista
                </button>
            </div>

            {/* Stats */}
            <div className="stats-grid" style={{ marginBottom: 'var(--spacing-xl)' }}>
                <div className="stat-card">
                    <div className="stat-card__header">
                        <div className="stat-card__icon stat-card__icon--primary">
                            <Film size={24} />
                        </div>
                    </div>
                    <div className="stat-card__value">{totalMovies}</div>
                    <div className="stat-card__label">Total de Filmes</div>
                </div>
                {/* Outros stats podem ser reativados se houver dados reais */}
                <div className="stat-card">
                    <div className="stat-card__header">
                        <div className="stat-card__icon stat-card__icon--error">
                            <Star size={24} />
                        </div>
                    </div>
                    <div className="stat-card__value">{avgRating}</div>
                    <div className="stat-card__label">Nota Média</div>
                </div>
            </div>

            {/* Table */}
            <div className="card">
                <div className="card__body p-0">
                    <div className="table-responsive">
                        <table className="table">
                            <thead>
                                <tr>
                                    <th width="80">Capa</th>
                                    <th>Título</th>
                                    <th>Categoria</th>
                                    <th>Rating</th>
                                    <th>Adicionado</th>
                                    <th width="100">Ações</th>
                                </tr>
                            </thead>
                            <tbody>
                                {filteredMovies.length > 0 ? (
                                    filteredMovies.slice(0, 50).map((movie) => (
                                        <tr key={movie.stream_id}>
                                            <td>
                                                <div style={{ width: '40px', height: '60px', borderRadius: '4px', overflow: 'hidden', background: '#eee' }}>
                                                    {movie.stream_icon && (
                                                        <img
                                                            src={movie.stream_icon}
                                                            alt=""
                                                            style={{ width: '100%', height: '100%', objectFit: 'cover' }}
                                                            onError={e => e.target.style.display = 'none'}
                                                        />
                                                    )}
                                                </div>
                                            </td>
                                            <td>
                                                <div className="font-medium text-sm text-truncate" style={{ maxWidth: '250px' }}>{movie.name}</div>
                                                <div className="text-muted text-xs">ID: {movie.stream_id}</div>
                                            </td>
                                            <td>
                                                <span className="badge badge-secondary">
                                                    {categories.find(c => c.category_id === movie.category_id)?.category_name || 'Geral'}
                                                </span>
                                            </td>
                                            <td>
                                                <div className="flex items-center gap-xs">
                                                    <Star size={14} fill="orange" color="orange" />
                                                    <span className="text-sm">{movie.rating || 'N/A'}</span>
                                                </div>
                                            </td>
                                            <td className="text-muted text-sm">
                                                {movie.added ? new Date(movie.added * 1000).toLocaleDateString() : '-'}
                                            </td>
                                            <td>
                                                <div className="flex items-center gap-sm">
                                                    <button
                                                        className="btn-icon"
                                                        title="Ver Detalhes"
                                                        onClick={() => {
                                                            setSelectedMovie(movie)
                                                            setShowModal(true)
                                                        }}
                                                    >
                                                        <Eye size={18} />
                                                    </button>
                                                </div>
                                            </td>
                                        </tr>
                                    ))
                                ) : (
                                    <tr>
                                        <td colSpan="6" className="text-center p-5 text-muted">
                                            Nenhum filme encontrado
                                        </td>
                                    </tr>
                                )}
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            {/* Modal */}
            {showModal && selectedMovie && (
                <div className="modal-backdrop" onClick={() => setShowModal(false)}>
                    <div className="modal" onClick={e => e.stopPropagation()}>
                        <div className="modal__header">
                            <h2 className="modal__title">Detalhes do Filme</h2>
                            <button className="btn-icon" onClick={() => setShowModal(false)}>
                                <X size={20} />
                            </button>
                        </div>
                        <div className="modal__body">
                            <div className="flex gap-4">
                                <div style={{ width: '150px', flexShrink: 0 }}>
                                    {selectedMovie.stream_icon ? (
                                        <img src={selectedMovie.stream_icon} alt="" style={{ width: '100%', borderRadius: '8px' }} />
                                    ) : (
                                        <div style={{ width: '100%', height: '220px', background: '#eee', display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
                                            <Film size={40} className="text-muted" />
                                        </div>
                                    )}
                                </div>
                                <div>
                                    <h3 className="mb-2">{selectedMovie.name}</h3>
                                    <div className="badge badge-primary mb-3">
                                        {categories.find(c => c.category_id === selectedMovie.category_id)?.category_name}
                                    </div>
                                    <div className="grid grid-cols-2 gap-4 text-sm">
                                        <div>
                                            <label className="text-muted block text-xs">Rating</label>
                                            <div className="font-medium">{selectedMovie.rating || 'N/A'}</div>
                                        </div>
                                        <div>
                                            <label className="text-muted block text-xs">Adicionado em</label>
                                            <div className="font-medium">{selectedMovie.added ? new Date(selectedMovie.added * 1000).toLocaleDateString() : '-'}</div>
                                        </div>
                                        <div>
                                            <label className="text-muted block text-xs">Stream ID</label>
                                            <div className="font-medium">{selectedMovie.stream_id}</div>
                                        </div>
                                        <div>
                                            <label className="text-muted block text-xs">Extensão</label>
                                            <div className="font-medium">{selectedMovie.container_extension || 'mp4'}</div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div className="modal__footer">
                            <button className="btn btn-secondary" onClick={() => setShowModal(false)}>Fechar</button>
                        </div>
                    </div>
                </div>
            )}
        </div>
    )
}

export default MoviesPage
