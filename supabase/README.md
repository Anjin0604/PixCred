# Configuração do backend PixCred (Supabase)

Esta pasta contém a base para um pré-cadastro mínimo e um painel protegido. Os arquivos ainda não recebem dados até você configurar seu próprio projeto Supabase.

## 1. Criar projeto
1. Crie um projeto no Supabase e guarde a senha do banco em local seguro.
2. No SQL Editor, execute o conteúdo de schema.sql.
3. Em Authentication, crie seu usuário administrador com e-mail e senha fortes. Desative o cadastro público de usuários se não for necessário.
4. Copie o UUID desse usuário e execute o INSERT comentado no final de schema.sql para adicioná-lo à tabela admins.

## 2. Configurar o site
1. Copie supabase-config.example.js para supabase-config.js.
2. Preencha a URL do projeto e a chave pública (anon/publishable) do Supabase.
3. A chave pública pode aparecer no navegador porque o acesso é limitado pelas políticas RLS do banco. NUNCA coloque a chave service_role, senha do banco ou outro segredo no repositório.
4. Faça commit do supabase-config.js somente depois de confirmar que ele contém exclusivamente a URL e a chave pública. Se preferir não publicar configuração, mantenha a coleta desativada até definir hospedagem/configuração segura.

## 3. Páginas
- cadastro.html: pré-cadastro com nome, contato, tipo de interesse e faixa opcional de valor. Não pede documentos ou dados bancários.
- admin.html: login Supabase e painel de solicitações. Só usuários incluídos manualmente na tabela admins podem consultar registros.

## 4. Limites importantes
- GitHub Pages não é backend; Supabase fornece autenticação e banco, com RLS.
- O formulário é apenas pré-cadastro e não representa análise, oferta ou aprovação de crédito.
- Antes de divulgar e coletar dados reais, publique aviso de privacidade adequado, defina retenção e canal para direitos dos titulares, avalie segurança/antispam e valide contratos e o modelo regulatório com profissional qualificado.
- Não empreste nem encaminhe propostas até ter estrutura e parceiros legitimamente habilitados. Não cobre taxa antecipada para liberar crédito.
- Faça testes com dados fictícios antes de ativar a coleta real.
