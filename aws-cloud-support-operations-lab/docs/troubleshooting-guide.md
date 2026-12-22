# Guia de troubleshooting Linux / AWS

## 1. Coleta inicial (não destrutiva)

```bash
date -Is
whoami
hostname
cat /etc/os-release
uptime
top -b -n 1 | head -n 20
ps aux --sort=-%cpu | head -n 10
free -h
df -hT
df -ih
ip -brief address
ip route
```

## 2. CPU alta

```bash
top
ps aux --sort=-%cpu | head -n 10
uptime
```

Investigue processo, duração, padrão de carga e relação com o horário do incidente. Não finalize processos antes de identificar serviço, proprietário e impacto.

## 3. Memória

```bash
free -h
ps aux --sort=-%mem | head -n 10
```

Considere `available`, swap (se configurada) e tendência. Memória usada isoladamente não prova falta de memória; Linux utiliza RAM para cache.

## 4. Disco

```bash
df -hT
df -ih
du -xhd1 /var 2>/dev/null | sort -h
```

`df -h` mede espaço; `df -i` mede inodes. Não apague logs ou arquivos desconhecidos. Identifique o proprietário e a política de retenção antes de limpar.

## 5. Serviços e logs

```bash
systemctl --failed
systemctl status NOME_DO_SERVICO
journalctl -u NOME_DO_SERVICO --since "30 minutes ago" --no-pager
```

Confirme o nome correto do serviço. Antes de reiniciar, capture logs e avalie impacto.

## 6. Rede e portas

```bash
ip -brief address
ip route
getent hosts example.com
curl -I --max-time 5 https://example.com
ss -tulpn
```

No AWS, confira também Security Groups, Network ACLs, rotas, DNS e estado da instância. Testes externos devem respeitar autorização e escopo.

## 7. Acesso SSH

Verifique: IP público atual, estado da instância, regra TCP 22 no Security Group, rota da subnet, IP de origem autorizado e chave correta. Não compartilhe a chave privada.

## 8. IAM AccessDenied

Registre ação, recurso, horário e mensagem de erro. Verifique identidade/role utilizada e políticas aplicáveis (identity-based, resource-based, permissions boundary, SCP e session policy, quando aplicável). Aplique privilégio mínimo; não resolva adicionando `AdministratorAccess` sem justificativa.

## Modelo de diagnóstico

- Sintoma observado:
- Evidências:
- Hipóteses:
- Testes:
- Causa raiz confirmada ou ainda desconhecida:
- Correção:
- Validação:
- Prevenção:
- Impacto / comunicação:
