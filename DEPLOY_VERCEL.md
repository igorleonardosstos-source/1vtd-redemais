# 🚀 Guia de Deploy - DESAFIO 2026 na Vercel

Este guia te ajudará a fazer o deploy do Dashboard DESAFIO 2026 na Vercel e obter um **link definitivo permanente**.

---

## 📋 Pré-requisitos

1. Conta gratuita na Vercel ([criar aqui](https://vercel.com/signup))
2. Arquivos do projeto (você já tem!)

---

## 🎯 Opção 1: Deploy via Interface Web (MAIS FÁCIL)

### Passo 1: Baixar o Projeto
1. No Manus, vá em **Code** (painel direito)
2. Clique em **"Download All Files"**
3. Salve o arquivo ZIP no seu computador

### Passo 2: Acessar Vercel
1. Acesse [vercel.com](https://vercel.com)
2. Faça login ou crie uma conta gratuita
3. Clique em **"Add New..."** → **"Project"**

### Passo 3: Fazer Upload
1. Clique em **"Browse"** ou arraste o ZIP
2. Aguarde o upload terminar
3. Vercel detectará automaticamente as configurações

### Passo 4: Configurar Variáveis de Ambiente
**IMPORTANTE**: Antes de fazer deploy, adicione estas variáveis:

```
DATABASE_URL=sua_url_do_banco_aqui
```

Para obter a URL do banco:
- No Manus, vá em **Database** → **Settings** (canto inferior esquerdo)
- Copie a **Connection String**
- Cole na Vercel como valor de `DATABASE_URL`

### Passo 5: Deploy!
1. Clique em **"Deploy"**
2. Aguarde 2-3 minutos
3. Pronto! Você receberá um link tipo: `https://desafio-2026.vercel.app`

---

## 🎯 Opção 2: Deploy via GitHub (RECOMENDADO PARA ATUALIZAÇÕES)

### Passo 1: Criar Repositório no GitHub
1. Acesse [github.com](https://github.com)
2. Clique em **"New repository"**
3. Nome: `desafio-2026`
4. Deixe como **Private** (ou Public, sua escolha)
5. Clique em **"Create repository"**

### Passo 2: Fazer Upload dos Arquivos
1. Baixe o projeto do Manus (Code → Download All Files)
2. Extraia o ZIP
3. No GitHub, clique em **"uploading an existing file"**
4. Arraste todos os arquivos
5. Clique em **"Commit changes"**

### Passo 3: Conectar com Vercel
1. Acesse [vercel.com](https://vercel.com)
2. Clique em **"Add New..."** → **"Project"**
3. Clique em **"Import Git Repository"**
4. Selecione seu repositório `desafio-2026`
5. Clique em **"Import"**

### Passo 4: Configurar
1. **Framework Preset**: Deixe como "Other"
2. **Build Command**: `npx expo export --platform web --output-dir dist-web`
3. **Output Directory**: `dist-web`
4. **Install Command**: `pnpm install`

### Passo 5: Adicionar Variáveis de Ambiente
Clique em **"Environment Variables"** e adicione:

```
DATABASE_URL=sua_url_do_banco_aqui
NODE_ENV=production
```

### Passo 6: Deploy!
1. Clique em **"Deploy"**
2. Aguarde 2-3 minutos
3. Pronto!

---

## ✅ Após o Deploy

Você receberá:
- **Link definitivo**: `https://seu-projeto.vercel.app`
- **Certificado SSL** automático (https)
- **CDN global** para velocidade máxima
- **Atualizações automáticas** (se usou GitHub)

---

## 🔧 Configurações Importantes

### Banco de Dados
O projeto precisa de acesso ao banco de dados do Manus. Existem 2 opções:

#### Opção A: Usar Banco do Manus (Temporário)
- Copie a URL do banco no Manus (Database → Settings)
- Cole como `DATABASE_URL` na Vercel
- ⚠️ **Atenção**: Este banco pode ser resetado pelo Manus

#### Opção B: Migrar para Banco Próprio (Recomendado)
Posso te ajudar a:
1. Exportar os dados do Manus
2. Criar banco gratuito no [Supabase](https://supabase.com) ou [PlanetScale](https://planetscale.com)
3. Importar os dados
4. Atualizar a `DATABASE_URL`

---

## 📱 Acesso Mobile

Após o deploy:
- **Web Desktop**: Acesse o link da Vercel no navegador
- **Web Mobile**: Acesse o mesmo link no celular
- **App Nativo**: Continue usando o APK compilado pelo Manus

---

## 🆘 Problemas Comuns

### Build falha com erro de memória
- Solução: Use a Opção 1 (upload direto do dist-web já compilado)

### Página em branco após deploy
- Verifique se adicionou a variável `DATABASE_URL`
- Verifique se o banco está acessível publicamente

### Erro 404 em rotas
- Já configurado no `vercel.json` - deve funcionar automaticamente

---

## 📞 Precisa de Ajuda?

Se tiver qualquer dúvida durante o processo, me avise que te ajudo!

---

**Boa sorte com o deploy! 🚀**
