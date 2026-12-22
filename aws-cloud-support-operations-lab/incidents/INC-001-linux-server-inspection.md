# INC-001 — Inspeção inicial do servidor Linux

- **Status:** Concluído quando evidências locais forem anexadas
- **Tipo:** Prática no laboratório
- **Severidade:** Baixa
- **Serviço/recurso:** EC2 / Amazon Linux 2023

## Objetivo

Identificar usuário conectado, sistema operacional, diretório atual, arquivos, uptime e estado básico do servidor.

## Comandos

```bash
whoami
cat /etc/os-release
pwd
ls -la
uptime
```

## Evidências e conclusão

Anexe saídas reais e sanitizadas. Não copie valores de exemplo como se fossem evidências. Registre o que cada comando demonstrou e se houve alguma anomalia.
