# INC-005 — Uso elevado de disco

- **Status:** Simulado / não reproduzir em produção
- **Tipo:** Simulado até reproduzido no laboratório
- **Severidade:** A definir
- **Serviço/recurso:** Filesystem da EC2

## Cenário

Um alerta hipotético informa que o filesystem está próximo do limite.

## Investigação segura

```bash
df -hT
df -ih
du -xhd1 /var 2>/dev/null | sort -h
```

## Correção

Não apague arquivos desconhecidos. Identifique diretório, proprietário e política de retenção. Se for necessário criar um teste de disco, use apenas arquivo temporário pequeno em diretório próprio e remova-o após registrar o teste.
