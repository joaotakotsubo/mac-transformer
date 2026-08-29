# Sequência pós-SSH

## Pré-requisitos

- Debian instalado e inicializando normalmente;
- conectividade confirmada, por Ethernet ou Wi-Fi;
- uma sessão SSH funcional e uma rota local de recuperação;
- cópia independente dos dados anteriores, se havia algo a preservar.

## Gate 0 — auditoria

Execute `scripts/audit-host.sh`. O script deve ser usado no próprio host. Ele relata arquitetura, memória, espaço, interfaces e estado de serviços sem imprimir hostname, endereços de rede, SSID, serial ou usuário.

## Gate 1 — base do sistema

Atualize o sistema por uma rota confiável. Instale apenas ferramentas necessárias para administração e diagnóstico. Se o Wi-Fi depender de firmware, use Ethernet temporária e valide a reconexão após reinício antes de removê-la.

## Gate 2 — SSH

Endureça o SSH progressivamente. Mantenha a sessão atual aberta, teste uma segunda sessão e somente então altere políticas que possam bloquear acesso. Senhas e chaves são digitadas pelo operador localmente e não entram em documentação ou chat.

## Gate 3 — containers e forge

Instale o mecanismo de containers de fonte confiável, documente versões e limites de recursos, crie caminhos de dados com permissões restritivas e só então implante a forge. Faça backup da configuração e do banco antes de considerar a fase concluída.

## Gate 4 — runner e CI mínimo

Registre um runner dedicado a repositórios confiáveis. Comece com um workflow que testa e encerra. Não use runner de host compartilhado, modo privilegiado ou socket Docker do host em jobs comuns.
