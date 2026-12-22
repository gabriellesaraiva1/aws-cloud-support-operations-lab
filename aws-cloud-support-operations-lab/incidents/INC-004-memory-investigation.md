# INC-004 — Investigação de memória

- **Status:** Planejado
- **Tipo:** Prática no laboratório
- **Severidade:** A definir
- **Serviço/recurso:** EC2 / Amazon Linux 2023

## Objetivo

Avaliar memória disponível e identificar processos com maior consumo.

## Comandos

```bash
free -h
ps aux --sort=-%mem | head -n 10
```

## Interpretação

Observe `available`, swap e tendências. Não conclua falta de memória apenas porque `used` está alto; cache pode ser liberado pelo kernel. Registre evidências antes de qualquer mudança.
