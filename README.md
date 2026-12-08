# TechMart - Sistema de Recomendação em Prolog

Atividade Final de **Lógica para Computação** que modela um sistema de recomendação de e-commerce personalizado utilizando programação lógica, manipulação de listas e base de dados dinâmica (`asserta`, `assertz` e `retract`).

## Estrutura do Projeto

- `main.pl`: Ponto de entrada que carrega os módulos do sistema (`base_dados.pl`, `manipulacao.pl` e `recomendacao.pl`).
- `base_dados.pl`: Declaração do predicado dinâmico `usuario/2` e dos fatos iniciais do catálogo estático `produto/3`.
- `manipulacao.pl`: Regras de cadastro e atualização dinâmica das listas de preferências em tempo de execução.
- `recomendacao.pl`: Motor de inferência para recomendação de produtos, menu interativo e simulação completa da história de Maria e João.
- `consultas.md`: Documentação das consultas e saídas obtidas no interpretador SWI-Prolog.

## Modelagem Lógica

### 1. Catálogo de Produtos (`produto/3` — estático)

Cada item da loja é representado pelo fato `produto(NomeProduto, Categoria, ListaCaracteristicas).`, organizado em quatro categorias principais:

- `smartphone` (`camera_alta_resolucao`, `android`, `ios`, `tela_amoled`, `caneta_spen`, `inteligencia_artificial`, `titanio`, `custo_beneficio`, `bateria_longa`)
- `tablet` (`tablets`, `android`, `ios`, `tela_grande`, `caneta_spen`, `custo_beneficio`)
- `casa_inteligente` (`automacao_residencial`, `controle_voz`, `iluminacao`, `controle_remoto`, `wifi`)
- `seguranca` (`seguranca_residencial`, `automacao_residencial`, `visao_noturna`, `biometria`, `alerta_celular`)

### 2. Perfis de Usuários (`usuario/2` — dinâmico)

Declarado com `:- dynamic usuario/2.` para permitir a inserção e atualização de interesses durante a execução:

- `usuario(maria, [camera_alta_resolucao, android]).`
- `usuario(joao, [automacao_residencial]).`

### 3. Regras de Manipulação e Inferência

- **Manipulação dinâmica:** Cadastro de usuários padrão (`assertz/1`) e prioritários/VIP (`asserta/1`), além de adição e remoção de preferências nas listas (`retract/1` + atualização da lista + `assertz/1`).
- **Recomendação:** Cruzamento entre a lista de preferências do usuário e a lista de características dos produtos utilizando pertinência (`member/2`).

## Como Executar (SWI-Prolog)

1. Abra o terminal na pasta raiz do projeto.
2. Inicie o interpretador carregando o arquivo principal:
   ```bash
   swipl -s main.pl
   ```
