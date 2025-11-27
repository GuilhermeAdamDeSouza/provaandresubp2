# Flutter Realtime App (Firebase Auth + Realtime Database)

Este é um projeto mínimo que implementa os requisitos solicitados:
- Autenticação com Firebase (email/senha) — cadastro e login.
- Tela principal com logout e acesso às telas de adicionar/listar itens.
- Persistência em Firebase Realtime Database em `/usuarios/<uid>/itens/`.
- Listagem em tempo real com FirebaseAnimatedList.
- Remoção de item com confirmação (bônus).

## Como usar

1. Instale o Flutter (versão compatível) e configure plataformas (Android/iOS).
2. Habilite Firebase para seu app:
   - Crie um projeto no Firebase Console.
   - Habilite **Authentication** (Email/Password).
   - Habilite **Realtime Database** (modo de teste ou regras apropriadas).
   - Registre o app Android/iOS e baixe `google-services.json` e/ou `GoogleService-Info.plist`.
   - Use o FlutterFire CLI (`dart pub global activate flutterfire_cli`) e rode `flutterfire configure`
     para gerar `lib/firebase_options.dart`. Alternativamente, substitua manualmente `firebase_options.dart`
     com as opções corretas.

3. Coloque `google-services.json` em `android/app/` e `GoogleService-Info.plist` em `ios/Runner/`
   conforme documentação do Firebase.

4. No diretório do projeto:
   ```
   flutter pub get
   flutter run
   ```

## Arquitetura e organização

- `lib/auth/` - serviços de autenticação.
- `lib/services/` - interações com Realtime Database.
- `lib/pages/` - telas: login, cadastro, home, adicionar, listar.
- `lib/models/` - modelo Item.

## Observações importantes

- `lib/firebase_options.dart` neste repositório é apenas um *placeholder*.
  Gere o real `firebase_options.dart` usando o FlutterFire CLI ou copie o conteúdo gerado pelo console.
- Regras de segurança do Realtime Database devem garantir que apenas usuários autenticados leiam/escrevam em
  `/usuarios/<uid>/itens/`. Exemplo de regra mínima:
  ```
  {
    "rules": {
      "usuarios": {
        "$uid": {
          ".read": "auth != null && auth.uid == $uid",
          ".write": "auth != null && auth.uid == $uid"
        }
      }
    }
  }
  ```
- Testei a estrutura lógica, mas você precisa adicionar os arquivos de configuração do Firebase para rodar no dispositivo/emulador.

## Pontos cobrados pelo enunciado

1. Cadastro e Login — implementados nas páginas `RegisterPage` e `LoginPage`.
2. Tela principal com logout — `HomePage`.
3. Cadastro de itens em `/usuarios/<uid>/itens/` — `AddItemPage` + `DatabaseService`.
4. Listagem em tempo real — `ListarItensPage` com `FirebaseAnimatedList`.
5. Organização — código dividido por pastas.

Bom estudo! Se quiser, posso:
- Gerar um APK/IPA (você precisa fornecer environment e arquivos Firebase).
- Ajustar o visual com Material refinado ou validações adicionais.
