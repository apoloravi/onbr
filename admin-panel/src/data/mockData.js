// Mock data for Admin Panel

export const mockServers = [
    {
        id: '1',
        name: 'Servidor Principal',
        url: 'https://xtream.exemplo.com',
        status: 'active',
        description: 'Servidor principal para SP e RJ',
        users: 45,
        devices: 78,
        lastCheck: '5 minutos atrás',
        healthy: true
    },
    {
        id: '2',
        name: 'Servidor Backup',
        url: 'https://xtream-backup.exemplo.com',
        status: 'inactive',
        description: 'Servidor de backup para emergências',
        users: 0,
        devices: 0,
        lastCheck: '2 horas atrás',
        healthy: false
    }
]

export const mockCodes = [
    {
        id: '1',
        code: 'ABC123',
        serverId: '1',
        serverName: 'Servidor Principal',
        status: 'active',
        maxDevices: 2,
        currentDevices: 1,
        activations: 1,
        expirationDate: '2025-12-31',
        createdAt: '2025-01-01',
        notes: 'Cliente João Silva'
    },
    {
        id: '2',
        code: 'DEF456',
        serverId: '2',
        serverName: 'Servidor Backup',
        status: 'expired',
        maxDevices: 5,
        currentDevices: 0,
        activations: 0,
        expirationDate: '2024-12-31',
        createdAt: '2024-01-01',
        notes: 'Cliente antigo'
    },
    {
        id: '3',
        code: 'GHI789',
        serverId: '1',
        serverName: 'Servidor Principal',
        status: 'active',
        maxDevices: 3,
        currentDevices: 2,
        activations: 3,
        expirationDate: '2025-06-30',
        createdAt: '2025-01-15',
        notes: 'Empresa XYZ'
    },
    {
        id: '4',
        code: 'JKL012',
        serverId: '1',
        serverName: 'Servidor Principal',
        status: 'blocked',
        maxDevices: 2,
        currentDevices: 0,
        activations: 5,
        expirationDate: '2025-12-31',
        createdAt: '2024-06-01',
        notes: 'Bloqueado por abuso'
    }
]

export const mockDevices = [
    {
        id: '1',
        deviceKey: 'A1B2C3D4E5F6',
        mac: '00:1A:2B:3C:4D:5E',
        model: 'Samsung M5800',
        platform: 'webos',
        appVersion: '1.0.0',
        user: 'joao_silva',
        code: 'ABC123',
        ip: '192.168.1.100',
        online: true,
        lastActive: '2 minutos atrás',
        quality: '1080p',
        currentChannel: 'Globo Esporte'
    },
    {
        id: '2',
        deviceKey: 'X1Y2Z3A4B5C6',
        mac: 'AA:BB:CC:DD:EE:FF',
        model: 'LG OLED55',
        platform: 'tizen',
        appVersion: '1.0.0',
        user: 'maria_santos',
        code: 'GHI789',
        ip: '192.168.1.101',
        online: true,
        lastActive: '10 minutos atrás',
        quality: '720p',
        currentChannel: 'HBO'
    },
    {
        id: '3',
        deviceKey: 'P1Q2R3S4T5U6',
        mac: '11:22:33:44:55:66',
        model: 'Samsung QN85A',
        platform: 'webos',
        appVersion: '0.9.0',
        user: 'carlos_souza',
        code: 'GHI789',
        ip: '192.168.2.50',
        online: false,
        lastActive: '3 horas atrás',
        quality: '4K',
        currentChannel: null
    }
]

export const mockUsers = [
    {
        id: '1',
        username: 'joao_silva',
        email: 'joao@exemplo.com',
        status: 'active',
        codes: ['ABC123'],
        totalDevices: 1,
        maxDevices: 2,
        lastLogin: '1 hora atrás',
        notes: 'Cliente premium VIP'
    },
    {
        id: '2',
        username: 'maria_santos',
        email: 'maria@exemplo.com',
        status: 'active',
        codes: ['GHI789'],
        totalDevices: 2,
        maxDevices: 3,
        lastLogin: '10 minutos atrás',
        notes: ''
    },
    {
        id: '3',
        username: 'carlos_souza',
        email: 'carlos@exemplo.com',
        status: 'blocked',
        codes: ['GHI789'],
        totalDevices: 0,
        maxDevices: 3,
        lastLogin: '7 dias atrás',
        notes: 'Bloqueado por inadimplência'
    }
]

