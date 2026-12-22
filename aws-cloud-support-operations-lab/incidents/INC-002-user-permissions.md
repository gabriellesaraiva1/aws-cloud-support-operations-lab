# INC-002 — Verificação de usuário, grupos e permissões

- **Status:** Em andamento até anexar evidências
- **Tipo:** Prática no laboratório
- **Severidade:** Baixa
- **Serviço/recurso:** Amazon Linux 2023

## Objetivo

Identificar o usuário efetivo, UID, GID, grupos e permissões de arquivos relevantes.

## Comandos de leitura

```bash
whoami
id
groups
pwd
ls -ld .
ls -l
```

## Cuidados

Não altere permissões de diretórios do sistema. Se uma correção for necessária, documente o motivo, o escopo mínimo e a reversão.
