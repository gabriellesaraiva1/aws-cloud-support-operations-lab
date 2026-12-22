# INC-006 — Serviço Linux indisponível

- **Status:** Simulado / não reproduzir em produção
- **Tipo:** Simulado até reproduzido no laboratório
- **Severidade:** A definir
- **Serviço/recurso:** Serviço Linux a identificar

## Cenário

Um serviço hipotético não responde.

## Investigação

```bash
systemctl --failed
systemctl status NOME_DO_SERVICO
journalctl -u NOME_DO_SERVICO --since "30 minutes ago" --no-pager
```

Substitua `NOME_DO_SERVICO` pelo serviço correto. Não reinicie serviços críticos sem autorização e sem capturar evidências.
