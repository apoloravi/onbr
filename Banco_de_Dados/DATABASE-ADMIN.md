# Banco de Dados e Usuário Admin

## Banco de Dados

O backend usa **MySQL** (ou MariaDB).

### Criar o banco

O backend cria automaticamente o banco e as tabelas na primeira execução. Não precisa rodar SQL manualmente.

Porém, o MySQL precisa estar instalado e acessível.

### Instalar MySQL (se não tiver)

**Windows:**
- Baixe do site oficial ou use XAMPP/WAMP

**Linux:**
```bash
sudo apt update
sudo apt install mysql-server
sudo systemctl start mysql
```

**Docker:**
```bash
docker run -d --name mysql \
  -e MYSQL_ROOT_PASSWORD=senha123 \
  -e MYSQL_DATABASE=iptv_admin \
  -p 3306:3306 \
  mysql:8
```

### Configurar acesso

Configure as variáveis de ambiente do backend:

```
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=sua_senha
DB_NAME=iptv_admin
```

Ou use URL completa:

```
DATABASE_URL=mysql://root:senha@localhost:3306/iptv_admin
```

### Em serviços como EasyPanel

O próprio painel cria o MySQL. Configure as variáveis de ambiente com os dados fornecidos.

---

## Criar Usuário Admin

O backend vem com um script para criar o admin.

### Opção 1: Via script (recomendado)

```bash
cd iptv-backend

# Build primeiro
npm run build

# Criar admin com valores padrão
node dist/scripts/create-admin.js
```

**Credenciais padrão:**
- Email: luizducho23@gmail.com
- Senha: admin123

### Opção 2: Customizar email/senha

```bash
# Windows (PowerShell)
$env:ADMIN_EMAIL="seuemail@email.com"
$env:ADMIN_PASSWORD="sua_senha_forte"
$env:ADMIN_NAME="Seu Nome"
node dist/scripts/create-admin.js

# Linux/Mac
ADMIN_EMAIL="seuemail@email.com" \
ADMIN_PASSWORD="sua_senha_forte" \
ADMIN_NAME="Seu Nome" \
node dist/scripts/create-admin.js
```

### Opção 3: Inserir direto no MySQL

Se preferir fazer manualmente:

```sql
-- Gere o hash da senha em: https://bcrypt-generator.com/
-- Use 10 rounds

INSERT INTO admin_users (id, email, password_hash, full_name, role, status)
VALUES (
    UUID(),
    'seuemail@email.com',
    '$2a$10$hash_gerado_aqui',
    'Seu Nome',
    'admin',
    'active'
);
```

---

## Resetar senha

Se esquecer a senha, rode o script novamente. Ele atualiza a senha se o email já existir:

```bash
ADMIN_EMAIL="email_existente@email.com" \
ADMIN_PASSWORD="nova_senha" \
node dist/scripts/create-admin.js
```

---

## Testar login

Acesse o Admin Panel e faça login com as credenciais criadas.

Se não funcionar:

1. Verifique se o backend está rodando
2. Confira se o banco está acessível
3. Rode o script create-admin novamente e veja o output
