import axios from 'axios';

const API_BASE = 'https://iptv-webos-bk.kltoq7.easypanel.host/api';

const api = axios.create({
    baseURL: API_BASE,
    timeout: 30000,
    headers: {
        'Content-Type': 'application/json'
    }
});

// Request interceptor to add JWT token
api.interceptors.request.use(
    (config) => {
        const token = localStorage.getItem('admin_token');
        if (token && !config.url.includes('/admin/login')) {
            config.headers.Authorization = `Bearer ${token}`;
        }
        return config;
    },
    (error) => {
        return Promise.reject(error);
    }
);

// Response interceptor to handle auth errors
api.interceptors.response.use(
    (response) => response,
    (error) => {
        // Only redirect to login on 401 if NOT on the login page itself
        // and if a token already exists (meaning session expired)
        const isLoginRequest = error.config?.url?.includes('/admin/login');
        const hasExistingToken = localStorage.getItem('admin_token');

        if (error.response?.status === 401 && !isLoginRequest && hasExistingToken) {
            // Token expired or invalid - redirect to login
            localStorage.removeItem('admin_token');
            localStorage.removeItem('admin_user');
            window.location.href = '/';
        }
        return Promise.reject(error);
    }
);

// Admin Authentication
export async function adminLogin(email, password) {
    try {
        const response = await api.post('/admin/login', { email, password });
        return response.data;
    } catch (error) {
        if (error.response?.data) {
            return error.response.data;
        }
        throw new Error('Erro ao conectar com o servidor');
    }
}

// Xtream Servers
export async function getXtreamServers() {
    const response = await api.get('/admin/servers');
    return response.data;
}

export async function createXtreamServer(server) {
    const response = await api.post('/admin/servers', server);
    return response.data;
}

export async function updateXtreamServer(id, server) {
    const response = await api.put(`/admin/servers/${id}`, server);
    return response.data;
}

export async function deleteXtreamServer(id) {
    const response = await api.delete(`/admin/servers/${id}`);
    return response.data;
}

export async function testXtreamServer(url) {
    const response = await api.post('/admin/servers/test', { url });
    return response.data;
}

// Activation Codes
export async function getActivationCodes() {
    const response = await api.get('/admin/codes');
    return response.data;
}

export async function createActivationCode(code) {
    const response = await api.post('/admin/codes', code);
    return response.data;
}

export async function updateActivationCode(id, code) {
    const response = await api.put(`/admin/codes/${id}`, code);
    return response.data;
}

export async function deleteActivationCode(id) {
    const response = await api.delete(`/admin/codes/${id}`);
    return response.data;
}

// Devices & Sessions
export async function getDevices() {
    const response = await api.get('/admin/devices');
    return response.data;
}

export async function getActiveSessions() {
    const response = await api.get('/admin/sessions');
    return response.data;
}

export async function terminateSession(sessionId) {
    const response = await api.delete(`/admin/sessions/${sessionId}`);
    return response.data;
}

// Audit Logs
export async function getAuditLogs(limit = 50, offset = 0) {
    const response = await api.get('/admin/audit-logs', {
        params: { limit, offset }
    });
    return response.data;
}

// Dashboard Stats
export async function getDashboardStats() {
    const response = await api.get('/admin/stats');
    return response.data;
}

// Catalog Management - Live TV Channels
export async function getChannels() {
    const response = await api.get('/admin/channels');
    return response.data;
}

// Catalog Management - Radio Stations
export async function getRadio() {
    const response = await api.get('/admin/radio');
    return response.data;
}

// Catalog Management - Movies (VOD)
export async function getMovies() {
    const response = await api.get('/admin/movies');
    return response.data;
}

// Catalog Management - Series
export async function getSeries() {
    const response = await api.get('/admin/series');
    return response.data;
}

// App Settings
export async function getSettings() {
    const response = await api.get('/admin/settings');
    return response.data;
}

export async function updateSettings(settings) {
    const response = await api.put('/admin/settings', settings);
    return response.data;
}



export default api;