export const mockAuditLogs = [
    {
        id: '1',
        type: 'LOGIN',
        user: 'joao_silva',
        code: 'ABC123',
        device: 'Samsung M5800',
        details: 'Success',
        ip: '192.168.1.100',
        timestamp: '2025-01-06 12:00:15'
    },
    {
        id: '2',
        type: 'PLAY',
        user: 'joao_silva',
        code: 'ABC123',
        device: 'Samsung M5800',
        details: 'Globo Esporte - 1080p HLS - 3000kbps',
        ip: '192.168.1.100',
        timestamp: '2025-01-06 11:45:00'
    },
    {
        id: '3',
        type: 'FAVORITE_ADD',
        user: 'joao_silva',
        code: 'ABC123',
        device: 'Samsung M5800',
        details: 'Added ESPN',
        ip: '192.168.1.100',
        timestamp: '2025-01-06 11:30:00'
    },
    {
        id: '4',
        type: 'LOGIN',
        user: 'maria_santos',
        code: 'GHI789',
        device: 'LG OLED55',
        details: 'Success',
        ip: '192.168.1.101',
        timestamp: '2025-01-06 11:00:00'
    },
    {
        id: '5',
        type: 'CODE_CREATE',
        user: 'admin',
        code: 'NEW001',
        device: 'Admin Panel',
        details: 'Created new code',
        ip: '10.0.0.1',
        timestamp: '2025-01-06 10:30:00'
    },
    {
        id: '6',
        type: 'ERROR',
        user: 'carlos_souza',
        code: 'GHI789',
        device: 'Samsung QN85A',
        details: 'Login failed - code expired',
        ip: '192.168.2.50',
        timestamp: '2025-01-06 10:00:00'
    }
]

export const mockStats = {
    activeUsers: 45,
    activeSessions: 32,
    totalDevices: 78,
    validCodes: 89,
    expiringSoon: 12,
    blockedCodes: 3
}

export const mockRecentActivity = [
    { type: 'login', user: 'João Silva', action: 'login', time: '1h atrás', icon: '🔐' },
    { type: 'code', user: 'Admin', action: 'Código ABC123 criado', time: '2h atrás', icon: '🔑' },
    { type: 'logout', user: 'Maria Oliveira', action: 'logout', time: '3h atrás', icon: '👋' },
    { type: 'play', user: 'Carlos Souza', action: 'Assistindo Globo', time: '4h atrás', icon: '▶️' }
]

// ========================================
// CATALOG DATA - Movies & Series
// ========================================

export const mockMovieCategories = [
    { id: '1', name: 'Ação', count: 45 },
    { id: '2', name: 'Comédia', count: 32 },
    { id: '3', name: 'Drama', count: 28 },
    { id: '4', name: 'Terror', count: 15 },
    { id: '5', name: 'Ficção Científica', count: 22 },
    { id: '6', name: 'Animação', count: 18 },
    { id: '7', name: 'Romance', count: 14 },
    { id: '8', name: 'Documentário', count: 12 }
]

