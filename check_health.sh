#!/bin/bash

# ==============================================================================
# Health Check Tool - Gera um relatório de saúde do servidor
# ==============================================================================

# --- Variáveis de Configuração ---
LIMITE_DISCO=90
SERVICO_MONITORADO="nginx"

# --- Funções ---

# Função para imprimir um cabeçalho formatado
print_header() {
    echo "=========================================================="
    echo "$1"
    echo "=========================================================="
}

# 1. Informações Gerais do Sistema
info_gerais() {
    print_header "Relatório de Saúde do Servidor - $(date +'%Y-%m-%d %H:%M:%S')"
    echo "Hostname: $(hostname)"
    echo "Uptime: $(uptime -p)"
    echo ""
}

# 2. Monitor de Uso de Disco
monitor_disco() {
    print_header "Monitoramento de Uso de Disco (Limite: ${LIMITE_DISCO}%)"
    df -h | grep '^/' | while read -r partition size used avail use_percent mount_point; do
        use_percent_num=${use_percent%\%}
        if [ "$use_percent_num" -ge "$LIMITE_DISCO" ]; then
            echo "ALERTA: Partição '$mount_point' está com ${use_percent} de uso!"
        else
            echo "OK: Partição '$mount_point' está com ${use_percent} de uso."
        fi
    done
    echo ""
}

# 3. Monitor de Processos (CPU e Memória)
monitor_recursos() {
    print_header "Top 5 Processos por Consumo de CPU"
    ps aux --sort=-%cpu | head -n 6
    echo ""
    print_header "Top 5 Processos por Consumo de Memória"
    ps aux --sort=-%mem | head -n 6
    echo ""
}

# 4. Status de Serviços Essenciais
status_servico() {
    print_header "Status do Serviço: $SERVICO_MONITORADO"
    if pgrep -x "$SERVICO_MONITORADO" &>/dev/null; then
        echo "OK: O serviço '$SERVICO_MONITORADO' está em execução."
    else
        echo "ALERTA: O serviço '$SERVICO_MONITORADO' NÃO está em execução."
    fi
    echo ""
}


# --- Execução Principal ---
info_gerais
monitor_disco
monitor_recursos
status_servico
