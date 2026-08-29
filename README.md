# Mac Transformer

Transforme um Mac Intel antigo em uma plataforma Debian privada para Git, Forgejo e automação de engenharia — de modo incremental, auditável e sem automatizar operações destrutivas.

> Estado: **v0.1 — fundação pública.** O projeto ainda não deve ser tratado como instalador de produção. Ele começa depois que Debian e SSH já funcionam.

## Por que este projeto existe

Muitos Macs Intel ainda são úteis como servidores pequenos: repositórios privados, forge, testes, automação e segurança de software. O objetivo do Mac Transformer não é prometer que hardware antigo substituirá uma nuvem corporativa. É ajudar cada pessoa a avaliar capacidade, instalar uma base segura e evoluir por perfis compatíveis com o próprio equipamento.

O caso de referência ensinou que os detalhes importam: instalação mínima sem *network mirror*, firmware Wi-Fi Broadcom, Ethernet temporária, SSH seguro, limites de CI e verificação após cada mudança.

## Princípios

- **Nada destrutivo é automatizado.** Disco, EFI, partições e apagamentos ficam sob decisão humana explícita.
- **SSH é o ponto de início da automação.** Primeiro instale Debian, conecte à rede e valide SSH.
- **Configuração é código; segredos não.** Versione exemplos e documentação. Use um cofre ou arquivos locais protegidos para segredos.
- **Capacidade é uma política.** Um computador antigo deve executar filas pequenas e previsíveis, não builds ilimitados em paralelo.
- **Segurança em camadas.** Gitleaks, Semgrep, OSV-Scanner, Trivy, SBOM e revisão humana cobrem problemas diferentes.
- **DAST exige autorização.** ZAP e Nuclei somente contra ativos próprios ou formalmente autorizados.

## Perfis

| Perfil | Inclui | Quando usar |
|---|---|---|
| `git` | Debian, SSH, Git, backup | Repositórios e colaboração privada |
| `devops` | `git` + Forgejo, runner isolado e CI mínimo | Testes e builds modestos |
| `devsecops` | `devops` + scanners e SBOM | Projetos que já possuem política de triagem |

CodeQL é propositalmente condicional: sua execução técnica local não substitui a verificação de licença e elegibilidade de uso por repositório.

## Comece aqui

1. Leia [escopo e limites](docs/00-escopo-e-limites.md).
2. Execute `scripts/audit-host.sh` **no host Debian** para uma leitura local sem coletar hostname, IP, SSID ou número de série.
3. Siga a [sequência pós-SSH](docs/01-pos-ssh.md).
4. Antes de publicar um fork, execute `scripts/preflight-public-release.sh` e revise manualmente cada alerta.

## Estrutura

```text
docs/           Guia por etapa e decisões de segurança
compatibility/  Registros de compatibilidade testada
scripts/        Auditorias somente leitura e checagens locais
automation/     Esqueleto Ansible pós-SSH
templates/ci/   Modelos de CI para runners confiáveis
codex/          Handoff e limites para o Codex
```

## Antes de tornar público

Não publique arquivos `.env`, chaves, backups, registros brutos, bancos de dados, endereços internos, SSIDs, URLs privadas ou configurações reais de Forgejo. Use apenas arquivos `*.example` e execute a checagem de pré-publicação.

## Licença

Uma licença de código aberto ainda precisa ser escolhida pelo mantenedor antes da primeira publicação. A recomendação inicial é discutir MIT versus Apache-2.0 de acordo com o modelo de contribuição desejado; este repositório não declara uma licença por suposição.
