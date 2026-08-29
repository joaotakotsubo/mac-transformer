# DevSecOps por camadas

Ferramentas não são um selo de segurança. Cada achado precisa de contexto, responsável, prazo e verificação de correção.

| Camada | Ferramenta sugerida | Resultado esperado |
|---|---|---|
| Segredos | Gitleaks | alerta e rotação quando aplicável |
| SAST | Semgrep | regra, contexto e triagem |
| Dependências | OSV-Scanner | pacote, versão, alcance e decisão |
| Containers e IaC | Trivy | vulnerabilidades e configuração |
| Inventário | Syft ou Trivy | SBOM ligada ao build/release |
| Análise semântica | CodeQL, quando elegível | SARIF e revisão de licença |
| DAST | OWASP ZAP | somente ambiente autorizado |
| Reteste | Nuclei | somente templates e alvo autorizados |

## CodeQL

CodeQL pode executar tecnicamente fora do GitHub, mas seus termos restringem determinados usos, especialmente automação CI/CD e código não aberto. Antes de habilitá-lo, registre a decisão de elegibilidade por repositório. Se o uso não for elegível, mantenha Semgrep, Gitleaks, OSV-Scanner, Trivy e revisão humana.

## Codex Security

Use Codex Security para investigação estruturada: descoberta de candidatos, validação, análise de caminho de ataque, priorização, correção e verificação posterior. Não trate o resultado de um scanner isolado como vulnerabilidade confirmada.

## DAST e pentest

Crie uma lista aprovada de ativos, ambientes e limites de taxa. O padrão é não executar scans ativos. Relatórios devem ser tratados como dados sensíveis.
