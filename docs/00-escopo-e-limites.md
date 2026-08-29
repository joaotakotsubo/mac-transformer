# Escopo e limites

Mac Transformer é um guia e uma base de automação para a fase **pós-SSH**. A instalação física e a escolha do disco permanecem fora de automação por serem operações com risco de perda de dados.

## O que este projeto faz

- ajuda a inventariar um host Debian de forma não identificável;
- documenta uma sequência segura para rede, SSH, Forgejo e CI;
- oferece exemplos que exigem adaptação explícita;
- organiza uma expansão DevSecOps por camadas;
- fornece regras claras para agentes de automação.

## O que este projeto não faz

- não apaga discos nem instala automaticamente em um Mac;
- não contorna bloqueios de firmware ou autenticação;
- não configura Wi-Fi com segredos em texto aberto;
- não publica serviços na internet;
- não substitui revisão humana de segurança ou política de backups.

## Gate de conclusão

Nenhuma fase é concluída porque um comando terminou. A conclusão exige a evidência mínima definida naquela etapa, como reconexão SSH após reinício, estado de serviço, teste de runner ou restauração de backup.
