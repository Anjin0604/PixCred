# PixCred

Site institucional e simulador demonstrativo de parcelas.

## Publicação no GitHub Pages
1. Abra **Settings → Pages**.
2. Em **Build and deployment**, escolha **Deploy from a branch**.
3. Selecione a branch main e a pasta /(root).
4. Salve e aguarde a publicação.

## Estado atual
Esta versão é somente uma apresentação front-end. O simulador calcula estimativas no navegador. Os botões de interesse e parceria exibem avisos; não enviam nem armazenam solicitações. Não há backend, cadastro, painel administrativo, consulta de score ou concessão de crédito.

## Próximas etapas
Leia docs/PLANO-DA-PLATAFORMA.md antes de ativar coleta de dados ou qualquer operação financeira. O documento descreve a arquitetura e os controles necessários para backend, cadastro e painel administrativo.

## Segurança
- Não coloque chaves, senhas, tokens, documentos ou dados pessoais neste repositório público.
- Não use o GitHub Pages para guardar dados de clientes ou proteger uma área administrativa.
- Não prometa aprovação e nunca cobre taxa antecipada para liberar empréstimo.
- Antes de intermediar crédito ou emprestar recursos próprios, valide a estrutura jurídica e regulatória aplicável, formalize contratos e políticas e trabalhe somente com parceiros devidamente autorizados.


## Pré-cadastro e administração (estrutura em preparação)
- `cadastro.html`: formulário de interesse, sem documentos ou dados bancários.
- `admin.html`: painel com autenticação Supabase e autorização por tabela de administradores.
- `supabase/schema.sql`: tabelas e políticas de segurança (RLS).
- `supabase/README.md`: instruções de configuração do backend.
- `supabase-config.example.js`: modelo de configuração com chave pública.
- `privacidade.html`: minuta de aviso de privacidade; precisa ser completada e revisada antes de coletar dados reais.

**Atenção:** o formulário permanece inativo até configurar um projeto Supabase e executar o SQL. Não ative coleta real antes de completar o aviso de privacidade e testar as políticas com contas não administrativas.
