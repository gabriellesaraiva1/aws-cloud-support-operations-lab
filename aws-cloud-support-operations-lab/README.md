# AWS Cloud Support Operations Lab

Laboratório prático de **AWS Cloud Support** com foco em troubleshooting de Linux, EC2, redes, monitoramento, segurança e documentação de incidentes.

> **Transparência:** este repositório é um laboratório educacional. Os incidentes marcados como `SIMULADO` são cenários de treinamento; só marque um incidente como resolvido em ambiente real depois de executar e registrar a validação correspondente.

## Objetivo

Demonstrar um fluxo de suporte técnico reproduzível:

1. Receber e classificar um chamado.
2. Coletar evidências sem alterar o ambiente desnecessariamente.
3. Formular hipóteses e testar causas.
4. Aplicar uma correção segura e proporcional.
5. Validar o serviço após a mudança.
6. Registrar causa raiz, impacto e prevenção.

## Arquitetura do laboratório

```text
Seu computador (Windows / PowerShell)
          |
          | SSH (TCP 22)
          v
AWS EC2 - Amazon Linux 2023
          |
          +-- Linux: processos, memória, disco e serviços
          +-- Rede: IP, DNS, portas e Security Groups
          +-- Logs: journalctl e logs de aplicações
          |
          +-- (opcional, conforme custo e elegibilidade)
              CloudWatch / CloudTrail / S3 / IAM
```

A arquitetura inicial utiliza a instância EC2 já existente do estudante. Não crie recursos adicionais antes de verificar custos, região, elegibilidade do Free Tier e créditos disponíveis.

## Pré-requisitos

- Conta AWS e uma instância EC2 Linux em execução.
- Acesso SSH com uma chave privada `.pem`.
- PowerShell no Windows ou terminal Linux/macOS.
- Git instalado (opcional, recomendado para publicar o portfólio).
- Permissões AWS adequadas para consultar os recursos usados.

## Começo rápido

### 1. Conectar à EC2 (Windows PowerShell)

Substitua o IP pelo endereço público atual da sua instância:

```powershell
ssh -i "$HOME\Downloads\chave-cloud-support.pem" ec2-user@SEU_IP_PUBLICO
```

Não envie sua chave `.pem`, senha, tokens ou dados privados ao GitHub.

### 2. Executar o diagnóstico inicial

Já conectado à EC2:

```bash
chmod +x scripts/server_health.sh scripts/disk_monitor.sh
./scripts/server_health.sh
```

O script coleta informações de sistema, uptime, CPU/processos, memória, disco, rede básica e serviços. Ele não altera configurações.

### 3. Verificar uso de disco

```bash
./scripts/disk_monitor.sh
```

Por padrão, o script retorna código de saída `1` se algum filesystem atingir 80% de uso. É possível alterar o limite:

```bash
./scripts/disk_monitor.sh 90
```

### 4. Registrar um incidente

Copie `incidents/INCIDENT_TEMPLATE.md`, renomeie para o próximo número e preencha. Não invente evidências: inclua apenas saídas realmente coletadas.

## Estrutura

```text
docs/                 arquitetura, guia de troubleshooting e lições aprendidas
incidents/            modelos e registros de incidentes
scripts/              scripts Bash somente de leitura/monitoramento
screenshots/          evidências sanitizadas (sem segredos)
```

## Catálogo inicial de incidentes

| ID | Cenário | Tipo |
|---|---|---|
| INC-001 | Inspeção inicial de servidor Linux | Prática |
| INC-002 | Usuário, grupos e permissões | Prática |
| INC-003 | Investigação de consumo de CPU | Prática |
| INC-004 | Investigação de memória | Prática |
| INC-005 | Uso elevado de disco | Simulado até reproduzido |
| INC-006 | Serviço Linux indisponível | Simulado até reproduzido |
| INC-007 | Falha de conectividade / porta | Simulado até reproduzido |
| INC-008 | Acesso AWS negado (IAM) | Simulado até reproduzido |

## Segurança e controle de custos

- Restrinja SSH (TCP 22) ao seu IP público sempre que possível; evite `0.0.0.0/0`.
- Não exponha portas administrativas à internet.
- Nunca publique arquivos `.pem`, credenciais, IDs de conta privados, tokens ou logs com dados pessoais.
- Não execute comandos destrutivos em produção ou em recursos que não sejam seus.
- Antes de habilitar CloudWatch Agent, criar NAT Gateway, Elastic IP, volumes adicionais ou outros serviços, confira a tabela de preços e o painel de Billing.
- Encerre ou remova recursos de laboratório quando não forem mais necessários, preservando apenas o que você realmente precisa.

## Como apresentar no currículo

**Projeto pessoal — AWS Cloud Support Operations Lab**  
Laboratório de suporte em nuvem com AWS EC2 e Amazon Linux 2023, incluindo diagnóstico de CPU, memória, disco, processos, serviços e conectividade; automação de verificações com Bash; documentação de incidentes com evidências, causa raiz, correção e validação.

Adicione somente competências que você realmente executou e consegue explicar em entrevista.

## Próximas melhorias

- Adicionar evidências reais e sanitizadas dos incidentes concluídos.
- Criar diagrama visual da arquitetura.
- Integrar métricas e alarmes do CloudWatch, após avaliar custos.
- Automatizar testes e relatórios adicionais.
- Escrever versões em inglês dos principais relatórios.

## Licença

MIT — veja `LICENSE`.
