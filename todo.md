# Project TODO - DESAFIO 2026

## ✅ CONCLUÍDO

### Infraestrutura
- [x] Tela de login ajustada (texto branco com borda dourada)
- [x] 22 usuários cadastrados (2 admins, 8 gerentes filial, 12 colaboradores)
- [x] Sistema de níveis de acesso implementado
- [x] Tela HOME com menu personalizado por nível
- [x] Todas as telas criadas (colaboradores e admin)
- [x] Estrutura de rotas corrigida

### Banco de Dados
- [x] Tabela de escalonamento criada
- [x] Tabela colaboradorIndicadores criada
- [x] Tabela realizadosConsolidados criada
- [x] Indicadores populados para todos os colaboradores
- [x] Queries e mutations tRPC implementadas

### Funcionalidades Implementadas
- [x] Formulário de lançamento consolidado (funcional com salvamento)
- [x] Central de Acessos com CRUD básico:
  - [x] Criar novo usuário
  - [x] Redefinir senhas
  - [x] Desativar usuários
  - [x] Listar todos os usuários
- [x] Tela "Minhas Metas" com organização por categorias
- [x] Mutations tRPC: salvarRealizadosConsolidados, criarIntegrante, redefinirSenha, desativarIntegrante

## 🚧 EM DESENVOLVIMENTO

### Distribuição Automática e Cálculo
- [x] Criar função de distribuição automática de realizados consolidados
- [x] Mutation processarRealizados implementada
- [x] Integração com formulário de lançamento
- [x] Implementar lógica de cálculo de % atingimento (realizado vs meta)
- [x] Implementar cálculo de remuneração com escalonamento (90%, 95%, 100%)
- [x] Query getPerformanceColaborador criada

### A### Atualização de Telas de Colaboradores
- [x] Tela "Minha Performance":
  - [x] Buscar dados reais do banco
  - [x] Exibir % atingimento por indicador
  - [x] Indicadores visuais (verde/amarelo/vermelho)
  - [x] Filtro mensal funcional
  - [x] Card de remuneração total
  - [x] Detalhamento por indicador com valor- [x] Tela "Acompanhe Indicadores":
  - [x] Gráficos de evolução mensal (barras)
  - [x] Estrutura para comparação com ano anterior
  - [x] Filtros funcionais (2026 / Ano Completo)
  - [x] Agregação de dados por indicador
  - [x] Média de atingimento- [ ] Tela "Afiando a Espada":
  - [ ] Sistema de projeção com entrada de realizado parcial
  - [ ] Cálculo de % projetado
  - [ ] Geração de plano de ação com metas diárias

### Central de Acessos - Funcionalidades Avançadas
- [ ] Edição de informações de usuário (cargo, filial, nível)
- [ ] Gestão de indicadores por colaborador:
  - [ ] Interface para adicionar indicadores
  - [ ] Interface para remover indicadores
  - [ ] Edição de valores de remuneração por indicador
- [ ] Configuração de escalonamento individual:
  - [ ] Interface para editar percentuais 90%, 95%, 100%
  - [ ] Salvamento por colaborador

### Telas Administrativas
- [ ] Tela "Performances":
  - [ ] Listar todos os colaboradores
  - [ ] Filtro por colaborador
  - [ ] Exibir meta x realizado por indicador
- [ ] Tela "Premiações":
  - [ ] Tabela com colaborador, indicadores e valores
  - [ ] Cálculo de remuneração total
  - [ ] Exportação em PDF
- [ ] Tela "Análise de Indicadores":
  - [ ] Gráficos de evolução consolidada
  - [ ] Comparativos por filial

## 📝 OBSERVAÇÕES
- Sistema de lançamento consolidado está funcional e salvando no banco
- Central de Acessos permite criar, redefinir senhas e desativar usuários
- Próximo foco: distribuição automática e cálculo de remuneração


## 🎯 IMPLEMENTAÇÃO FINAL

### Exportação PDF
- [x] Instalar biblioteca de geração de PDF
- [x] Criar função de exportação na tela Premiações
- [x] Incluir logo da Rede Mais no PDF
- [x] Formatar tabela profissionalmente
- [x] Filtros por mês e colaborador
- [x] Detalhamento completo por indicador

### Tela Afiando a Espada
- [x] Criar formulário de entrada de realizado parcial
- [x] Implementar cálculo de projeção linear
- [x] Gerar plano de ação com metas diárias
- [x] Exibir visualização clara dos resultados
- [x] Cards visuais com status colorido (verde/amarelo/vermelho)
- [x] Filtro por mês de referência
- [x] Cálculo de meta diária necessária para atingir 100%

### Gestão Avançada de Indicadores
- [x] Criar interface de edição de indicadores por colaborador
- [x] Permitir adicionar/remover indicadores
- [x] Editar valores de remuneração base
- [x] Editar percentuais de escalonamento (90%, 95%, 100%)
- [x] Salvar alterações no banco
- [x] Seleção de colaborador
- [x] Lista de indicadores disponíveis
- [x] Modals de adição e edição
- [x] Mutations tRPC implementadas


## 🔧 CORREÇÕES E MELHORIAS - NOVA ETAPA

### Correções de Bugs
- [x] Corrigir erro na tela Premiações por Colaborador (adicionado enabled no useQuery)
- [x] Corrigir duplicação de "Faturamento" no formulário (agora: Faturamento Total e Delivery)
- [x] Corrigir atualização de dados após preenchimento (adicionado refetchOnMount e staleTime: 0)

### Melhorias Tela de Login
- [x] Aplicar fonte Trajan no "DESAFIO 2026" com efeito dourado brilhante ultrarealista
- [x] Corrigir texto "Acesse sua Arena" para aparecer completo no PC
- [x] Aplicar fonte Poppins em "1 vitória por dia" com medalha ao lado
- [x] Tornar background responsivo para mobile (centralizado mostrando gladiador e leão)

### Novas Funcionalidades
- [x] Dashboard de Ranking dos colaboradores por performance
  - [x] Pódio top 3 com destaque
  - [x] Ranking completo ordenado por média de atingimento
  - [x] Cores por posição (ouro, prata, bronze)
  - [x] Destaque para o usuário logado
  - [x] Filtro por mês
  - [x] Exibição de remuneração total
- [x] Histórico de Evolução com gráficos comparativos trimestral/anual
  - [x] Visualização mensal, trimestral e anual
  - [x] Card de resumo anual com média e remuneração total
  - [x] Análise de tendência (crescente, estável, decrescente)
  - [x] Cores por nível de atingimento
  - [x] Evolução completa de todos os meses de 2026


## 🚀 DEPLOY VERCEL - LINK DEFINITIVO

### Preparação do Build
- [x] Criar build de produção otimizado para web (dist-web/)
- [x] Configurar scripts de build
- [x] Otimizar assets e bundle (2.5 MB total)

### Configuração Vercel
- [x] Criar vercel.json com configurações
- [x] Criar .vercelignore
- [x] Preparar instruções de deploy (DEPLOY_VERCEL.md)

### Entrega
- [x] Build pronto em dist-web/
- [x] Documentar processo de deploy completo
- [x] Fornecer instruções passo a passo (2 opções)


## 🔧 CORREÇÃO DEPLOY VERCEL

### Problemas Identificados
- [x] Erro de build travado no NPM registry (color-convert timeout)
- [x] Aviso sobre `builds` no vercel.json causando conflito
- [x] Simplificar configuração para evitar conflitos

### Correções
- [x] Remover configuração `builds` do vercel.json
- [x] Simplificar para usar apenas rotas SPA (rewrites)
- [x] Criar .vercel/project.json com configurações de build
- [ ] Atualizar GitHub e testar novo deploy


## 📦 ZIP COMPLETO PARA VERCEL - DEPLOY 100% FUNCIONAL

- [x] Criar .vercelignore otimizado (excluindo node_modules, .git, dist-web, logs)
- [x] Verificar vercel.json simplificado está correto
- [x] Criar README_VERCEL_DEPLOY.md com passo a passo completo (2 métodos)
- [x] Gerar ZIP limpo sem arquivos desnecessários (30 MB)
- [x] Incluir todas as dependências no package.json
- [x] Estrutura final do ZIP testada e validada


## 🔧 CORREÇÃO ERRO BUILD VERCEL - GERENCIADOR DE PACOTES

### Problema Identificado
- [x] Vercel tentando usar npm mas projeto configurado para pnpm
- [x] Erro ao ler app.config.ts (dependências não instaladas corretamente)
- [x] Avisos de configuração "node-linker" desconhecida (.npmrc)

### Solução
- [x] Remover .npmrc problemático
- [x] Adicionar buildCommand, outputDirectory e installCommand explícitos no vercel.json
- [x] Atualizar guia de deploy (deixar campos vazios na Vercel)
- [x] Configurar npm install antes do build


## 🔧 CORREÇÃO ERRO load-env.js

- [x] Remover import de './scripts/load-env.js' do app.config.ts
- [x] Comentar que variáveis são carregadas automaticamente pela Vercel
- [x] Gerar novo ZIP final corrigido (30 MB)


## 🚀 DEPLOY NO RAILWAY.APP - LINK PERMANENTE

- [x] Criar Dockerfile para build do projeto
- [x] Criar railway.json com configurações de deploy
- [x] Criar nixpacks.toml para configuração de build
- [x] Ajustar package.json com scripts de produção
- [x] Criar script de inicialização do servidor
- [x] Configurar variáveis de ambiente para Railway
- [x] Criar guia DEPLOY_RAILWAY.md com instruções completas
- [x] Adicionar servir arquivos estáticos no servidor Express
- [x] Criar .dockerignore para otimizar build
- [x] Gerar ZIP final para upload no GitHub (59 MB)
