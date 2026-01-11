# Design do Dashboard DESAFIO 2026

## Visão Geral
Dashboard de remuneração variável com temática épica de batalha no coliseu romano, combinando elementos visuais impactantes na tela de login com uma interface corporativa clean e profissional no interior da aplicação.

## Orientação
- **Mobile portrait (9:16)** - Design otimizado para uso com uma mão
- **Responsivo** - Funciona perfeitamente em web/desktop também

## Paleta de Cores
- **Preto** (#000000, #0F0F0F, #1A1A1A) - Base e backgrounds
- **Laranja/Vermelho Fogo** (#FF4500, #FF6B35, #FF8C42) - Acentos e CTAs
- **Dourado** (#FFD700, #FFA500, #DAA520) - Detalhes e medalhas (uso discreto)
- **Cinza** (#333333, #666666, #999999) - Textos secundários e bordas
- **Branco** (#FFFFFF, #F5F5F5) - Textos principais

## Degradês 3D
- Usar gradientes sutis para dar profundidade
- Sombras suaves para elementos flutuantes
- Efeito de relevo discreto em cards e botões

## Estrutura de Telas

### 1. Tela de Login (Épica)
**Conteúdo:**
- Background: Coliseu em chamas (imagem fornecida pelo usuário)
- Logo Rede Mais (centralizada no topo)
- Título "DESAFIO 2026" com efeito dourado 3D
- Campos de login (usuário e senha) com fundo semi-transparente
- Botão "ENTRAR" com gradiente laranja/vermelho

**Funcionalidade:**
- Autenticação por usuário/senha
- Validação de credenciais
- Feedback visual de erro/sucesso

### 2. Dashboard Principal (Clean Corporativo)
**Cabeçalho:**
- Logo Rede Mais (esquerda)
- Texto "DESAFIO 2026" (ao lado do logo)
- Nome do usuário logado (direita)
- Botão de logout (ícone)

**Conteúdo Principal:**
- **Cards de Indicadores** (grid responsivo):
  - Faturamento Total
  - Faturamento Delivery
  - Lucro Bruto
  - Faturamento Horti (FLV)
  - Faturamento Açougues
  - Quebras Horti
  - Quebras Carnes
  - R$ DDE | +30 dias
  - Check Lists (Operacional, Segurança Alimentar, Gestão)
  - Estoques
  - Compras

**Cada Card Contém:**
- Ícone representativo
- Nome do indicador
- Valor da meta
- Valor realizado
- Percentual de atingimento
- Etiqueta de variação vs. período anterior (quando aplicável)
- Barra de progresso visual

**Seção de Remuneração:**
- Card destacado com cálculo da remuneração variável
- Exibição dos escalonamentos (90%, 95%, 100%)
- Valor a receber baseado no atingimento

### 3. Tela de Relatórios
**Conteúdo:**
- Filtros de período (mês/ano)
- Seletor de tipo de relatório:
  - Faturamento Geral
  - Faturamento por Filial
  - Faturamento Açougues (geral e por filial)
  - Faturamento FLV/Horti (geral e por filial)
  - Lucro Bruto
- Botão "Exportar" (PDF/Excel)
- Visualização de gráficos comparativos

### 4. Tela de Histórico
**Conteúdo:**
- Timeline de períodos anteriores
- Comparativo de performance
- Gráficos de evolução
- Detalhamento por indicador

## Fluxos Principais

### Fluxo de Login
1. Usuário abre o app → Tela de Login épica
2. Insere credenciais
3. Toca em "ENTRAR"
4. Sistema valida
5. Redireciona para Dashboard Principal

### Fluxo de Visualização de Metas
1. Usuário está no Dashboard
2. Visualiza cards de indicadores
3. Vê metas, realizados e percentuais
4. Identifica áreas de atenção (vermelho/amarelo/verde)
5. Verifica remuneração calculada

### Fluxo de Relatórios
1. Usuário toca em "Relatórios" (tab ou menu)
2. Seleciona tipo de relatório
3. Define período
4. Visualiza dados
5. Toca em "Exportar"
6. Recebe arquivo (PDF/Excel)

### Fluxo de Histórico
1. Usuário toca em "Histórico"
2. Seleciona indicador específico
3. Visualiza evolução temporal
4. Compara com períodos anteriores

## Componentes Visuais

### Ícones
- Usar ícones SF Symbols (iOS) / Material Icons (Android/Web)
- Estilo: filled/solid para melhor visibilidade
- Tamanho: 24-32px para cards, 20px para botões

### Tipografia
- **Títulos**: Bold, 24-32px
- **Subtítulos**: Semibold, 18-20px
- **Corpo**: Regular, 14-16px
- **Legendas**: Regular, 12-14px
- Fonte: System default (SF Pro no iOS, Roboto no Android)

### Cards
- Border radius: 12-16px
- Padding: 16-20px
- Shadow: sutil (elevation 2-4)
- Background: branco/cinza claro (light mode), cinza escuro (dark mode)

### Botões
- Primários: gradiente laranja/vermelho, texto branco
- Secundários: outline, texto laranja
- Border radius: 8-12px
- Padding: 12-16px vertical, 24-32px horizontal

## Responsividade

### Mobile (< 768px)
- Cards em coluna única
- Menu em bottom tab bar
- Cabeçalho compacto

### Tablet/Desktop (>= 768px)
- Cards em grid 2-3 colunas
- Menu lateral ou top bar
- Cabeçalho expandido

## Acessibilidade
- Contraste adequado (WCAG AA)
- Tamanhos de toque mínimos (44x44px)
- Labels descritivos para screen readers
- Suporte a dark mode

## Animações
- Transições suaves entre telas (300ms)
- Feedback visual em toques (scale 0.97)
- Loading states com spinners
- Sem exageros visuais