export const mockMovies = [
    {
        id: '1',
        title: 'Duna: Parte Dois',
        year: 2024,
        category: 'Ficção Científica',
        categoryId: '5',
        duration: '166 min',
        rating: '8.8',
        status: 'active',
        poster: '🏜️',
        description: 'Paul Atreides se une aos Fremen enquanto busca vingança contra aqueles que destruíram sua família.',
        director: 'Denis Villeneuve',
        cast: 'Timothée Chalamet, Zendaya, Rebecca Ferguson',
        quality: ['4K', '1080p', '720p'],
        views: 1250,
        addedAt: '2024-03-15'
    },
    {
        id: '2',
        title: 'Oppenheimer',
        year: 2023,
        category: 'Drama',
        categoryId: '3',
        duration: '180 min',
        rating: '8.5',
        status: 'active',
        poster: '💣',
        description: 'A história do físico J. Robert Oppenheimer e seu papel no desenvolvimento da bomba atômica.',
        director: 'Christopher Nolan',
        cast: 'Cillian Murphy, Emily Blunt, Matt Damon',
        quality: ['4K', '1080p', '720p'],
        views: 2340,
        addedAt: '2023-12-01'
    },
    {
        id: '3',
        title: 'Guardiões da Galáxia Vol. 3',
        year: 2023,
        category: 'Ação',
        categoryId: '1',
        duration: '150 min',
        rating: '8.0',
        status: 'active',
        poster: '🚀',
        description: 'Peter Quill deve reunir sua equipe para defender o universo e proteger Rocket.',
        director: 'James Gunn',
        cast: 'Chris Pratt, Zoe Saldaña, Dave Bautista',
        quality: ['4K', '1080p', '720p'],
        views: 1890,
        addedAt: '2023-08-20'
    },
    {
        id: '4',
        title: 'Barbie',
        year: 2023,
        category: 'Comédia',
        categoryId: '2',
        duration: '114 min',
        rating: '7.0',
        status: 'active',
        poster: '💖',
        description: 'Barbie e Ken saem da Barbilândia para o mundo real em uma jornada de autodescoberta.',
        director: 'Greta Gerwig',
        cast: 'Margot Robbie, Ryan Gosling, America Ferrera',
        quality: ['4K', '1080p', '720p'],
        views: 3100,
        addedAt: '2023-09-10'
    },
    {
        id: '5',
        title: 'Pobres Criaturas',
        year: 2023,
        category: 'Drama',
        categoryId: '3',
        duration: '141 min',
        rating: '8.3',
        status: 'active',
        poster: '🧪',
        description: 'Bella Baxter é trazida de volta à vida pelo cientista Dr. Godwin Baxter.',
        director: 'Yorgos Lanthimos',
        cast: 'Emma Stone, Mark Ruffalo, Willem Dafoe',
        quality: ['4K', '1080p'],
        views: 890,
        addedAt: '2024-01-05'
    },
    {
        id: '6',
        title: 'Godzilla x Kong: O Novo Império',
        year: 2024,
        category: 'Ação',
        categoryId: '1',
        duration: '115 min',
        rating: '6.5',
        status: 'active',
        poster: '🦖',
        description: 'Godzilla e Kong enfrentam uma ameaça que coloca em risco sua existência e a humanidade.',
        director: 'Adam Wingard',
        cast: 'Rebecca Hall, Brian Tyree Henry, Dan Stevens',
        quality: ['4K', '1080p', '720p'],
        views: 1560,
        addedAt: '2024-04-01'
    },
    {
        id: '7',
        title: 'A Primeira Profecia',
        year: 2024,
        category: 'Terror',
        categoryId: '4',
        duration: '118 min',
        rating: '6.8',
        status: 'inactive',
        poster: '😈',
        description: 'Uma jovem americana descobre uma conspiração no Vaticano que pode trazer o Anticristo.',
        director: 'Arkasha Stevenson',
        cast: 'Nell Tiger Free, Tawfeek Barhom',
        quality: ['1080p', '720p'],
        views: 420,
        addedAt: '2024-04-15'
    },
    {
        id: '8',
        title: 'Divertida Mente 2',
        year: 2024,
        category: 'Animação',
        categoryId: '6',
        duration: '96 min',
        rating: '7.8',
        status: 'active',
        poster: '🧠',
        description: 'Riley entra na puberdade e novas emoções aparecem na sua mente.',
        director: 'Kelsey Mann',
        cast: 'Amy Poehler, Maya Hawke, Ayo Edebiri',
        quality: ['4K', '1080p', '720p'],
        views: 2890,
        addedAt: '2024-06-15'
    }
]

export const mockSeriesCategories = [
    { id: '1', name: 'Drama', count: 35 },
    { id: '2', name: 'Comédia', count: 28 },
    { id: '3', name: 'Ação/Aventura', count: 22 },
    { id: '4', name: 'Ficção Científica', count: 18 },
    { id: '5', name: 'Suspense/Thriller', count: 20 },
    { id: '6', name: 'Crime', count: 15 },
    { id: '7', name: 'Fantasia', count: 12 },
    { id: '8', name: 'Documentário', count: 10 }
]

