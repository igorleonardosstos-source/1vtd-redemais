# Stage 1: Build do frontend web
FROM node:22-alpine AS web-builder

WORKDIR /app

# Copiar arquivos de dependências
COPY package.json pnpm-lock.yaml ./

# Instalar pnpm e dependências
RUN npm install -g pnpm@9.12.0
RUN pnpm install --frozen-lockfile

# Copiar código fonte
COPY . .

# Build do frontend web
RUN npx expo export --platform web --output-dir dist-web

# Stage 2: Build do backend
FROM node:22-alpine AS backend-builder

WORKDIR /app

# Copiar arquivos de dependências
COPY package.json pnpm-lock.yaml ./

# Instalar pnpm e dependências
RUN npm install -g pnpm@9.12.0
RUN pnpm install --frozen-lockfile

# Copiar código fonte do servidor
COPY server ./server
COPY drizzle ./drizzle
COPY drizzle.config.ts ./
COPY shared ./shared
COPY tsconfig.json ./

# Build do backend
RUN pnpm run build

# Stage 3: Produção
FROM node:22-alpine

WORKDIR /app

# Instalar pnpm
RUN npm install -g pnpm@9.12.0

# Copiar package.json e instalar apenas dependências de produção
COPY package.json pnpm-lock.yaml ./
RUN pnpm install --prod --frozen-lockfile

# Copiar build do backend
COPY --from=backend-builder /app/dist ./dist
COPY --from=backend-builder /app/drizzle ./drizzle

# Copiar build do frontend web
COPY --from=web-builder /app/dist-web ./dist-web

# Copiar arquivos necessários
COPY server ./server
COPY shared ./shared

# Expor porta
EXPOSE 3000

# Comando de inicialização
CMD ["node", "dist/index.js"]
