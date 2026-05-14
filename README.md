# LocalVault

**Aluno:** Jhonathan Henrique Geronimo
**Curso:** ADS - 5º Semestre
**Disciplina:** Desenvolvimento Mobile

## Descrição do Projeto
O **LocalVault** é um aplicativo Flutter focado em demonstração de persistência de dados local segura e organizada. O app permite gerenciar configurações de usuário, perfis pessoais e tokens de autenticação, aplicando práticas recomendadas de privacidade e os princípios da LGPD (Lei Geral de Proteção de Dados).

## Escolhas de Persistência

### 1. SharedPreferences (Configurações)
**Por que?** SharedPreferences foi escolhido para armazenar dados simples como modo escuro, idioma e notificações porque é ideal para pares chave-valor simples. Ele é leve, possui uma API fácil de usar e é perfeito para preferências que precisam ser carregadas rapidamente na inicialização do aplicativo.

### 2. Hive (Perfil do Usuário)
**Por que?** O Hive foi escolhido para o perfil do usuário pois é um banco de dados NoSQL extremamente rápido escrito inteiramente em Dart. Ele suporta objetos complexos através de `TypeAdapters` (como nossa classe `UserProfile`), não possui dependências nativas pesadas e oferece excelente performance para leitura e escrita de dados estruturados.

### 3. flutter_secure_storage (Token)
**Por que?** Para dados sensíveis como tokens de autenticação, o SharedPreferences ou Hive não são adequados pois os dados ficam expostos no sistema de arquivos. O `flutter_secure_storage` utiliza o **Keychain** (iOS) e o **KeyStore** (Android) para garantir que o dado seja criptografado em nível de hardware, prevenindo acessos não autorizados.

## Instruções para Rodar o Projeto
1. Certifique-se de ter o Flutter instalado (`flutter doctor`).
2. Clone o repositório ou acesse a pasta do projeto.
3. Execute `flutter pub get` para instalar as dependências.
4. Gere os adaptadores do Hive:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```
5. Execute o projeto:
   ```bash
   flutter run
   ```

## Reflexão — LGPD
**Se este app fosse publicado na Play Store, quais dados ele estaria coletando e armazenando?**
Ele estaria armazenando o Nome, E-mail, Data de Cadastro e Pontuação do usuário. Além disso, armazenaria metatados de preferências (idioma, tema) e um token de acesso para autenticação.

**Como você garantiria que o usuário está ciente disso e pode excluir seus dados?**
Para garantir a transparência:
1. **Política de Privacidade:** Exibiria um aviso claro no primeiro acesso detalhando quais dados são coletados e para qual finalidade.
2. **Consentimento:** Solicitaria o aceite dos termos antes do cadastro do perfil.
3. **Direito ao Esquecimento:** O app já possui um botão "REMOVER TODOS MEUS DADOS" na tela de Perfil, que limpa instantaneamente todas as caixas do Hive, SharedPreferences e Secure Storage, garantindo que nenhum resquício dos dados pessoais do usuário permaneça no dispositivo local, respeitando integralmente o direito de exclusão previsto na LGPD.

## Interface do Sistema

| Início | Configurações | Perfil |
|:---:|:---:|:---:|
| ![Início](<img width="1440" height="810" alt="image" src="https://github.com/user-attachments/assets/2310f8e7-db92-425a-a24c-19190098dcde" />
) | ![Configurações](<img width="1440" height="810" alt="image" src="https://github.com/user-attachments/assets/5d8a2eae-a277-415b-aa0b-497d9f7149b2" />
) | ![Perfil](<img width="1440" height="810" alt="image" src="https://github.com/user-attachments/assets/66e1d84c-50bf-4959-bb5a-f12c3ade5b6b" />
) |