export const mockSeries = [
    {
        id: '1',
        title: 'The Last of Us',
        year: 2023,
        category: 'Drama',
        categoryId: '1',
        seasons: 2,
        episodes: 17,
        status: 'active',
        poster: '🍄',
        description: 'Em um mundo pós-apocalíptico, Joel é contratado para transportar Ellie através dos EUA.',
        network: 'HBO',
        cast: 'Pedro Pascal, Bella Ramsey',
        rating: '8.8',
        quality: ['4K', '1080p', '720p'],
        views: 4560,
        addedAt: '2023-01-15'
    },
    {
        id: '2',
        title: 'House of the Dragon',
        year: 2022,
        category: 'Fantasia',
        categoryId: '7',
        seasons: 2,
        episodes: 18,
        status: 'active',
        poster: '🐉',
        description: 'A história da Casa Targaryen, 200 anos antes dos eventos de Game of Thrones.',
        network: 'HBO',
        cast: 'Matt Smith, Emma D\'Arcy, Olivia Cooke',
        rating: '8.4',
        quality: ['4K', '1080p', '720p'],
        views: 5230,
        addedAt: '2022-08-21'
    },
    {
        id: '3',
        title: 'Breaking Bad',
        year: 2008,
        category: 'Crime',
        categoryId: '6',
        seasons: 5,
        episodes: 62,
        status: 'active',
        poster: '🧪',
        description: 'Um professor de química do ensino médio se torna fabricante de metanfetamina.',
        network: 'AMC',
        cast: 'Bryan Cranston, Aaron Paul',
        rating: '9.5',
        quality: ['4K', '1080p', '720p'],
        views: 8900,
        addedAt: '2020-05-10'
    },
    {
        id: '4',
        title: 'Stranger Things',
        year: 2016,
        category: 'Ficção Científica',
        categoryId: '4',
        seasons: 4,
        episodes: 34,
        status: 'active',
        poster: '👾',
        description: 'Crianças de Hawkins enfrentam forças sobrenaturais e experimentos secretos do governo.',
        network: 'Netflix',
        cast: 'Millie Bobby Brown, Finn Wolfhard',
        rating: '8.7',
        quality: ['4K', '1080p', '720p'],
        views: 7650,
        addedAt: '2021-07-01'
    },
    {
        id: '5',
        title: 'The Bear',
        year: 2022,
        category: 'Drama',
        categoryId: '1',
        seasons: 3,
        episodes: 28,
        status: 'active',
        poster: '👨‍🍳',
        description: 'Um jovem chef retorna a Chicago para administrar a lanchonete de sua família.',
        network: 'FX',
        cast: 'Jeremy Allen White, Ayo Edebiri',
        rating: '8.6',
        quality: ['4K', '1080p'],
        views: 2340,
        addedAt: '2024-06-01'
    },
    {
        id: '6',
        title: 'Severance',
        year: 2022,
        category: 'Suspense/Thriller',
        categoryId: '5',
        seasons: 2,
        episodes: 19,
        status: 'active',
        poster: '🏢',
        description: 'Funcionários de uma empresa passam por um procedimento que separa suas memórias de trabalho das pessoais.',
        network: 'Apple TV+',
        cast: 'Adam Scott, Patricia Arquette',
        rating: '8.7',
        quality: ['4K', '1080p', '720p'],
        views: 1890,
        addedAt: '2024-01-17'
    },
    {
        id: '7',
        title: 'The Office',
        year: 2005,
        category: 'Comédia',
        categoryId: '2',
        seasons: 9,
        episodes: 201,
        status: 'active',
        poster: '📋',
        description: 'Documentário sobre o dia a dia dos funcionários de uma empresa de papel em Scranton.',
        network: 'NBC',
        cast: 'Steve Carell, John Krasinski, Rainn Wilson',
        rating: '9.0',
        quality: ['1080p', '720p'],
        views: 12500,
        addedAt: '2019-01-01'
    },
    {
        id: '8',
        title: 'Shogun',
        year: 2024,
        category: 'Drama',
        categoryId: '1',
        seasons: 1,
        episodes: 10,
        status: 'active',
        poster: '⚔️',
        description: 'Um marinheiro inglês naufragado no Japão feudal se envolve em intrigas políticas.',
        network: 'FX',
        cast: 'Hiroyuki Sanada, Cosmo Jarvis, Anna Sawai',
        rating: '9.0',
        quality: ['4K', '1080p', '720p'],
        views: 3450,
        addedAt: '2024-02-27'
    }
]

