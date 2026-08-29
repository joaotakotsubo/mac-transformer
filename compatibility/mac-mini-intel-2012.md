# Mac mini Intel 2012 — registro de compatibilidade

Este documento é um registro de referência, não uma promessa universal para todos os modelos e revisões de hardware.

| Item | Estado | Observação pública |
|---|---|---|
| Debian amd64 sem desktop | Referência validada | Adequado para operação headless |
| Ethernet temporária | Referência validada | Útil quando o instalador não tem mirror funcional |
| Wi-Fi Broadcom BCM4331 | Referência validada | Requer diagnóstico de driver e firmware; não publicar configuração Wi-Fi |
| SSH | Referência validada | Validar segunda sessão antes de endurecer regras |
| Containers | Referência validada | Limitar concorrência e espaço para artefatos |
| Forgejo | Referência validada | Manter serviços e dados em limites privados |
| CI pesado paralelo | Não recomendado | Capacidade precisa ser medida no host concreto |
| LLM local grande | Não recomendado | Tratar IA externa como opcional e aprovada |

Para acrescentar outro modelo, informe apenas dados de hardware necessários à compatibilidade. Nunca publique endereço de rede, usuário, SSID, serial, chaves ou logs brutos.
