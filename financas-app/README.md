# Minhas finanças: versão independente

App web instalável (PWA), com login próprio e dados separados por usuário. Funciona no iPhone, no Android e no computador.

Arquivos: `index.html` (o app), `config.js` (você edita), `supabase.js` (biblioteca), `supabase.sql` (cria a tabela), `manifest.webmanifest`, `sw.js` e os ícones.

## 1. Criar o banco no Supabase (~5 min)

1. Entre em supabase.com e crie um projeto novo. Escolha um nome, defina uma senha do banco (guarde) e a região mais próxima (por exemplo, São Paulo).
2. Quando o projeto terminar de carregar, abra o **SQL Editor**, cole o conteúdo de `supabase.sql` e clique em **Run**. Isso cria a tabela e as regras que fazem cada pessoa enxergar só os próprios dados.
3. Abra **Project Settings > API** (o nome do menu pode variar um pouco). Copie a **Project URL** e a chave **anon / publishable**.
4. Edite o `config.js` e cole os dois valores entre as aspas. A chave anon é pública por design. Nunca use a chave `service_role` aqui.

## 2. Publicar no GitHub Pages (~5 min)

1. No GitHub, crie um repositório (o plano gratuito exige que seja público; os dados financeiros não ficam no repositório).
2. Envie todos os arquivos desta pasta (Add file > Upload files), já com o `config.js` editado.
3. Em **Settings > Pages**, escolha "Deploy from a branch", branch `main`, pasta `/ (root)` e salve. Em cerca de 1 minuto o site fica em `https://SEU-USUARIO.github.io/NOME-DO-REPOSITORIO/`.
4. No Supabase, em **Authentication > URL Configuration**, coloque essa URL em **Site URL**. Assim os links de confirmação de e-mail levam ao app.

## 3. Primeiro uso

1. Abra a URL, toque em **Criar conta** e confirme o e-mail, se o Supabase pedir. Depois, entre.
2. Para trazer seus dados do app do Claude: lá, em Config, copie o **Backup completo**. No app novo, em Config, cole na caixa **Restaurar** e toque em Restaurar.
3. Instalar no celular:
   - **iPhone (Safari):** Compartilhar > Adicionar à Tela de Início.
   - **Android (Chrome):** menu ⋮ > Instalar app (ou Adicionar à tela inicial).

## 4. Seu amigo

Ele abre a mesma URL, cria a própria conta e configura as datas e as contas em **Config**. Os dados dele ficam separados dos seus. Depois que ele entrar, você pode desligar novos cadastros no Supabase (em Authentication, nas configurações de provedores, procure algo como "Allow new users to sign up").

Atenção: como o banco fica na sua conta do Supabase, você tem acesso técnico aos dados dele pelo painel. Combinem isso antes.

## 5. Atualizar o app

Edite ou substitua o `index.html` no GitHub e aguarde cerca de 1 minuto. Se o celular continuar mostrando a versão antiga, mude o número em `const C='fin-v1'` no `sw.js` (por exemplo, `fin-v2`).

## Limites conhecidos

- Precisa de internet para salvar. Sem conexão o app abre, mas não grava.
- Ainda não há "esqueci a senha" no app. Por enquanto, a senha pode ser redefinida pelo painel do Supabase.
- Projetos gratuitos do Supabase podem ser pausados após semanas sem uso; basta reativar no painel.
