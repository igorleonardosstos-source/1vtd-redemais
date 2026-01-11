# 🚀 Guia Completo: Deploy na Vercel

## 📋 Pré-requisitos

- Conta no GitHub (gratuita)
- Conta na Vercel (gratuita)
- Connection String do banco de dados Manus

---

## 🎯 MÉTODO 1: Via GitHub (Recomendado - Deploy Automático)

### Passo 1: Criar Repositório no GitHub

1. Acesse: https://github.com/new
2. Nome do repositório: `desafio-2026`
3. Visibilidade: **Private** (recomendado) ou Public
4. **NÃO** marque "Add README"
5. Clique em **"Create repository"**

### Passo 2: Fazer Upload dos Arquivos

1. Na página do repositório criado, clique em **"uploading an existing file"**
2. **Arraste TODOS os arquivos** deste ZIP para a área de upload
3. Aguarde o upload terminar (pode demorar 2-3 minutos)
4. Na caixa de texto, escreva: `Initial commit - Dashboard DESAFIO 2026`
5. Clique em **"Commit changes"**

### Passo 3: Conectar com Vercel

1. Acesse: https://vercel.com/new
2. Clique em **"Import Git Repository"**
3. Selecione seu repositório `desafio-2026`
4. Clique em **"Import"**

### Passo 4: Configurar Build na Vercel

Na tela de configuração:

**Framework Preset:** Other

**IMPORTANTE:** Deixe TODOS os campos de build VAZIOS!

A Vercel usará automaticamente as configurações do arquivo `vercel.json` que já está no projeto.

**NÃO preencha:**
- Build Command (deixe vazio)
- Output Directory (deixe vazio)  
- Install Command (deixe vazio)

Tudo já está configurado no `vercel.json`!

### Passo 5: Adicionar Variável de Ambiente

1. Clique em **"Environment Variables"**
2. Adicione:

**Key (Nome):**
```
DATABASE_URL
```

**Value (Valor):**
```
Copie a Connection String do Manus Database Settings
```

**Como pegar a Connection String:**
- No Manus → Database (painel direito) → ⚙️ Settings (canto inferior esquerdo)
- Copie a "Connection String" completa
- Cole no campo "Value" da Vercel

### Passo 6: Deploy!

1. Clique em **"Deploy"**
2. Aguarde 3-5 minutos
3. Quando terminar, clique em **"Visit"**
4. Seu dashboard estará no ar! 🎉

---

## 🎯 MÉTODO 2: Upload Direto na Vercel (Mais Rápido)

### Passo 1: Acessar Vercel

1. Acesse: https://vercel.com/new
2. Clique em **"Browse"** ou arraste este ZIP

### Passo 2: Fazer Upload

1. Selecione este arquivo ZIP
2. Aguarde o upload

### Passo 3: Configurar

Mesmas configurações do Método 1 (Passo 4, 5, 6)

---

## ✅ Verificação Pós-Deploy

### Teste o Login

1. Acesse o link gerado pela Vercel
2. Faça login com:
   - **Admin**: `admin` / `admin123`
   - **Colaborador**: `joao.silva` / `senha123`

### Se Aparecer Erro 500 ou "Database Error":

1. Verifique se a variável `DATABASE_URL` está correta
2. Na Vercel: Settings → Environment Variables
3. Edite `DATABASE_URL` e cole novamente a Connection String
4. Clique em **"Redeploy"**

---

## 🌐 Domínio Personalizado (Opcional)

### Seu Link Padrão:
```
https://seu-projeto.vercel.app
```

### Para Domínio Próprio:

1. Na Vercel: Settings → Domains
2. Adicione: `desafio.seudominio.com.br`
3. Configure DNS no seu provedor:
   - Tipo: CNAME
   - Nome: desafio
   - Valor: cname.vercel-dns.com

---

## 🔄 Atualizações Futuras

### Via GitHub (Automático):

1. Faça alterações no Manus
2. Baixe os arquivos atualizados
3. Faça upload no GitHub (substitua os arquivos)
4. Vercel detecta e faz deploy automático!

### Via Vercel (Manual):

1. Baixe arquivos do Manus
2. Na Vercel: Deployments → Redeploy
3. Faça upload dos novos arquivos

---

## 📞 Suporte

- **Vercel Docs**: https://vercel.com/docs
- **GitHub Docs**: https://docs.github.com

---

## 🎉 Pronto!

Seu dashboard DESAFIO 2026 está no ar com link definitivo permanente!

**Link de Exemplo:**
```
https://desafio-2026.vercel.app
```

Compartilhe com sua equipe e comece a usar! 🚀
