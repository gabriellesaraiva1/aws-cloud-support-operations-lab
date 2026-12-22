# INC-003 — Investigação de consumo de CPU

- **Status:** Em andamento
- **Tipo:** Prática no laboratório
- **Severidade:** A definir após evidências
- **Serviço/recurso:** EC2 / Amazon Linux 2023

## Relato

Solicitação de suporte: verificar quais processos mais consomem CPU e avaliar se há evidência de sobrecarga.

## Comandos

```bash
top
ps aux --sort=-%cpu | head -n 6
uptime
```

## Interpretação

Compare `%CPU`, load average, número de vCPUs e comportamento ao longo do tempo. Uma única amostra não comprova incidente persistente. Identifique o processo antes de sugerir qualquer ação.

## Resultado

Cole a saída real, registre o diagnóstico e indique se a hipótese de CPU alta foi confirmada ou descartada.
