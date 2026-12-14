# JM Construções

Aplicação estática com login por e-mail e senha, usando Supabase Auth para autenticação e uma tabela protegida por RLS para compartilhar os dados entre usuários autorizados.

## Configuração do Supabase

1. Crie um projeto no [Supabase](https://supabase.com/).
2. No **SQL Editor**, execute o arquivo `supabase-setup.sql`.
3. Em **Authentication → Providers**, mantenha o provedor Email habilitado e desative a criação pública de contas.
4. Em **Authentication → Users**, crie cada conta autorizada com e-mail e senha. Não há cadastro público no site; usuários autenticados compartilham os mesmos dados da JM.
5. Copie a URL do projeto e a chave pública (publishable/anon) nas configurações de API do Supabase e preencha `supabase-config.js`.

O arquivo de configuração é público porque o site é estático. A chave publishable/anon não é uma senha: o acesso à tabela é protegido por RLS e exige uma sessão autenticada. **Nunca** coloque a chave `service_role` nesse repositório ou no navegador.

## Publicar no GitHub Pages

No repositório, abra **Settings → Pages**, escolha **Deploy from a branch**, selecione `main` e a pasta `/ (root)`. O endereço será `https://pedroatila429-cloud.github.io/JM-CONSTRUCOES/`. Configure esse endereço em **Authentication → URL Configuration** no Supabase.

O código do site e o endereço/chave pública do Supabase ficam visíveis no repositório público; os dados da aplicação não. Somente usuários autenticados podem ler ou alterar os registros. Crie contas apenas para pessoas autorizadas.

## Dados e backups

Os dados são salvos no Supabase e compartilhados entre as contas. Para evitar sobrescrever dados existentes, o primeiro acesso cria uma base vazia; backups do aplicativo antigo não são enviados automaticamente. Exporte o backup antigo e importe-o depois do login pela seção **Configurações → Backup**.

Faça backups regularmente. Se duas pessoas editarem ao mesmo tempo, o aplicativo impede uma gravação desatualizada; saia e entre novamente para carregar a versão mais recente.
