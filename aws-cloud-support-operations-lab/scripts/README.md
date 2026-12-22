# Scripts

## server_health.sh

Coleta informações de diagnóstico sem alterar o sistema:

```bash
chmod +x server_health.sh
./server_health.sh
```

## disk_monitor.sh

Verifica o percentual de uso dos filesystems:

```bash
chmod +x disk_monitor.sh
./disk_monitor.sh       # limite padrão: 80%
./disk_monitor.sh 90    # limite: 90%
```

Código de saída do monitor:
- `0`: nenhum filesystem atingiu o limite.
- `1`: um ou mais filesystems atingiram o limite.
- `2`: argumento inválido.

Revise a saída antes de anexá-la a um chamado; ela pode conter nomes internos de host ou mounts.
