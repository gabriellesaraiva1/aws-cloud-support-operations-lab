# Arquitetura do laboratório

## Visão lógica

```mermaid
flowchart LR
    A[Windows / PowerShell] -->|SSH TCP 22| B[EC2]
    B --> C[Amazon Linux 2023]
    C --> D[Processos e serviços]
    C --> E[CPU e memória]
    C --> F[Disco e filesystem]
    C --> G[Rede e DNS]
    C -. opcional .-> H[CloudWatch]
    I[Operador] --> J[Registro de incidentes]
    D --> J
    E --> J
    F --> J
    G --> J
```

## Componentes

- **Cliente SSH:** terminal local usado para administração remota.
- **EC2:** máquina virtual que hospeda o sistema Linux.
- **Security Group:** firewall virtual associado à instância.
- **Amazon Linux 2023:** sistema operacional do laboratório.
- **Scripts Bash:** coleta local de informações para triagem.
- **Documentação:** registros de evidências, hipóteses, ações e validação.

## Fluxo de suporte

1. Confirmar identidade do recurso e escopo do incidente.
2. Verificar estado da instância e status checks no console EC2.
3. Coletar evidências no sistema operacional.
4. Correlacionar horário, métricas e logs.
5. Fazer uma alteração por vez, com plano de reversão.
6. Validar e registrar o resultado.

## Observação

Este diagrama representa a arquitetura lógica planejada. Atualize-o caso sua infraestrutura real seja diferente. Não inclua IP público, account ID, hostname sensível ou identificadores privados na versão pública.
