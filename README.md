# LocalVault

Aplicativo Flutter que demonstra **persistência de dados local segura e organizada**, usando a ferramenta adequada para cada tipo de dado: preferências, perfil do usuário e token de autenticação. Também aplica princípios da LGPD (Lei Geral de Proteção de Dados), com uma opção para o usuário apagar os próprios dados.

Projeto acadêmico: atividade da disciplina de **Desenvolvimento Mobile**, 5º semestre de Análise e Desenvolvimento de Sistemas.

## Interface

| Início | Configurações | Perfil |
|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/2310f8e7-db92-425a-a24c-19190098dcde" width="1440" height="810" alt="Início"> | <img src="https://github.com/user-attachments/assets/5d8a2eae-a277-415b-aa0b-497d9f7149b2" width="1440" height="810" alt="Configurações"> | <img src="https://github.com/user-attachments/assets/66e1d84c-50bf-4959-bb5a-f12c3ade5b6b" width="1440" height="810" alt="Perfil"> |

## Telas e funcionalidades

| Tela | O que faz |
| --- | --- |
| **Início** | Painel com atalhos para Perfil e Preferências |
| **Preferências** | Modo escuro, idioma (PT/EN) e notificações, salvos na hora; migração de dados com a versão atual exibida |
| **Perfil (Identidade & Segurança)** | Mostra nome, e-mail, data de registro e pontuação; edição em painel inferior; campo para salvar um token no armazenamento seguro e botão para apagá-lo; área LGPD com a opção "Solicitar esquecimento" |

- O **modo escuro** muda o tema do app imediatamente.
- A opção de **idioma** é salva nas preferências; os textos da interface não são traduzidos.
- A **migração de dados** simula a evolução de esquema: se a versão salva for menor que 2, o perfil é atualizado (a pontuação recebe +100) e a versão passa para 2.
- **Solicitar esquecimento** pede confirmação e remove o perfil do Hive e o token do Secure Storage.

## Escolhas de persistência

### 1. SharedPreferences (configurações)

Guarda modo escuro, idioma, notificações e a versão dos dados. É indicado para pares chave-valor simples: leve, com API direta e rápido de carregar na abertura do app.

### 2. Hive (perfil do usuário)

Guarda o perfil (`UserProfile`: nome, e-mail, data de registro e pontuação) na caixa `user_profile_box`. O Hive é um banco NoSQL escrito em Dart, rápido, sem dependências nativas pesadas e que salva objetos com `TypeAdapter` gerado por código (`@HiveType`/`@HiveField`).

### 3. flutter_secure_storage (token)

Dados sensíveis como tokens de autenticação não devem ficar no SharedPreferences ou no Hive, porque ficam legíveis no sistema de arquivos. O `flutter_secure_storage` grava o valor criptografado usando o **Keychain** no iOS e o **Keystore** no Android.

## Conceitos de Flutter praticados

- **Gerenciamento de estado com Provider:** um `ChangeNotifier` (`AppState`) disponível para todo o app via `MultiProvider`/`ChangeNotifierProvider`.
- **Camada de serviços:** `SettingsService`, `ProfileService`, `SecureStorageService` e `MigrationService`, cada um responsável por uma forma de persistência.
- **Inicialização assíncrona** antes do `runApp` (`WidgetsFlutterBinding.ensureInitialized`, `SharedPreferences.getInstance`, `Hive.initFlutter`).
- **Geração de código** com `hive_generator` e `build_runner`.
- **Versionamento e migração de dados** locais.
- **Tema claro e escuro** com Material 3 controlado pelo estado.
- **Navegação** com `Navigator.push`, `showModalBottomSheet` e `AlertDialog`.
- **Formatação de datas** com `intl` (`DateFormat`).

## Estrutura do projeto

```
lib/
├── main.dart                        # Inicializa os armazenamentos e o Provider
├── models/
│   ├── user_profile.dart            # Modelo do perfil (Hive)
│   └── user_profile.g.dart          # Adapter gerado
├── providers/
│   └── app_state.dart               # Estado global (ChangeNotifier)
├── services/
│   ├── settings_service.dart        # SharedPreferences
│   ├── profile_service.dart         # Hive
│   ├── secure_storage_service.dart  # flutter_secure_storage
│   └── migration_service.dart       # Migração da versão 1 para a 2
└── screens/
    ├── home_screen.dart
    ├── settings_screen.dart
    └── profile_screen.dart
```

## Como rodar

1. Instale o Flutter e confira o ambiente com `flutter doctor`.
2. Clone o repositório e entre na pasta:
   ```bash
   git clone https://github.com/JhonathannHenrique/LocalVault-Flutter.git
   cd LocalVault-Flutter
   ```
3. Instale as dependências:
   ```bash
   flutter pub get
   ```
4. Se alterar o modelo `UserProfile`, gere de novo o adapter do Hive (o arquivo gerado já está no repositório):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
5. Execute o app:
   ```bash
   flutter run
   ```

## Reflexão — LGPD

**Se este app fosse publicado na Play Store, quais dados ele estaria coletando e armazenando?**

Nome, e-mail, data de cadastro e pontuação do usuário, além de metadados de preferência (idioma, tema, notificações) e um token de acesso para autenticação.

**Como garantir que o usuário está ciente disso e pode excluir seus dados?**

1. **Política de privacidade:** um aviso claro no primeiro acesso, detalhando quais dados são coletados e para qual finalidade.
2. **Consentimento:** aceite dos termos antes do cadastro do perfil.
3. **Direito à exclusão:** o app já tem o botão "Solicitar esquecimento" na tela de Perfil, que remove o perfil do Hive e o token do Secure Storage. Como próximo passo, a mesma ação poderia limpar também as preferências salvas no SharedPreferences.

---

**Autor:** Jhonathan Henrique · [jhonathanhenrique.com.br](https://jhonathanhenrique.com.br) · [LinkedIn](https://www.linkedin.com/in/jhonathannhenrique/)
