import { Link, useLocation } from 'react-router-dom'
import { Tv, LayoutDashboard, Server, Key, Monitor, Users, FileText, LogOut, Bell, Search, Film, PlaySquare, Settings, Radio } from 'lucide-react'

function Layout({ admin, onLogout, children }) {
    const location = useLocation()

    const navItems = [
        { path: '/', label: 'Dashboard', icon: LayoutDashboard },
        { path: '/servers', label: 'Servidores', icon: Server }
    ]

    const catalogItems = [
        { path: '/codes', label: 'Códigos', icon: Key, badge: null },
        { path: '/channels', label: 'Canais TV', icon: Tv, badge: null },
        { path: '/radio', label: 'Rádio', icon: Radio, badge: null },
        { path: '/movies', label: 'Filmes', icon: Film, badge: null },
        { path: '/series', label: 'Séries', icon: PlaySquare, badge: null }
    ]

    const managementItems = [
        { path: '/devices', label: 'Dispositivos', icon: Monitor, badge: 32 },
        { path: '/users', label: 'Usuários', icon: Users },
        { path: '/audit', label: 'Auditoria', icon: FileText },
        { path: '/settings', label: 'Configurações', icon: Settings }
    ]

    return (
        <div className="layout">
            {/* Sidebar */}
            <aside className="sidebar">
                <div className="sidebar__logo">
                    <img src="/logo.png" alt="ONBR Admin" style={{ width: '36px', height: 'auto' }} />
                    <span className="sidebar__logo-text">ONBR Admin</span>
                </div>

                <nav className="sidebar__nav">
                    <div className="sidebar__section">
                        <div className="sidebar__section-title">Principal</div>
                        {navItems.map(item => {
                            const Icon = item.icon
                            const isActive = location.pathname === item.path

                            return (
                                <Link
                                    key={item.path}
                                    to={item.path}
                                    className={`sidebar__link ${isActive ? 'sidebar__link--active' : ''}`}
                                >
                                    <Icon size={18} />
                                    {item.label}
                                    {item.badge && (
                                        <span className="sidebar__link-badge">{item.badge}</span>
                                    )}
                                </Link>
                            )
                        })}
                    </div>

                    <div className="sidebar__section">
                        <div className="sidebar__section-title">Catálogo</div>
                        {catalogItems.map(item => {
                            const Icon = item.icon
                            const isActive = location.pathname === item.path

                            return (
                                <Link
                                    key={item.path}
                                    to={item.path}
                                    className={`sidebar__link ${isActive ? 'sidebar__link--active' : ''}`}
                                >
                                    <Icon size={18} />
                                    {item.label}
                                    {item.badge && (
                                        <span className="sidebar__link-badge">{item.badge}</span>
                                    )}
                                </Link>
                            )
                        })}
                    </div>

                    <div className="sidebar__section">
                        <div className="sidebar__section-title">Gestão</div>
                        {managementItems.map(item => {
                            const Icon = item.icon
                            const isActive = location.pathname === item.path

                            return (
                                <Link
                                    key={item.path}
                                    to={item.path}
                                    className={`sidebar__link ${isActive ? 'sidebar__link--active' : ''}`}
                                >
                                    <Icon size={18} />
                                    {item.label}
                                    {item.badge && (
                                        <span className="sidebar__link-badge">{item.badge}</span>
                                    )}
                                </Link>
                            )
                        })}
                    </div>
                </nav>

                {/* User at bottom */}
                <div style={{ padding: 'var(--spacing-lg)', borderTop: '1px solid rgba(255,255,255,0.1)' }}>
                    <div style={{ display: 'flex', alignItems: 'center', gap: 'var(--spacing-md)', marginBottom: 'var(--spacing-md)' }}>
                        <div style={{
                            width: 36,
                            height: 36,
                            borderRadius: '50%',
                            background: 'var(--gradient-primary)',
                            display: 'flex',
                            alignItems: 'center',
                            justifyContent: 'center',
                            fontSize: 'var(--font-size-sm)',
                            fontWeight: 600
                        }}>
                            {admin?.name?.charAt(0) || 'A'}
                        </div>
                        <div>
                            <div style={{ fontWeight: 500, fontSize: 'var(--font-size-sm)' }}>
                                {admin?.name || 'Admin'}
                            </div>
                            <div style={{ fontSize: 'var(--font-size-xs)', color: 'var(--color-text-muted)' }}>
                                {admin?.role || 'Administrador'}
                            </div>
                        </div>
                    </div>
                    <button
                        onClick={onLogout}
                        className="sidebar__link"
                        style={{ width: '100%', background: 'rgba(239, 68, 68, 0.1)', color: '#ef4444' }}
                    >
                        <LogOut size={18} />
                        Sair
                    </button>
                </div>
            </aside>

            {/* Main Content */}
            <div className="layout__main">
                {/* Header */}
                <header className="header">
                    <h1 className="header__title">
                        {navItems.find(item => item.path === location.pathname)?.label || 'Dashboard'}
                    </h1>

                    <div className="header__actions">
                        <div className="header__search">
                            <Search size={18} color="var(--color-text-muted)" />
                            <input type="text" placeholder="Buscar..." />
                        </div>

                        <button className="btn btn-icon btn-secondary" style={{ position: 'relative' }}>
                            <Bell size={20} />
                            <span style={{
                                position: 'absolute',
                                top: -4,
                                right: -4,
                                width: 18,
                                height: 18,
                                background: 'var(--color-error)',
                                borderRadius: '50%',
                                fontSize: 10,
                                display: 'flex',
                                alignItems: 'center',
                                justifyContent: 'center',
                                color: 'white',
                                fontWeight: 600
                            }}>
                                3
                            </span>
                        </button>
                    </div>
                </header>

                {/* Content */}
                <main className="layout__content">
                    {children}
                </main>
                {/* Footer */}
                <footer className="footer" style={{
                    padding: '20px 30px',
                    borderTop: '1px solid var(--color-border)',
                    marginTop: 'auto',
                    color: 'var(--color-text-muted)',
                    fontSize: '12px',
                    display: 'flex',
                    justifyContent: 'space-between',
                    alignItems: 'center'
                }}>
                    <div>
                        © {new Date().getFullYear()} ONBR Player Admin. Todos os direitos reservados.
                    </div>
                    <div style={{ display: 'flex', gap: '16px' }}>
                        <span>Versão 1.0.0</span>
                        <a href="#" style={{ color: 'var(--color-primary)', textDecoration: 'none' }}>Suporte</a>
                        <a href="#" style={{ color: 'var(--color-primary)', textDecoration: 'none' }}>Documentação</a>
                    </div>
                </footer>
            </div>
        </div>
    )
}

export default Layout
