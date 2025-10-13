# 🔗 Encurtador de URLs

Um encurtador de URLs simples construído com Ruby on Rails e Tailwind CSS. Transforme URLs longas em links curtos e com rastreamento de cliques em tempo real.

![Home](./docs/Homescreen.png)

## ✨ Funcionalidades

### 🎯 Principais Recursos

- **🔗 Encurtamento de URLs**: Converta URLs longas em links curtos de 6 caracteres
- **📊 Rastreamento de Cliques**: Monitore quantas pessoas clicaram em cada link
- **👤 Sistema de Autenticação**: Crie uma conta e gerencie seus links
- **🎨 Interface Moderna**: Design elegante com gradientes e animações suaves
- **📋 Copiar com Um Clique**: Copie seus links encurtados facilmente

### 🎥 Demonstração

#### Tela de login
![Login](./docs/Login.png)

#### Página Inicial
![Links](./docs/Links.png)

#### Criando um Link Encurtado
![Criar Link](./docs/Create_link.gif)

#### Gerenciando Links
![Dashboard de Links](./docs/Link_list.png)

## 🚀 Começando

## Pré-requisitos

1. **Clone o repositório**
   ```bash
   git clone https://github.com/seu-usuario/encurtador.git
   cd encurtador
   ```

2. **Instale as dependências**
   ```bash
   bundle install
   ```

3. **Configure o banco de dados**
   ```bash
   rails db:create
   rails db:migrate
   ```

4. **Compile os assets do Tailwind CSS**
   ```bash
   rails tailwindcss:build
   ```

5. **Inicie o servidor**
   ```bash
   rails server
   ```

6. **Acesse a aplicação**
   
   Abra seu navegador e acesse: [http://localhost:3000](http://localhost:3000)

### Desenvolvimento

Para desenvolvimento com live reload do Tailwind CSS:

```bash
bin/dev
```

## Estrutura do Projeto

```
encurtador/
├── app/
│   ├── controllers/          # Controladores da aplicação
│   │   ├── links_controller.rb      # CRUD de links
│   │   ├── redirects_controller.rb  # Redirecionamento de URLs
│   │   └── home_controller.rb       # Página inicial
│   ├── models/               # Modelos de dados
│   │   ├── link.rb          # Modelo de Link
│   │   └── user.rb          # Modelo de Usuário (Devise)
│   ├── views/               # Views da aplicação
│   │   ├── home/            # Página inicial
│   │   ├── links/           # Páginas de links
│   │   ├── devise/          # Páginas de autenticação
│   │   └── layouts/         # Layout da aplicação
│   └── assets/              # Assets (CSS, JS)
├── config/                  # Configurações
│   ├── routes.rb           # Rotas da aplicação
│   └── database.yml        # Configuração do banco
├── db/                     # Banco de dados
│   ├── migrate/           # Migrações
│   └── schema.rb          # Schema atual
└── public/                # Arquivos públicos
```

## 📋 Rotas Principais

| Rota | Método | Descrição |
|------|--------|-----------|
| `/` | GET | Página inicial |
| `/links` | GET | Lista todos os links do usuário |
| `/links/new` | GET | Formulário de novo link |
| `/links` | POST | Cria um novo link |
| `/links/:id` | DELETE | Remove um link |
| `/:short_code` | GET | Redireciona para URL original |

## 🎨 Tecnologias Utilizadas

### Backend
- **Ruby on Rails 8.0.3** - Framework web
- **SQLite3** - Banco de dados
- **Devise** - Autenticação de usuários

### Frontend
- **Tailwind CSS 4.1** - Framework CSS
- **Turbo & Stimulus** - JavaScript frameworks (Hotwire)
- **Importmap** - Gerenciamento de JavaScript

### Deploy & DevOps
- **Docker** - Containerização
- **Kamal** - Deploy simplificado
- **Solid Cache/Queue/Cable** - Backend para cache, jobs e ActionCable

### Configuração do Devise

O Devise está configurado com:
- ✅ Autenticação por e-mail e senha
- ✅ Recuperação de senha
- ✅ Lembrar-me
- ✅ Confirmação de e-mail (desabilitado por padrão)
- ✅ Bloqueio de conta após tentativas falhas (desabilitado por padrão)

## Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.