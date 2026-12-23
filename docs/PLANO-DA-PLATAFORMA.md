# PixCred — plano técnico para sair da demonstração

## Estado atual
- Site institucional estático em GitHub Pages.
- Simulador local no navegador, sem envio de dados.
- Os botões de interesse e parceria apenas exibem avisos.
- Não existe cadastro, painel administrativo, autenticação, análise de crédito ou integração financeira.

## O que falta para operar com segurança

### 1. Definição do modelo de negócio
Escolher e documentar se a PixCred será:
- **Canal de encaminhamento/intermediação:** atuar somente com instituições parceiras devidamente autorizadas e contratos que definam responsabilidades e remuneração; ou
- **Concessora de crédito com recursos próprios:** avaliar previamente a estrutura societária, regulatória, tributária, contratos, cobrança, prevenção a fraude e capacidade financeira com assessoria especializada.

Não anunciar aprovação garantida, taxa fixa ou parceria que ainda não exista. Não cobrar valor antecipado para liberar empréstimo.

### 2. Backend e banco de dados
O GitHub Pages entrega arquivos estáticos. Ele não executa servidor, não protege rotas privadas e não é um local seguro para guardar cadastros.

A próxima versão precisa de:
- API/backend hospedado separadamente;
- banco de dados privado;
- autenticação individual para administradores;
- permissões por função e políticas de acesso no servidor/banco;
- validação dos dados no servidor, limitação de requisições e proteção contra abuso;
- logs de auditoria sem registrar senhas, tokens ou documentos;
- backups e procedimento de resposta a incidentes.

Nunca colocar chaves secretas, senhas de banco ou tokens no JavaScript público do site.

### 3. Cadastro inicial — minimização
Na primeira etapa, coletar somente o estritamente necessário para retorno de contato, por exemplo: nome, um canal de contato, finalidade geral e consentimento específico. Não pedir CPF, RG, selfie, senha bancária, extrato, cartão, dados de saúde ou documentos pelo formulário inicial.

Antes de ativar qualquer coleta, publicar aviso de privacidade claro, identificar o controlador, explicar finalidade, base legal, compartilhamentos, retenção, direitos do titular e canal de contato. Definir prazos de exclusão e restringir o acesso.

### 4. Painel administrativo
O painel deve existir em rota protegida pelo backend (não apenas escondida no HTML) e oferecer:
- login com MFA quando disponível;
- lista de solicitações com acesso mínimo necessário;
- estados: recebida, em contato, encaminhada, concluída e descartada;
- histórico de alterações e identificação do operador;
- exportação restrita e registro de auditoria;
- encerramento de sessão e recuperação segura de acesso.

Não usar uma senha fixa no código, armazenamento local do navegador como autenticação, nem uma página administrativa pública.

### 5. Testes antes de publicar
- Testar em ambiente separado com dados fictícios.
- Verificar autorização em cada endpoint e cada registro.
- Testar abuso, spam, validação, acessibilidade e dispositivos móveis.
- Conferir política de privacidade, termos, contratos e avisos com profissional jurídico.
- Só então habilitar o formulário real e divulgar o serviço.

## Próxima entrega técnica
Com as decisões de negócio e um backend escolhido, implementar API, banco, autenticação e painel. Até lá, manter os botões como informativos e não receber dados financeiros reais.
