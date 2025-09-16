# Health Check Tool - Ferramenta de Relatório de Saúde do Servidor

Uma ferramenta simples em Shell Script para gerar um relatório rápido sobre o estado atual de um servidor Linux, ideal para tarefas de monitoramento e administração de sistemas.

## Funcionalidades

-   **Relatório Geral:** Exibe hostname, data e uptime do servidor.
-   **Análise de Disco:** Verifica o uso de todas as partições montadas e emite um alerta se o uso exceder um limite configurável (padrão: 90%).
-   **Processos Críticos:** Lista os 5 processos que mais consomem CPU e Memória.
-   **Status de Serviço:** Verifica se um serviço essencial (configurável, padrão: `nginx`) está em execução.

## Como Usar

1.  **Clone o repositório:**
    ```bash
    git clone [https://github.com/seu-usuario/health-check-tool.git](https://github.com/seu-usuario/health-check-tool.git)
    cd health-check-tool
    ```

2.  **Dê permissão de execução ao script:**
    ```bash
    chmod +x check_health.sh
    ```

3.  **Execute o script:**
    ```bash
    ./check_health.sh
    ```

## Agendamento com Cron

Para gerar relatórios automaticamente, você pode agendar a execução com o `cron`.

1.  Abra o crontab:
    ```bash
    crontab -e
    ```

2.  Adicione a linha abaixo para executar o script a cada hora e salvar a saída em um arquivo de log:
    ```crontab
    0 * * * * /caminho/completo/para/check_health.sh > /var/log/health_check_$(date +\%Y\%m\%d_\%H\%M).log
    ```
