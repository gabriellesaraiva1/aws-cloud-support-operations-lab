# INC-008 — Erro IAM AccessDenied

- **Status:** Simulado / não alterar políticas sem revisão
- **Tipo:** Simulado até reproduzido
- **Severidade:** A definir
- **Serviço/recurso:** AWS IAM / serviço afetado

## Cenário

Uma identidade recebe `AccessDenied` ao tentar executar uma ação AWS.

## Investigação

Registre a identidade/role, ação, recurso, horário, região e mensagem completa (sanitizada). Verifique políticas associadas, resource policy, permissions boundary, SCP e session policy, conforme aplicável.

## Correção

Aplique somente a permissão mínima necessária, com aprovação. Não conceda `AdministratorAccess` como atalho. Valide a ação e documente a política alterada e a reversão.
