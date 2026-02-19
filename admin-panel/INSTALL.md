# Admin Panel - Guia de Instalação

## Requisitos

- Node.js 18+
- Backend rodando

## Instalação

```bash
cd admin-panel
npm install
```

## Configurar API

Edite `.env` ou crie se não existir:

```
VITE_API_URL=http://localhost:3001
```

Em produção, use a URL pública do backend.

## Rodar Dev

```bash
npm run dev
```

Acesse: http://localhost:5173

## Build Produção

```bash
npm run build
```

Gera pasta `dist/` com arquivos estáticos.

## Servir em Produção

A pasta `dist/` precisa ser servida por um servidor web.

**Nginx:**

```nginx
server {
    listen 80;
    root /caminho/para/admin-panel/dist;
    index index.html;
    
    location / {
        try_files $uri $uri/ /index.html;
    }
    
    location /api {
        proxy_pass http://localhost:3001;
    }
}
```

**Apache (.htaccess dentro de dist/):**

```apache
RewriteEngine On
RewriteBase /
RewriteCond %{REQUEST_FILENAME} !-f
RewriteCond %{REQUEST_FILENAME} !-d
RewriteRule . /index.html [L]
```

## Problemas Comuns

**Tela branca após deploy**
- Verifique se o .htaccess ou config do nginx permite SPA routing
- Abra o console do navegador e veja os erros

**Não conecta no backend**
- Verifique VITE_API_URL
- Backend precisa ter CORS liberado
