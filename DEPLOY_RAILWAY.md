# 🚀 Guia Completo de Deploy no Railway.app

Este guia vai te ajudar a fazer o deploy do **Dashboard DESAFIO 2026** no Railway.app e obter um **link permanente e profissional**.

---

## 📋 O que você vai precisar

1. **Conta no GitHub** (gratuita)
2. **Conta no Railway.app** (gratuita - $5 de crédito inicial)
3. **Arquivos do projeto** (ZIP que você baixou)

---

## ⏱️ Tempo estimado: 10-15 minutos

---

## PASSO 1: Preparar o Repositório no GitHub (5 minutos)

### 1.1 - Criar novo repositório

1. Acesse https://github.com
2. Clique no botão **"+"** no canto superior direito
3. Selecione **"New repository"**
4. Configure:
   - **Repository name**: `desafio-2026-dashboard`
   - **Description**: `Dashboard de Remuneração Variável - Rede Mais`
   - **Visibility**: Private (recomendado) ou Public
   - **NÃO marque** "Add a README file"
5. Clique em **"Create repository"**

### 1.2 - Fazer upload dos arquivos

1. **Extraia o ZIP** `desafio2026-railway-FINAL.zip` em uma pasta no seu computador
2. Na página do repositório recém-criado, clique em **"uploading an existing file"**
3. **Arraste TODOS os arquivos** da pasta extraída para a área de upload
4. Aguarde o upload completar (pode levar 2-3 minutos)
5. No campo de commit message, escreva: `Initial commit - Dashboard DESAFIO 2026`
6. Clique em **"Commit changes"**

✅ **Pronto!** Seu código está no GitHub.

---

## PASSO 2: Criar Conta no Railway.app (2 minutos)

1. Acesse https://railway.app
2. Clique em **"Login"** no canto superior direito
3. Escolha **"Login with GitHub"**
4. Autorize o Railway a acessar sua conta do GitHub
5. Você receberá **$5 de crédito gratuito** (suficiente para vários meses)

✅ **Conta criada!**

---

## PASSO 3: Criar Projeto no Railway (3 minutos)

### 3.1 - Novo Projeto

1. No dashboard do Railway, clique em **"New Project"**
2. Selecione **"Deploy from GitHub repo"**
3. Se for a primeira vez, clique em **"Configure GitHub App"**
4. Autorize o Railway a acessar seus repositórios
5. Selecione o repositório **`desafio-2026-dashboard`**

### 3.2 - Aguardar Detecção Automática

O Railway vai detectar automaticamente:
- ✅ Dockerfile
- ✅ railway.json
- ✅ Configurações de build

**Aguarde 1-2 minutos** enquanto o Railway prepara o ambiente.

---

## PASSO 4: Adicionar Banco de Dados MySQL (2 minutos)

### 4.1 - Adicionar MySQL

1. No projeto do Railway, clique em **"+ New"**
2. Selecione **"Database"**
3. Escolha **"Add MySQL"**
4. Aguarde a criação do banco (30 segundos)

### 4.2 - Obter URL de Conexão

1. Clique no serviço **MySQL** que acabou de criar
2. Vá na aba **"Connect"**
3. Copie a **"MySQL Connection URL"** (começa com `mysql://`)

---

## PASSO 5: Configurar Variáveis de Ambiente (2 minutos)

### 5.1 - Adicionar DATABASE_URL

1. Clique no serviço principal do projeto (não no MySQL)
2. Vá na aba **"Variables"**
3. Clique em **"+ New Variable"**
4. Configure:
   - **Variable Name**: `DATABASE_URL`
   - **Value**: Cole a URL do MySQL que você copiou
5. Clique em **"Add"**

### 5.2 - Adicionar NODE_ENV

1. Clique em **"+ New Variable"** novamente
2. Configure:
   - **Variable Name**: `NODE_ENV`
   - **Value**: `production`
3. Clique em **"Add"**

---

## PASSO 6: Fazer Deploy (5-10 minutos)

### 6.1 - Iniciar Deploy

1. Volte para a aba **"Deployments"**
2. Clique em **"Deploy"** (ou aguarde o deploy automático iniciar)
3. Acompanhe os logs de build em tempo real

