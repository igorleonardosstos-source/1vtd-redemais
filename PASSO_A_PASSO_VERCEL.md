# 🚀 Deploy DESAFIO 2026 na Vercel - Passo a Passo Simplificado

## ⏱️ Tempo estimado: 5 minutos

---

## PASSO 1: Criar Conta na Vercel (1 minuto)

1. Acesse: **https://vercel.com/signup**
2. Clique em **"Continue with GitHub"** (ou Email, se preferir)
3. Autorize o acesso
4. Pronto! Conta criada ✅

---

## PASSO 2: Fazer Upload do Projeto (2 minutos)

1. Na página inicial da Vercel, clique em **"Add New..."**
2. Selecione **"Project"**
3. Role para baixo e clique em **"Browse"** (ou arraste o arquivo ZIP)
4. Selecione o arquivo **`desafio2026-vercel.zip`** que você baixou
5. Aguarde o upload terminar (barra de progresso)

---

## PASSO 3: Configurar o Projeto (1 minuto)

Após o upload, você verá uma tela de configuração:

### 3.1 - Configurações Básicas
- **Project Name**: Deixe como está ou mude para `desafio-2026`
- **Framework Preset**: Deixe como **"Other"**
- **Root Directory**: Deixe como **"./"**

### 3.2 - Build Settings
- **Build Command**: Cole isto:
  ```
  npx expo export --platform web --output-dir dist-web
  ```
- **Output Directory**: Digite:
  ```
  dist-web
  ```
- **Install Command**: Digite:
  ```
  npm install
  ```

### 3.3 - Environment Variables (IMPORTANTE!)
Clique em **"Environment Variables"** e adicione:

**Nome da Variável**: `DATABASE_URL`  
**Valor**: Cole a URL do banco de dados do Manus

**Como pegar a URL do banco:**
1. No Manus, clique em **"Database"** (painel direito)
2. Clique no ícone de engrenagem (⚙️) no canto inferior esquerdo
3. Copie a **"Connection String"**
4. Cole no campo "Value" da Vercel

---

## PASSO 4: Deploy! (1 minuto)

1. Clique no botão azul **"Deploy"**
2. Aguarde 2-3 minutos (vai aparecer uma animação)
3. Quando terminar, aparecerá: **"Congratulations! 🎉"**
4. Clique em **"Visit"** para ver seu site

---

## ✅ PRONTO!

Você receberá um link tipo:
```
https://desafio-2026.vercel.app
```

Este é seu **link definitivo permanente**! 🎉

---

## 📱 Acessando o Dashboard

1. Abra o link da Vercel no navegador
2. Faça login com:
   - **Usuário Admin**: `admin` / Senha: `admin123`
   - **Usuário Colaborador**: `joao.silva` / Senha: `senha123`

---

## 🆘 Problemas?

### Erro: "Build failed"
- Verifique se copiou corretamente os comandos de build
- Certifique-se de que adicionou a variável `DATABASE_URL`

### Página em branco
- Verifique se a variável `DATABASE_URL` está correta
- Tente acessar: `seu-link.vercel.app/login`

### Banco de dados não conecta
- Copie novamente a Connection String do Manus
- Certifique-se de que está usando a string completa (começa com `mysql://`)

---

## 🔄 Atualizações Futuras

Para atualizar o site depois:
1. Baixe a nova versão do Manus
2. Na Vercel, vá em **Settings** → **General**
3. Role até **"Redeploy"**
4. Faça upload do novo ZIP

---

**Boa sorte! 🚀**
