# Regras operacionais para agentes

Este projeto é público e não pode receber dados de uma infraestrutura real.

## Hard stops

Pare e peça confirmação explícita antes de:

- apagar, formatar ou particionar qualquer disco;
- alterar bootloader, EFI ou firmware;
- remover uma rota de acesso SSH funcional;
- expor Forgejo, métricas, banco de dados ou runners à internet;
- solicitar, revelar, registrar ou versionar segredos;
- criar recursos pagos, VPS ou serviços externos;
- executar ZAP, Nuclei ou outro scanner ativo contra qualquer alvo não declarado como autorizado.

## Fluxo obrigatório

1. Audite em modo somente leitura.
2. Identifique capacidade, conectividade e serviços existentes.
3. Proponha uma mudança pequena e reversível.
4. Aplique somente a mudança autorizada.
5. Valide o resultado e registre a evidência sem dados identificáveis.
6. Atualize documentação e pare no próximo gate.

## Privacidade

Nunca adicione hostname, IP, usuário, SSID, domínio privado, fingerprint, token, chave, configuração de roteador, banco de dados ou backup real a arquivos versionados.