### 6.2 - O que vai acontecer:

```
✅ Clonando repositório do GitHub
✅ Instalando dependências (pnpm install)
✅ Gerando build do frontend web (expo export)
✅ Gerando build do backend (esbuild)
✅ Criando imagem Docker
✅ Iniciando servidor
```

**Tempo estimado**: 5-10 minutos (primeiro deploy é mais lento)

### 6.3 - Verificar Sucesso

Quando aparecer **"Success"** em verde, o deploy está completo!

---

## PASSO 7: Obter Link Permanente (1 minuto)

### 7.1 - Gerar Domínio Público

1. Vá na aba **"Settings"**
2. Role até a seção **"Networking"**
3. Clique em **"Generate Domain"**
4. O Railway vai gerar um domínio tipo: `desafio-2026-production.up.railway.app`

### 7.2 - Testar o Link

1. Copie o domínio gerado
2. Abra em uma nova aba do navegador
3. Você deve ver a tela de login do **DESAFIO 2026**! 🎉

---

## PASSO 8: Migrar Dados do Banco (IMPORTANTE!)

Seu dashboard está online, mas o banco de dados está vazio. Você precisa migrar os dados.

### 8.1 - Opção 1: Exportar/Importar via Manus

1. No Manus, vá em **Database** (painel direito)
2. Exporte cada tabela como SQL
3. No Railway, clique no serviço **MySQL**
4. Vá em **"Data"** → **"Query"**
5. Cole e execute os comandos SQL de criação de tabelas e inserção de dados

### 8.2 - Opção 2: Usar Drizzle Migrations (Recomendado)

Se você tiver acesso ao terminal local:

```bash
# 1. Configure a DATABASE_URL do Railway no seu .env local
DATABASE_URL="mysql://usuario:senha@host:porta/database"

# 2. Execute as migrations
pnpm run db:push

# 3. Execute os scripts de população (se houver)
```

---

## 🎯 PRONTO! Seu Dashboard está no ar!

Agora você tem:
- ✅ **Link permanente**: `https://seu-projeto.up.railway.app`
- ✅ **Backend rodando 24/7**
- ✅ **Banco de dados MySQL hospedado**
- ✅ **Deploy automático** (a cada push no GitHub)
- ✅ **SSL/HTTPS** (segurança automática)

---

## 🔧 Configurações Opcionais

### Domínio Personalizado

1. No Railway, vá em **Settings** → **Networking**
2. Clique em **"Custom Domain"**
3. Digite seu domínio (ex: `desafio2026.redemais.com.br`)
4. Siga as instruções para configurar DNS

### Monitoramento

1. Vá na aba **"Observability"**
2. Veja métricas de:
   - CPU e memória
   - Requisições por segundo
   - Tempo de resposta
   - Logs em tempo real

---

## 💰 Custos

O Railway oferece:
- **$5 de crédito gratuito** ao criar conta
- **500 horas gratuitas por mês** no plano Hobby
- Custo estimado: **$5-10/mês** para este projeto

---

## 🆘 Problemas Comuns

### Erro: "Build failed"

**Solução**: Verifique os logs de build. Geralmente é falta de variável de ambiente.

### Erro: "Application failed to respond"

**Solução**: 
1. Verifique se a variável `PORT` está configurada (Railway define automaticamente)
2. Veja os logs na aba "Deployments"

### Banco de dados não conecta

**Solução**:
1. Verifique se a `DATABASE_URL` está correta
2. Certifique-se de que o MySQL está rodando (ícone verde)

---

## 📞 Suporte

- **Railway Docs**: https://docs.railway.app
- **Railway Discord**: https://discord.gg/railway
- **GitHub Issues**: Crie uma issue no seu repositório

---

## 🚀 Próximos Passos

1. **Configurar domínio personalizado**
2. **Configurar backups automáticos do banco**
3. **Adicionar monitoramento de uptime**
4. **Configurar CI/CD para testes automáticos**

---

**Desenvolvido por Igor Leonardo**  
Dashboard DESAFIO 2026 - Rede Mais
