import { Routes, Route, Navigate } from 'react-router-dom'
import { useState, useEffect } from 'react'
import Layout from './components/Layout'
import LoginPage from './pages/LoginPage'
import DashboardPage from './pages/DashboardPage'
import ServersPage from './pages/ServersPage'
import CodesPage from './pages/CodesPage'
import DevicesPage from './pages/DevicesPage'
import UsersPage from './pages/UsersPage'
import AuditPage from './pages/AuditPage'
import MoviesPage from './pages/MoviesPage'
import SeriesPage from './pages/SeriesPage'
import ChannelsPage from './pages/ChannelsPage'
import RadioPage from './pages/RadioPage'
import SettingsPage from './pages/SettingsPage'

function App() {
    const [isLoggedIn, setIsLoggedIn] = useState(false)
    const [admin, setAdmin] = useState(null)

    useEffect(() => {
        const token = localStorage.getItem('admin_token')
        const savedAdmin = localStorage.getItem('admin_user')
        if (token && savedAdmin) {
            setIsLoggedIn(true)
            setAdmin(JSON.parse(savedAdmin))
        }
    }, [])

    const handleLogin = (token, adminData) => {
        setIsLoggedIn(true)
        setAdmin(adminData)
        localStorage.setItem('admin_token', token)
        localStorage.setItem('admin_user', JSON.stringify(adminData))
    }

    const handleLogout = () => {
        setIsLoggedIn(false)
        setAdmin(null)
        localStorage.removeItem('admin_token')
        localStorage.removeItem('admin_user')
    }

    if (!isLoggedIn) {
        return <LoginPage onLogin={handleLogin} />
    }

    return (
        <Layout admin={admin} onLogout={handleLogout}>
            <Routes>
                <Route path="/" element={<DashboardPage />} />
                <Route path="/servers" element={<ServersPage />} />
                <Route path="/codes" element={<CodesPage />} />
                <Route path="/channels" element={<ChannelsPage />} />
                <Route path="/radio" element={<RadioPage />} />
                <Route path="/movies" element={<MoviesPage />} />
                <Route path="/series" element={<SeriesPage />} />
                <Route path="/devices" element={<DevicesPage />} />
                <Route path="/users" element={<UsersPage />} />
                <Route path="/audit" element={<AuditPage />} />
                <Route path="/settings" element={<SettingsPage />} />
                <Route path="*" element={<Navigate to="/" replace />} />
            </Routes>
        </Layout>
    )
}

export default App

