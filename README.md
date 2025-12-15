# 🏦 Banco Douro - Sistema de Gestão de Contas

Sistema de gestão bancária desenvolvido em Flutter para gerenciamento de contas e transações.

## 📋 Sobre o Projeto

O Banco Douro é uma aplicação mobile desenvolvida em Flutter que permite gerenciar contas bancárias, visualizar saldos, realizar transações e consultar histórico de movimentações. O sistema oferece uma interface intuitiva e moderna para facilitar o controle financeiro.

Este projeto foi desenvolvido durante o curso da [Alura](https://www.alura.com.br/) **"Do Dart ao Flutter: criando seu primeiro aplicativo"**.

## ✨ Funcionalidades

- 🔐 **Sistema de Login**: Autenticação de usuários
- 👤 **Gerenciamento de Contas**: Criar, visualizar e gerenciar contas bancárias
- 💰 **Consulta de Saldo**: Visualização de saldo em tempo real
- 📊 **Tipos de Conta**: Suporte para diferentes categorias (AMBROSIA, CANJICA, PUDIM, BRIGADEIRO)
- 🔄 **Atualização em Tempo Real**: Pull-to-refresh para atualizar dados
- ➕ **Adicionar Contas**: Modal intuitivo para criação de novas contas
- 🎨 **Interface Moderna**: Design responsivo e amigável

## 🛠️ Tecnologias Utilizadas

- **Flutter** - Framework de desenvolvimento mobile
- **Dart** - Linguagem de programação
- **HTTP** - Comunicação com APIs REST
- **UUID** - Geração de identificadores únicos
- **Material Design** - Interface de usuário

## 📁 Estrutura do Projeto

```
lib/
├── main.dart                    # Ponto de entrada da aplicação
├── models/                      # Modelos de dados
│   ├── account.dart            # Modelo de conta
│   └── transaction.dart        # Modelo de transação
├── services/                    # Camada de serviços
│   ├── account_service.dart    # Serviço de gerenciamento de contas
│   ├── transaction_service.dart # Serviço de transações
│   └── api_key.dart            # Chaves de API (não versionado)
├── ui/                         # Interface do usuário
│   ├── home_screen.dart        # Tela principal
│   ├── login_screen.dart       # Tela de login
│   ├── styles/                 # Estilos e cores
│   │   └── colors.dart
│   └── widgets/                # Componentes reutilizáveis
│       ├── account_widget.dart
│       └── add_account_modal.dart
├── helpers/                    # Funções auxiliares
└── exceptions/                 # Tratamento de erros
```

## 🚀 Como Executar o Projeto

### Pré-requisitos

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (versão 3.9.2 ou superior)
- [Dart SDK](https://dart.dev/get-dart) (incluído no Flutter)
- Editor de código (VS Code, Android Studio, etc.)
- Emulador Android/iOS ou dispositivo físico

### Instalação

1. **Clone o repositório**
   ```bash
   git clone https://github.com/OYanEnrique/banco-douro.git
   cd banco-douro
   ```

2. **Instale as dependências**
   ```bash
   flutter pub get
   ```

3. **Configure as chaves de API**
   
   Crie o arquivo `lib/services/api_key.dart` com o seguinte conteúdo:
   ```dart
   const String githubApiKey = "SUA_CHAVE_API_AQUI";
   ```
   
   > ⚠️ **IMPORTANTE**: Este arquivo não é versionado. Nunca commite chaves de API!

4. **Execute o projeto**
   ```bash
   flutter run
   ```

## 🔒 Segurança

### Arquivos Ignorados pelo Git

O projeto está configurado para **NÃO versionar** os seguintes arquivos sensíveis:

- ✅ `lib/services/api_key.dart` - Chaves de API
- ✅ `.env` - Variáveis de ambiente
- ✅ Arquivos de build e cache

### Boas Práticas de Segurança

1. **Nunca commite chaves de API** diretamente no código
2. Use o arquivo `api_key.dart` para armazenar credenciais localmente
3. Compartilhe chaves através de canais seguros (não pelo Git)
4. Em produção, considere usar variáveis de ambiente ou serviços de gerenciamento de secrets

## 📦 Dependências Principais

```yaml
dependencies:
  flutter: sdk
  http: ^1.6.0          # Requisições HTTP
  uuid: ^4.5.2          # Geração de IDs únicos
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test: sdk
  flutter_lints: ^5.0.0  # Análise de código
```

## 🎨 Assets

O projeto inclui os seguintes recursos visuais:

- `assets/images/banner.png` - Banner da aplicação
- `assets/images/icon_add_account.png` - Ícone de adicionar conta
- `assets/images/logo.png` - Logo do Banco Douro
- `assets/images/stars.png` - Elementos decorativos

## 🧪 Testes

Execute os testes do projeto com:

```bash
flutter test
```

## 📱 Plataformas Suportadas

- ✅ Android
- ✅ iOS
- ⚠️ Web (compatibilidade parcial)

## 🤝 Como Contribuir

1. Faça um fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/NovaFuncionalidade`)
3. Commit suas mudanças (`git commit -m 'Adiciona nova funcionalidade'`)
4. Push para a branch (`git push origin feature/NovaFuncionalidade`)
5. Abra um Pull Request

## 📄 Licença

Este projeto é privado e não deve ser publicado sem autorização.

## 👥 Autores

Projeto desenvolvido durante o curso **"Do Dart ao Flutter: criando seu primeiro aplicativo"** da [Alura](https://www.alura.com.br/).

## 📞 Suporte

Para dúvidas ou problemas, abra uma issue no repositório.

---

**Desenvolvido com ❤️ usando Flutter**
