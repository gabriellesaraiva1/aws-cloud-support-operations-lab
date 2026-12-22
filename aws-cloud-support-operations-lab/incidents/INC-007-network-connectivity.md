# INC-007 — Falha de conectividade

- **Status:** Simulado / não reproduzir em produção
- **Tipo:** Simulado até reproduzido no laboratório
- **Severidade:** A definir
- **Serviço/recurso:** EC2 / rede

## Cenário

Um cliente informa que não consegue acessar um serviço.

## Investigação

```bash
ip -brief address
ip route
getent hosts example.com
ss -tulpn
```

No console AWS, verifique Security Group, Network ACL, route table, subnet, IP público e status checks. Diferencie falha de DNS, rota, firewall e aplicação.
