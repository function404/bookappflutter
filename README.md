# App de Busca e Organização de Livros 📚

Aplicativo desenvolvido em Flutter para pesquisar livros por título ou autor, visualizar informações e salvar favoritos localmente. Projeto criado como atividade avaliativa.

## Dados do Projeto
- **Curso:** Análise e Desenvolvimento de Sistemas - Faculdade Senac Joinville
- **Unidade Curricular:** Desenvolvimento para Dispositivos Móveis

## Alunos
- [Gustavo](https://github.com/drypzz)
- [Matheus](https://github.com/MatheusSosterSenac)
- [Lincoln](https://github.com/function404)

## Tecnologias Utilizadas
- **Flutter & Dart:** Framework e linguagem base.
- **HTTP:** Consumo da API pública [Open Library](https://openlibrary.org/).
- **Shared Preferences:** Armazenamento local leve para persistir a lista de livros favoritos.
- **Material Design 3:** Componentes visuais modernos e responsivos.

## Descrição das principais funcionalidades

O aplicativo foi construído focado em usabilidade e na correta gestão de estados, oferecendo as seguintes funcionalidades:

- **Busca Dinâmica (Integração com API):** O usuário pode pesquisar livros por título ou autor através da API pública da Open Library. A interface responde em tempo real com indicadores de carregamento (*loading*) e trata cenários de erro de conexão ou quando a pesquisa não retorna resultados.
- **Listagem Rica:** Os resultados são exibidos em *cards* limpos e responsivos, contendo a miniatura da capa do livro, o título, o autor principal e um resumo curto (baseado na primeira frase da obra fornecida pela API).
- **Tela de Detalhes:** Ao clicar em um livro, o usuário é direcionado para uma visão detalhada que exibe a capa em maior resolução e informações adicionais, como o ano de publicação.
- **Gestão de Favoritos:** É possível favoritar ou desfavoritar livros com um único toque. Os livros favoritados ganham destaque visual e são centralizados em uma tela dedicada ("Meus Favoritos").
- **Persistência de Dados Local:** Utilizando o `shared_preferences`, a lista de favoritos é salva fisicamente no dispositivo do usuário. Isso garante que os dados persistam mesmo que o aplicativo seja totalmente fechado e reaberto.

## Observações sobre a organização do trabalho em equipe

A colaboração foi estruturada através do GitHub, com uma clara divisão de responsabilidades para evitar conflitos de código e garantir que todos tivessem uma participação técnica ativa. O escopo foi dividido em três pilares principais:

1. **Interface e Navegação (Gustavo):** Estruturação do esqueleto inicial em Flutter, configuração das rotas e construção de toda a UI.
2. **Integração de API e Estados (Matheus):** Construção da camada de serviço HTTP para consumo da Open Library, mapeamento do modelo de dados (`Book`) e controle de todos os estados visuais da aplicação.
3. **Persistência e Documentação (Lincoln):** Implementação do serviço de armazenamento local com `shared_preferences` para salvar os favoritos, integração dessa lógica com a interface e elaboração do README.

A união do consumo de dados externos com o armazenamento local simultâneo exigiu bastante alinhamento entre as partes. Nós amamos desafios! Eles nos impulsionam a crescer, e essa mentalidade foi fundamental para o andamento do projeto. O fluxo de trabalho exigiu que cada membro criasse suas próprias *branches* e abrisse *Pull Requests*. O grupo adotou a prática de revisar o código em conjunto antes de realizar os *merges* para a branch principal, garantindo um código limpo, estável e perfeitamente integrado.

## 💻 Como executar o projeto

1. Clone o repositório em sua máquina:
```bash
git clone git@github.com:function404/bookappflutter.git
```

2. Navegue até a pasta do projeto:
```bash
cd bookappflutter
```

3. Instale todas as dependências do ecossistema Flutter/Dart:
```bash
flutter pub get
```

4. Execute o aplicativo no seu emulador ou dispositivo físico:
```bash
flutter run
```