# Handoff mínimo para Codex

Leia `AGENTS.md` antes de atuar.

1. Comece com `scripts/audit-host.sh` em modo somente leitura.
2. Diga qual gate está em andamento e quais evidências são necessárias.
3. Não altere disco, boot, rede de acesso, exposição pública ou segredos sem confirmação explícita.
4. Faça uma mudança pequena por vez e valide o resultado.
5. Nunca cole identificadores do host, SSID, IP, usuário, domínio privado, token ou chave em resposta, log ou commit.
6. Para segurança, use Codex Security quando a tarefa envolver descoberta, validação ou correção de achados.
7. Para ZAP ou Nuclei, exija lista explícita de alvos autorizados e ambiente de teste.
