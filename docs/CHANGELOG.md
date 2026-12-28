# Histórico do Mixer de Áudio

**Navegação:** [Mapa do projeto](INDEX.md) · [Manual de uso](../README.md) · [Notas 5.12.12](releases/5.12.12.md) · [Releases oficiais](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases)

Este arquivo preserva integralmente as entradas de versão que estavam no README. Elas descrevem o comportamento e as verificações de cada época; os procedimentos atuais ficam no [manual](../README.md) e no [guia de desenvolvimento](DEVELOPMENT.md).

---

## Versão 5.12.12 — ícone novo, atualização pelo app e privacidade — 2026-12-28

- **Ícone:** alto-falante branco com duas ondas sobre vidro escuro, em camadas Liquid Glass. Acompanha as aparências padrão, escura, transparente e tonalizada do macOS 26 ou mais novo; o macOS 15 usa imagens prontas do mesmo desenho. O símbolo da barra de menus e o painel não mudaram.
- **Atualizar para…** volta a concluir a instalação. A regra da equipe chegava ao `codesign -R` sem o sinal `=`, e o app recusava qualquer pacote nas versões assinadas com Developer ID. Quem usa a 5.12.10 ou a 5.12.11 precisa do ZIP mais uma vez.
- **Privacidade:** cada evento da telemetria leva um endereço neutro, e o registro no Sentry fica sem o IP e sem a cidade. Preferências e o manual explicam a mudança, que vale da 5.12.12 em diante.
- DSP, gate, buffers, presets, calibrações, captura, driver 1.6 e composição do painel preservados. Verificações, instalação e limites nas [notas 5.12.12](releases/5.12.12.md).
- **Validação:** 141 testes Swift, 180 casos Python, os testes do driver e os quatro trabalhos da CI aprovados no código do pacote. Instalada neste Mac com ajustes, driver e Dock preservados. Depois da publicação, a atualização pela internet foi ensaiada em cópias isoladas: a 5.12.8 e o código novo chegaram à 5.12.12; o código da 5.12.11 recusou o pacote e manteve a versão que tinha.
- **Publicação:** para todos na [release v5.12.12](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases/tag/v5.12.12), com Developer ID e sem notarização da Apple; o pacote com o código-fonte fica na [release privada](https://github.com/indyhttps/MixerDeAudio-macOS/releases/tag/v5.12.12). A 5.12.10 continua sendo a última notarizada.

## Versão 5.12.11 — microfone ligado somente durante o uso — 2026-12-28

- O microfone real só é aberto enquanto um aplicativo usa **Mixer de Áudio — Microfone**, com **Ouvir minha voz** ativo ou durante **Calibrar**, **Medir atraso** e **Diagnóstico**. Cerca de 3 segundos depois do último uso ele é solto e deixa de aparecer no indicador e no painel de microfone do macOS.
- Sem uso, o painel, a barra de menus, as Preferências e o relatório mostram **Em espera**, com a fonte que será ligada. Não é falha e não exige **Reconectar**. O painel confirma **Enviando** assim que chega o primeiro áudio, sem esperar a verificação seguinte.
- Avisos do CoreAudio passam a ser registrados uma única vez por dispositivo: em Swift, a remoção responde sucesso sem remover, e os avisos se acumulariam a cada liga/desliga.
- DSP, gate, buffers, presets, calibrações, driver 1.6 e composição do painel preservados. Verificações, instalação e limites nas [notas 5.12.11](releases/5.12.11.md).
- **Validação:** 140 testes Swift, 178 casos Python e os testes do driver aprovados no código do pacote. Uma revisão independente encontrou quatro falhas em situações raras, corrigidas com teste antes da publicação. Instalada neste Mac com ajustes, driver e Dock preservados; a usuária conferiu **Ouvir minha voz** e o Discord na versão final, com o microfone ligando 0,07 segundo após o uso começar e desligando 3,2 segundos após terminar.
- **Publicação:** para todos na [release v5.12.11](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases/tag/v5.12.11), com Developer ID e sem notarização da Apple; o pacote com o código-fonte fica na [release privada](https://github.com/indyhttps/MixerDeAudio-macOS/releases/tag/v5.12.11). A 5.12.10 continua disponível e é a última notarizada. Quem a usa precisa instalar a versão nova pelo ZIP: a atualização pelo próprio app não funciona na 5.12.10 nem na 5.12.11.

## Versão 5.12.10 — diagnóstico local e privacidade clara — 2026-11-02

- Gerar diagnóstico reutiliza a última consulta de atualização em memória, sem iniciar outra requisição ao GitHub ou esperar até nove segundos por ela. O relatório mostra o horário local da observação e distingue indisponibilidade, ausência de consulta e versões anteriores/iguais/posteriores à publicação.
- O identificador aleatório passa a ser explicado como vínculo entre relatórios da mesma instalação, sem promessa de anonimato. Preferências esclarece o envio de dados técnicos ao Sentry, sem gravações de voz; ativar a opção passa a valer imediatamente e desativar bloqueia novos envios.
- Voz, DSP, gate, buffers, presets, painel principal e driver preservados: 37 arquivos protegidos têm o mesmo SHA-256 da referência anterior. A observação do updater não muda sua validação de assinatura ou instalação.
- **Validação:** 127 Swift, dez testes locais do relay e ASan/UBSan/TSan passaram. Os 171 casos Python foram verificados em execuções complementares: 170 passaram na suíte completa, um timeout da fixture foi esclarecido por instrumentação e o módulo repetido passou 22/22 após ampliar somente o prazo desse teste de 15 para 30 segundos. Não houve uma execução única com os 171 aprovados. Build universal com Developer ID, Hardened Runtime e timestamp; notarização Apple Accepted, ticket validado e Gatekeeper aprovado.
- **Instalada e notarizada localmente:** SelfInstaller concluiu a troca e removeu a cópia externa. App igual ao candidato, driver 1.6 byte idêntico ao anterior, preferências e Dock inteiro preservados, sem criação de atalhos. Assinatura em todas as arquiteturas, ticket, Gatekeeper, roteamento e loopback básico com dois leitores HAL passaram; zero lacunas de timestamp. Captura nativa confirmou o painel completo e os ajustes existentes preservados.
- Diagnóstico nativo com zero falhas e zero reparos, textos novos conferidos e nenhum envio ao suporte. A comparação curta de CPU/RSS foi inconclusiva; não é apresentada como redução ou equivalência de consumo. A inspeção nativa cobriu painel e diagnóstico, enquanto a preferência de telemetria foi testada em harness isolado.
- Publicador confere identidade, ID estável, visibilidade e disponibilidade dos dois repositórios antes de criar tags ou enviar arquivos. Quinze testes desse módulo passaram, com cinco novos casos; materiais públicos novos foram revisados para excluir detalhes pessoais e manter o código-fonte somente no pacote privado.
- Esta entrega sucede a publicação 5.12.8 e incorpora as melhorias da validação local 5.12.9. Chamadas, aprovação auditiva, VoiceOver completo, outros temas/janelas, múltiplos monitores e Intel/macOS 15 físicos não foram revalidados; resultados e limites nas [notas 5.12.10](releases/5.12.10.md).

## Versão 5.12.9 — instalação protegida e menor trabalho visual — 2026-11-02

- Instalação administrativa vinculada à identidade do código carregado, com cópia protegida após a autorização, verificação do selo completo e execução do slice autenticado. A identidade do publicador cobre todas as arquiteturas do app e do driver. O driver interno vem desse app autenticado; o instalador independente congela e revalida a imagem completa antes da troca.
- Troca de bundles usa descritores de diretório e renomeação exclusiva, valida o objeto capturado e não substitui um destino concorrente nem faz fallback entre volumes. Na instalação elevada, o app conserva propriedade de root; árvores anteriores permanecem em recuperação privada, sem exclusão recursiva por root.
- Desinstalação executa operações da usuária com seu UID e restringe remoções administrativas a destinos/árvores de sistema conferidos. Apps da usuária em `/Applications` são capturados em contêiner separado quando necessário; só o contêiner muda de dono, e a árvore é removida com o UID da usuária. Código elevado deixa de ser reaberto de um script gravável. Cancelamento, ausência final e recuperação continuam explícitos.
- Ícone da barra observa apenas seu estado efetivo; atualizações do VU deixam de agendar tarefas para ele. O painel suspende sua demanda quando totalmente coberto, oculto ou minimizado, preservando calibração e diagnóstico. Heartbeat usa tempo monotônico.
- Voz/Microfone recebem papel e ação acessíveis. O relatório de diagnóstico descreve seus filtros sem prometer anonimização absoluta. A [apresentação](APRESENTACAO.md), a janela Sobre e o Guia explicam o propósito do app para pessoas LGBTQIA+, preservando escolha individual e composição visual.
- Fluxo de notarização conserva evidências privadas e exige submissão/log correspondentes, ticket validado e Gatekeeper antes de anunciar conclusão. O candidato final universal passou nas verificações de Developer ID, Hardened Runtime e timestamp. Fora do sandbox, app/driver em todas as arquiteturas e snapshot autenticado foram aceitos; Team ID e bundle ID incorretos foram rejeitados. O [guia Apple Developer](APPLE-DEVELOPER.md) registra os requisitos aplicáveis.
- **Validação local:** 121 Swift; 150 Python na suíte completa, mais 11 de DriverTrust e 3 de publicador em todas as arquiteturas executados separadamente (164 casos verificados, sem uma execução única de 164); 10 relay e ASan/UBSan/TSan aprovados. Auditoria sem vulnerabilidades conhecidas em 40 dependências de desenvolvimento e nenhuma de produção. DSP, gate, buffers, presets, código C/versão 1.6 do driver, composição visual e Dock opcional preservados.
- **Instalada e notarizada localmente:** a Apple retornou **Accepted** na consulta de 2026-11-02 às 17:57:04 UTC; pipeline concluído, ticket validado e Gatekeeper **Notarized Developer ID**. SelfInstaller instalou a 5.12.9 e migrou o driver 1.6 para Developer ID da mesma equipe. Hashes iguais ao manifesto, uma instância, cópia externa removida, preferências inalteradas sem novas chaves e nenhum atalho criado no Dock. Roteamento aprovado; captura real confirmou painel completo sem rolagem, Voz/Microfone com papel AX de botão e Guia legível.
- **Driver instalado:** loopback básico aprovado em execução separada, com cinco etapas e zero lacunas; casos HAL com dois leitores aprovados. O modo opcional VPIO falhou na inicialização com -10875 e permanece inconclusivo para FaceTime, sem declarar a execução inteira aprovada.
- **Publicação e limites:** GitHub, App Store Connect e Xcode Cloud não foram atualizados/ativados; a última versão pública permanece 5.12.8. Sobre, VoiceOver completo, tema claro, redimensionamento, múltiplos monitores, chamadas reais e novas medições de desempenho ainda têm pendências. Evidências nas [notas 5.12.9](releases/5.12.9.md).

## Versão 5.12.8 — aparência constante e painel por monitor — 2026-10-14

- Material translúcido estável e contornos escuros discretos; sliders, switches e presets rápidos mantêm superfície neutra durante interação, com foco e estados acessíveis.
- Painel no canto superior direito, escala proporcional à área útil do monitor e altura real do conteúdo, sem rolagem. A célula nativa centraliza trilho e puxador para evitar o corte do círculo no host compacto.
- Instaladores de aplicativo e driver revalidam a versão do destino após a autorização/preparação e recusam downgrade concorrente. Regressões usam código real com bundles falsos, incluindo versões numéricas e rollback.
- Ferramentas de desenvolvimento do suporte atualizadas para eliminar os pacotes vulneráveis de Drizzle ORM/esbuild. Lockfile congelado, geração de schema sem mudanças, testes e artefato validados; Worker publicado preservado.
- Publicação e download público conferidos; 20 verificações de assinatura/instalação aprovadas, quatro jobs da CI final verdes, Sentry e Notion sincronizados e relidos. Os três alertas de dependências foram marcados como corrigidos pelo GitHub.
- DSP/WSOLA, gate, buffers, cadência dos medidores, driver 1.6, ajustes de voz e Dock opcional preservados. Resultados locais, instalação, publicação e limites nas [notas 5.12.8](releases/5.12.8.md); artefatos anteriores preservados.

## Versão 5.12.7 — VU responsivo e preset atual — 2026-10-14

- VU consulta a amostra real mais recente a **60 Hz** enquanto o painel está visível; diagnóstico/calibração ocultos conservam **10 Hz**. Callback direto na thread principal, sem tarefa assíncrona por tick; valores iguais não invalidam a UI. Retirada a interpolação visual de 80 ms da Saída. A interação e a quantização do gate permanecem iguais.
- O controle superior mostra o nome do preset correspondente, inclusive presets salvos; sem correspondência, mostra **Personalizado**. Controle com textos centralizados e sem ícone, menu nativo de vozes de fábrica/salvas e ações de gerenciamento; **Neutro** continua em um clique. O nome preferido é persistido e só prevalece quando altura e timbre ainda correspondem; renomear, excluir e desfazer mantêm essa preferência coerente.
- O seletor de fonte ocupa cartão próprio **Microfone**, com 292 × 56 pt, iguais aos cartões Ouvir minha voz e Abrir no login. O módulo de medidores se chama **Níveis**; seleção e preferências foram preservadas.
- Voz e Microfone retornam ao alinhamento anterior à esquerda; as ações do rodapé recuperam suas legendas. O painel continua compacto, com Entrada e Saída alinhadas e o gate dentro da Entrada. Sonda de altura: **845 pt**; painel instalado e cartão Microfone conferidos.
- **Validação local:** 121 testes Swift integrados aprovados, incluindo sete regressões novas de presets. Harness isolado de timer/Combine aprovou **17/17 verificações**, com cerca de 59,8 Hz visíveis, 10 Hz ocultos, continuidade em rastreamento de eventos e retomada após pausa de 250 ms sem fila de ticks. Não mede renderização/GPU nem comprova resposta de voz ou aprovação humana.
- DSP/WSOLA, driver **1.6**, valores de áudio, presets de fábrica, calibração, buffers e Dock opcional preservados. Build universal e pacotes aprovados. A reinstalação limpa usou os instaladores nativos após ausência confirmada de app/driver; árvores instaladas iguais aos dois ZIPs, nove preferências recuperadas do backup anterior, uma cópia e um registro canônicos, Dock completo inalterado durante a reinstalação e zero ícones próprios. App aberto com Microfone Enviando e níveis reais variando; diagnóstico com dois reparos e zero falhas. A [CI 38609884214](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38609884214) foi impedida de executar os quatro jobs por restrição de execução no GitHub Actions. Os pacotes foram publicados; download público sem credenciais, Ed25519 e oito checks de artefatos/instalação passaram. O comparador histórico ficou em 8/10 por duas chaves do gate diferentes do backup recuperado e uma diferença preexistente no Dock; nenhuma preferência ou estado do Dock mudou durante a auditoria. O Sentry 5.12.7 e o registro do projeto no Notion foram sincronizados e relidos. Tags, ZIPs e manifestos conservam os snapshots validados; a 5.12.6 permanece imutável. Detalhes nas [notas 5.12.7](releases/5.12.7.md).

## Versão 5.12.6 — confiabilidade do áudio e da manutenção — 2026-10-14

- Driver **1.6** identifica a geração temporal de cada frame, rejeita dados expirados/futuros e usa sequência de publicação com uma tentativa CAS por slot. Sobrescritas concorrentes e A → B → A não misturam áudio de instantes diferentes; PCM válido, ganho, mute, topologia e UIDs são preservados.
- Tile do microfone e ícone da barra usam o estado real da captura/entrega. Diagnóstico consulta a saúde de forma assíncrona e libera sua demanda de amostragem ao terminar. Painel, calibração e diagnóstico não passam a controlar o timer uns dos outros.
- Presets do painel, menu e janela compartilham aplicação e confirmação quando o monitor está pausado. Entrada e gate usam um único slider AppKit sem marcas, com medidor em tempo real e puxador original na mesma escala de dB. O seletor de fonte fica no cartão Microfone, com fonte efetiva visível; o painel tem menos legendas, rótulos curtos, tiles centralizados e rodapé de ícones com ajuda e nomes de acessibilidade. Faixa, passo, calibração e processamento permanecem iguais.
- Desinstalação completa exige ausência confirmada dos bundles e links próprios antes da limpeza de estado. Falha parcial mantém o app aberto e não anuncia sucesso. Publicador reconcilia notas somente em drafts e relê identidade, tag, texto e estado antes de publicar.
- App e relay compartilham fixtures de redação de dados. O relay inclui `/ready` para conferir configuração/banco sem emitir desafios, consumir quotas ou postar relatórios; `/health` continua independente do banco.
- **Validação disponível:** 113 testes Swift, 60 testes Python, 10 testes do relay e harnesses do driver com ASan/UBSan/TSan aprovados. Benchmark sintético arm64 confirmou PCM válido bit idêntico e mediu custo abaixo dos prazos nos blocos observados. Build universal e instalação do desenho final confirmados. O painel passou de 922 para 795 pt e foi conferido inteiro, sem cortes, com tiles centralizados, fonte integrada e único slider de Entrada/gate. O teste 6 → 7 refletiu −36 → −35 dB e terminou em +6; nove preferências, +23/+43, monitor desligado, login ativado e Dock preservados. Diagnóstico da etapa anterior teve zero falhas e zero reparos. A entrada final estava em silêncio; não houve teste de voz do medidor nem VoiceOver real. Os dois pacotes foram publicados, com downloads e `releases/latest` conferidos. O ZIP público e sua assinatura foram baixados sem credenciais; hashes, bytes e Ed25519 passaram. O app e o driver instalados coincidem com o ZIP público baixado e com o ZIP privado validado. Os quatro jobs da [CI 38599070069](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38599070069) passaram no fonte `9fa15f75e2ca3d293d2e8edfdddcb835256dbfc1`.
- Relay Sites **v4 publicado**, com fonte `002f50245b1ad101a307aa36d4d26cc033af3501`; `/health` e `/ready` conferidos com 200 e `ready: true`. A release técnica Sentry `mixer-de-audio-macos@5.12.6` foi sincronizada e relida, associada ao fonte `9fa15f75e2ca3d293d2e8edfdddcb835256dbfc1` e a um commit. A credencial continua restrita a releases; a consulta de issues permanece indisponível, sem conclusão sobre ausência de erros. A descrição do Notion foi corrigida para não apresentar atalhos excluídos como recurso entregue.
- Regras operacionais reunidas em `AGENTS.md`, com referências neutras; a execução do aplicativo não depende de assistentes externos.
- WSOLA, valores de voz, gate e Dock opcional permanecem preservados. Nenhum novo atalho foi acrescentado. Evidências e limites desta entrega ficam nas [notas 5.12.6](releases/5.12.6.md); não há nova confirmação auditiva ou de chamada.

## Versão 5.12.5 — Dock opcional — 2026-10-14

- Abrir, reabrir, iniciar no login, instalar ou atualizar o Mixer deixa de fixar automaticamente o aplicativo no Dock. O programa continua como agente na barra de menus e conserva a escolha de ficar fora do Dock.
- Um atalho próprio já fixado é preservado na posição original e corrigido para `/Applications/Mixer de Áudio.app`; duplicatas são reunidas sem alterar itens de terceiros. Itens próprios recentes são retirados sem criar um atalho persistente.
- O manual explica a fixação pelo Finder e a retirada em **Opções → Manter no Dock** ou arrastando o ícone para fora. Remover o atalho não encerra o aplicativo e a reabertura não o recria.
- Metadados, manuais e notas atuais passam à 5.12.5. Voz, presets, gate, buffers, visual e driver 1.5 permanecem preservados. Na validação local, passaram 106 testes Swift, 47 testes Python, harnesses do driver com ASan/UBSan/TSan e autoteste do benchmark. O build universal e a instalação limpa foram conferidos: executável instalado igual ao candidato, nove preferências preservadas (+23/+43), driver 1.5 inalterado, um registro canônico no LaunchServices e zero atalhos persistentes/recentes na primeira abertura. Quatro aberturas reais conservaram a instância única e a política accessory; os itens próprios no Dock foram 0 → 0 → 1 → 0, com zero recentes em todas as aberturas. O atalho temporário preparado por helper nativo para simular a fixação foi preservado após reiniciar; depois de retirado, outra abertura conservou a ausência. O painel instalado foi conferido ativo por acessibilidade e captura nativa. Os dois ZIPs foram publicados e os downloads privado/público e `releases/latest` conferidos. A assinatura Ed25519 e a CI dos quatro jobs passaram; as árvores do app e do driver instalados coincidem com ambos os ZIPs, incluindo arquivos, diretórios, links, permissões e conteúdo. Os resultados próprios ficam nas [notas 5.12.5](releases/5.12.5.md).
- A publicação pública foi concluída em 14/10/2026 às 10:15:56 BRT (13:15:56 UTC), e a privada às 10:15:54 BRT (13:15:54 UTC), com o fonte `36c4988f221877e0cc2c52fa8decb51ebcbfbb22`. A release técnica 5.12.5 foi registrada e relida no Sentry, com credencial restrita preservada na configuração privada a pedido da usuária e nenhuma credencial incluída na distribuição; o runtime do relay Sites v3 foi preservado e sua compatibilidade HTTP conferida. A documentação final e a manutenção da CI em `main` registram o acompanhamento após publicar, sem refazer os ZIPs nem mover a tag do fonte.
- O workflow posterior `f1382c8427cd7546c5108ec4d8cf283d76bd4589` permite escolher `macos-26-intel` somente em execução manual, conservando `macos-latest` em pushes e pull requests. A execução documental anterior teve três jobs macOS cancelados antes de executar passos por indisponibilidade de runners ARM; a validação manual Intel [38578342396](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38578342396) concluiu com quatro jobs aprovados, incluindo testes Swift, sanitizers e build universal dos pacotes. O desinstalador solto coincide com fonte e ZIPs; o `VALIDACAO.json` compartilhável foi minimizado para retirar o perfil completo retornado pelo Sentry. App, DSP, driver, testes, versão e artefatos publicados permanecem preservados.

## Versão 5.12.4 — desinstalação e envio de suporte — 2026-10-06

- **Remover só o app** respeita o cancelamento da autorização e confere os bundles restantes antes de limpar o estado de usuário ou anunciar sucesso. A identificação das cópias que precisam de autorização acontece antes de começar a remoção.
- O desinstalador externo espera a autorização e revalida as identidades antes de executar os utilitários de login/agregado como usuário e remover os arquivos. LaunchServices, preferências, permissão de microfone, atalhos e encerramento dependem da ausência confirmada dos bundles. Cancelar a senha preserva o estado; uma falha posterior informa que login/agregado podem já ter sido alterados e interrompe a limpeza restante.
- O marcador de conclusão dos utilitários é publicado por troca atômica, evitando que o passo autorizado leia um arquivo ainda vazio e interrompa a remoção indevidamente.
- O relay revalida o relógio depois do consumo do identificador do desafio e da checagem de limites, antes de encaminhar o relatório. Desafios que expirem durante essas esperas são recusados, impedindo replay após a limpeza do identificador usado.
- Metadados de versão, manuais e notas de distribuição atualizados. Captura, buffers, WSOLA, gate, presets, interface e driver 1.5 permanecem no estado da 5.12.3. Os resultados próprios desta correção ficam nas [notas 5.12.4](releases/5.12.4.md).
- Publicação e instalação concluídas: os dois ZIPs e seus downloads foram conferidos, a assinatura Ed25519 passou e a CI do commit da entrega aprovou os quatro jobs. O relay Sites v3 foi publicado separadamente; a release do Sentry foi sincronizada e o token temporário revogado. A documentação em `main` registra esses resultados após a publicação, preservando os ZIPs e a tag `v5.12.4` do repositório de fonte no commit `f011bf8186f3a3cf748ea0a488e723b26df0b6c0`.

## Versão 5.12.3 — limpeza e organização do projeto — 2026-10-06

- [Mapa do projeto](INDEX.md) reúne componentes, comandos, testes, distribuição, conectores e histórico. README e guia de desenvolvimento passam a oferecer navegação direta e tabelas de consulta. O visual aprovado do app e a disposição dos arquivos de fonte e recursos são preservados.
- Removidos os dois scripts e o workflow usados somente para testar uma skill de revisão, além de dois scripts históricos de remoção do driver de teste e do BlackHole.
- Metadados de versão, manuais e notas de distribuição atualizados. Fontes do aplicativo, motor WSOLA, gate, interface e driver 1.5 preservados em relação à 5.12.2.
- A limpeza dos caches e produtos locais de desenvolvimento libera espaço na máquina e não representa redução do aplicativo distribuído. Escopo, verificações e pendências ficam nas [notas 5.12.3](releases/5.12.3.md).

## Versão 5.12.2 — menor espera no áudio — 2026-10-06

- Captura e saída virtual solicitam ciclos equivalentes a 64 frames a 48 kHz, com fallback para ciclos maiores quando recusados. A captura normaliza o pedido pela taxa nativa do dispositivo.
- A fila de transmissão usa os ciclos concedidos de captura e saída, com reserva maior para Bluetooth. Faltas elevam a reserva automaticamente, sem descartar PCM pendente; rajadas maiores também ampliam o piso e o teto de recuperação.
- Falhas repetidas de prazo aumentam os ciclos de captura ou saída até o perfil de 256 frames. A primeira janela é aquecimento; picos isolados não provocam reconstruções.
- Leitura e escrita do buffer circular usam cópias contíguas em até dois segmentos, reduzindo a duração da seção crítica e a disputa entre callbacks. Ordem, bits, overflow e silêncio de underflow são preservados.
- Diagnóstico passa a medir também o prazo do processamento completo, incluindo WSOLA e gate.
- Motor WSOLA, reamostrador, gate, formato mono Float32/48 kHz, presets e driver 1.5 preservados. Evidências e limites ficam nas [notas 5.12.2](releases/5.12.2.md).

## Versão 5.12.1 — microfone sem repetição e rodapé compacto — 2026-10-06

- Quando o microfone escolhido está ativo, o painel mostra seu nome uma única vez e apresenta **Em uso** na linha de estado.
- Ao seguir o padrão do sistema, usar fallback ou atravessar uma troca de fonte, o estado conserva **Em uso: nome** com a fonte realmente capturada. Sem captura, conserva **Em uso: nenhum**.
- A identidade do dispositivo, pelo UID, determina quando o nome já está apresentado; microfones diferentes com o mesmo nome não são confundidos.
- O rodapé apresenta uma cápsula de vidro com símbolo do sistema e estado curto. O clique abre um popover nativo com título, estado completo, aviso recente e botão centralizados; **Todos os avisos…** conserva o acesso ao histórico da sessão. Um aviso transitório tem prioridade como **Novo aviso**.
- **Estado e avisos** conserva o formulário nativo agrupado e apresenta títulos, mensagens, horários e histórico vazio centralizados. A janela abre com altura compacta e continua permitindo rolagem e redimensionamento.
- Mensagens de estado, calibração, nível e avisos usam inicial maiúscula na apresentação, incluindo o popover e seu valor de acessibilidade. Os textos e o histórico armazenados permanecem intactos.
- O painel conserva o visual de vidro da Central de Controle e seus controles anteriores. As cinco ações são distribuídas uniformemente na linha, mantendo Reconectar, Fechar, Sair, Diagnóstico e Desinstalar.
- Driver 1.5, motor WSOLA, gate, preset calibrado e roteamento permanecem inalterados. As evidências próprias desta entrega ficam nas [notas 5.12.1](releases/5.12.1.md).

## Versão 5.12.0 — microfone único — 2026-10-06

- O driver **1.5** oferece uma única entrada: **Mixer de Áudio — Microfone**, para todos os aplicativos consumidores. Seu nome e UID dedicado são preservados.
- **Mixer de Áudio** mantém nome e UID para o motor escrever o áudio, mas passa a ter somente saída; sua antiga entrada, stream e controles de entrada deixam de ser publicados.
- Consumidores com a entrada antiga salva precisam selecionar **Mixer de Áudio — Microfone** manualmente. Reabra os aplicativos de áudio após atualizar o driver.
- O app distingue a saída de alimentação da entrada dedicada no roteamento, nas verificações e nas instruções. Ambos os dispositivos continuam excluídos da captura física do Mixer.
- Motor WSOLA, preset e gate permanecem inalterados. A topologia única não comprova funcionamento em todos os consumidores ou recuperação automática de AirPods; resultados e pendências ficam nas [notas 5.12.0](releases/5.12.0.md) e na [matriz de compatibilidade](COMPATIBILITY.md).

## Versão 5.11.2 — instalação única — 2026-10-05

- O instalador temporário é removido depois de validar a instalação definitiva. Atualizações canceladas ou falhas preservam o instalador para nova tentativa.
- Somente o caminho `/Applications/Mixer de Áudio.app` inicia o aplicativo; cópias renomeadas em Aplicativos passam pelo fluxo de instalação.
- A abertura corrige registros e atalhos duplicados do próprio Mixer, preservando os demais aplicativos e a posição do primeiro atalho no Dock.

## Versão 5.11.1 — controles visíveis e janelas nativas — 2026-10-05

- O painel principal conserva a composição compacta da Central de Controle com Liquid Glass nativo no fundo das superfícies. Preferências, Diagnóstico, Presets, Guia e Avisos usam formulários, listas e janelas nativas de SwiftUI/AppKit, tendo o UI Kit oficial do macOS 27 como referência.
- Textos e controles ficam fora da captura do material de vidro; a camada decorativa não intercepta cliques. Isso evita cartões vazios e preserva o conteúdo interativo. Reduzir Transparência e Aumentar Contraste usam superfícies opacas e cores semânticas. O app continua na barra de menus e mantém mínimo macOS 15.
- Nomes de presets importados passam a ser normalizados antes de persistir, conservando o uso após salvar novamente. Importação, troca de canal/fonte e desligamento cancelam calibrações incompatíveis; eventos de dispositivo atualizam também saídas e canais.
- Instalação usa staging verificado e backup até a validação final, inclusive no caminho elevado. Desinstalação revalida ids, encerra processos por identidade e preserva BlackHole, Voicemod comercial e outros programas/plugins de terceiros.
- O relay rejeita JSON nulo, arrays e valores primitivos com HTTP 400 antes de consultar o banco ou enviar conteúdo ao suporte.
- As notas da versão atual acompanham os dois ZIPs; a validação de distribuição rejeita pacotes sem esse documento.
- Driver 1.4, motor WSOLA, gate e valores do preset permanecem inalterados. A correção não requer reinstalar o driver 1.4 já presente.

Os resultados da verificação nativa e os limites desta correção ficam nas [notas 5.11.1](releases/5.11.1.md).

## Versão 5.11.0 — driver recompilado e distribuição verificável — 2026-10-05

- Driver **1.4** como revisão de empacotamento, para substituir o bundle 1.3 instalado por um novo bundle compilado do fonte. O código C do driver e o motor WSOLA permanecem inalterados; o binário 1.3 arquivado em Vendor não é modificado.
- Build e release compilam o driver universal obrigatoriamente, conferem o mínimo macOS 15 e associam fonte, commit, binários e ZIPs por manifestos.
- A instalação do próprio driver solicita senha na janela do macOS e faz uma única recarga do CoreAudio. Execute fora de chamadas e reabra o Safari após a atualização.

As demais alterações e os resultados da validação/publicação desta versão são registrados em suas notas e em `REVISAO-CETICA.md`.

## Versão 5.10.4 — microfone compatível com Safari/Meet — 2026-09-16

- O driver **1.3** acrescenta **"Mixer de Áudio — Microfone"**, com entrada estéreo a 48 kHz
  e nenhuma saída. O endpoint duplex original continua recebendo o áudio do app e permanece
  disponível para configurações existentes.
- A entrada dedicada evita oferecer a voz processada como referência de saída ao cancelamento
  de eco do macOS. Validada em macOS 26.5.2 com Safari 26.5.2 e Google Meet.
- Ambos os dispositivos do Mixer são excluídos das fontes do próprio app, inclusive quando
  definidos como microfone padrão do macOS, para impedir realimentação.
- O motor WSOLA, o preset e o processamento de voz permanecem inalterados.
- O ring compartilhado usa amostras atômicas para o escritor e os leitores dos dois
  dispositivos acessarem o áudio sem data race e sem travas no caminho de tempo real.
- O bundle compilado deixou de ser versionado na raiz do projeto. As releases usam staging
  temporário e distribuem ZIPs, para evitar ícones extras originados por cópias de compilação.
- Com AirPods, conecte os fones antes de abrir o Safari; a troca durante uma sessão pode
  exigir encerrar e reabrir o navegador. A recuperação automática ainda não foi validada.

## Versão 5.7 — vigia de atualização + esteira de publicação — 2026-07-10

- **Verificação periódica de atualização**: o app de barra de menu fica semanas aberto — antes,
  quem nunca reabria nunca atualizava (a checagem era só na abertura). Agora, a cada **24 h**
  (`defaults write com.local.mixerdeaudio mixerdeaudio.updateCheckHours -float <horas>`; 0
  desliga), o app pergunta se há versão nova e, havendo, **só mostra um item no menu**
  ("Atualizar para vX.Y — reabre o app") — trocar e reiniciar sozinho no meio de uma call
  derrubaria a voz; a troca acontece no seu clique, pelo mesmo caminho validado da abertura.
- **`./publicar.sh`** (espelho do `LancarRelease` do Windows): tag + release + upload + conferência
  de SHA-256 nos **dois** repositórios (privado completo + público só-app) num comando — elimina o
  risco de publicar num só e deixar o auto-update cego.
- Badge do CI no topo deste README; receita da deploy key (mudanças no workflow) no AGENTS.md.

---

## Versão 5.6 — atualização automática — 2026-07-10

- **O app agora se atualiza sozinho** (paridade com o Windows 1.0.7): ao abrir, confere em
  segundo plano o repositório público de downloads
  ([mixer-de-audio-releases-macos](https://github.com/indyhttps/mixer-de-audio-releases-macos));
  havendo versão mais nova, baixa o zip, **valida** (bundle id, assinatura, versão de fato maior —
  anti-downgrade mesmo se a tag mentir), troca o app em `/Applications` e **reabre sozinho**.
  Qualquer falha (sem internet, API fora, disco cheio): loga e desiste em silêncio — a atualização
  nunca pode atrapalhar a voz. Só o app **instalado** se atualiza (cópias de teste ficam quietas).
  Para desligar: `defaults write com.local.mixerdeaudio mixerdeaudio.autoUpdate -bool false`.
- O `release.sh` agora gera **dois** zips validados: o completo de sempre (com código-fonte, para
  a release deste repo privado) e o `mixer-de-audio-macos.zip` **só-app** (sem código-fonte),
  publicado no repo público que o atualizador consulta.
- **CI**: os 14 testes do motor rodam no GitHub Actions a cada push (`.github/workflows/testes.yml`).

---

## Versão 5.5 — paridade com o Windows + dreno de backlog — 2026-07-10

- **Dreno de backlog nos rings** (lição medida na versão Windows): os dois lados de cada ring
  rodam em relógios nominalmente iguais, então atraso que entra (rajada Bluetooth, churn de
  dispositivos, drift) **nunca drenava sozinho** — virava latência de voz permanente, até 1 s.
  Agora a ocupação é medida **no vale** (antes de cada escrita); excesso sustentado por ~2 s
  descarta o pendente de uma vez: um pulinho único e a latência volta ao piso do colchão.
  Transientes não disparam (provado por harness: zero drenos em regime saudável e em rajadas).
  Cada dreno sai no log (`micRing`/`monRing`).
- **`Vendor/MixerDsp` re-sincronizado byte a byte com o repo Windows** (que avançou até a
  v1.0.12): `try/catch` no construtor da ponte C (um `bad_alloc` não pode atravessar a ABI C),
  `DenormalGuard` no processamento (blindagem de subnormais; **no-op fora de x86** — em Apple
  Silicon subnormal não custa nada) e `MixerConfig.h` com o preset recalibrado de lá (24/47 —
  constantes **dormentes** no macOS; o preset daqui vive em `Config.swift`, 23/47). **O motor
  WSOLA não mudou um byte** — som idêntico.

---

## Versão 5.4 — latência menor fora do DSP — 2026-07-06

- Colchão do `micRing` **adaptativo**: 15 ms em transporte de baixo jitter (mic embutido, USB,
  Thunderbolt, PCI) capturando em ciclos ≤ 256 frames; 25 ms conservadores em Bluetooth.
  Ciclos de I/O de 256 frames pedidos à captura e aos engines. Ganho de ~20–25 ms com mic
  cabeado/embutido (AirPods ≈ 5 ms). O WSOLA não foi tocado — mesmo som.

---

## Versão 5.3 — monitor ("ouvir minha voz") ainda mais rápido — 2026-07-05

- Cortes que afetam **só o monitor** (a latência para os apps/Discord não muda): colchão do
  `monRing` 25 ms → **15 ms** e rajada do tap 512 → **256 frames** (~5,3 ms). Dropout no monitor
  atinge só a própria usuária e se auto-recupera, por isso ele pode ser mais agressivo que o
  caminho da transmissão (que segue conservador em 25 ms). Falhas ao se ouvir? Os dois knobs e os
  valores de volta estão comentados em `AudioGraph.swift`.
- Latência restante do monitor é dominada pelo motor WSOLA (75 ms, compartilhado com o Windows) e,
  se a saída for **Bluetooth (AirPods), pelo próprio Bluetooth (~100–200 ms)** — para se monitorar
  com o mínimo de atraso, use fone com fio.

---

## Versão 5.2 — desinstalação sem resíduos + monitor mais rápido — 2026-07-05

- **Os DOIS desinstaladores agora removem os atalhos da Mesa** (symlinks) que apontem para os apps
  removidos — identificados pelo **alvo** do link, nunca pelo nome (atalho seu com nome parecido
  apontando para outra coisa não é tocado). Antes, desinstalar deixava um atalho quebrado na Mesa.
- **Monitor ("ouvir minha voz") mais responsivo**: o tap que o alimenta passou de rajadas de 1024
  para **512 frames** (~10,7 ms) — o monitor agora aproveita de verdade o colchão de 25 ms da v5.1.
  A latência para os apps (Discord) não muda (já era a menor).
- `project.yml` (xcodegen, opcional) dessincronizado: dizia versão 3.0 — alinhado a **5.2**. Se o
  app fosse gerado por esse caminho, nasceria "3.0" e o anti-downgrade recusaria a atualização.

---

## Versão 5.1 — latência menor + suíte de testes — 2026-07-05

- **Latência até os apps (Discord etc.) reduzida em ~25 ms**: o colchão anti-microcorte dos ring
  buffers (entre a captura do microfone e o motor, e no caminho do monitor) caiu de 50 ms para
  **25 ms** — ainda cobre a rajada do Bluetooth/HFP. O som NÃO muda (nenhum toque no DSP); apenas
  chega antes. Se aparecerem microcortes em uso real, o valor volta num único lugar
  (`AudioGraph.swift`, `primeFrames`). A latência algorítmica do motor WSOLA segue 75 ms
  (compartilhada byte-a-byte com o Windows — reduzi-la é possível, mas muda o som e exige A/B).
- **Suíte de testes permanente do motor** (`Tests/MixerDspTests`, 14 testes, ~1 s): neutro
  bit-exato, latência, determinismo, F0 pós-shift, preset 23/47, toggle sem clique, NaN/Inf.
  Rode com `./test.sh` antes de mexer no DSP. Também: `AGENTS.md` (piso operacional), exceção do
  app pronto no `.gitignore` e comentário "correto de propósito" no driver (escopo Global).
- `CFBundleVersion` 4.2 → **5.1** (a 5.0 saiu sem o bump; o anti-downgrade do auto-instalador
  compara versões e precisa do número certo para atualizar instalações antigas).

---

## Versão 5.0 — motor WSOLA (som natural estilo Clownfish), igual ao Windows — 2026-06-27

O motor de pitch foi **trocado**: saiu o *phase vocoder* (FFT, `FormantPitchShifter`) e entrou o
**WSOLA** (*Waveform-Similarity Overlap-Add* + reamostragem com anti-aliasing, `WsolaPitchShifter`
em C++) — o mesmo tipo de algoritmo que o Clownfish/SoundTouch usa. É o que dá a **voz natural, sem
o caráter "fásico/metálico"** do vocoder. Esse é exatamente o motor da **versão Windows**: o código
em `Vendor/MixerDsp/` é **byte-idêntico** ao do repo `MixerDeAudio-Windows` (fonte única de DSP — o
Swift fala com ele por uma ponte C `extern "C"`, sem reescrever o algoritmo).

**O que muda na prática:**

1. **Som mais natural** — tom e formantes andam juntos (como uma pessoa de trato vocal maior ou
   menor), sem o "metálico" do phase vocoder.
2. **Latência do pipeline = 75 ms** (3600 amostras @ 48 kHz; geometria: overlap 10 ms, sequência
   30 ms, busca 15 ms). O vocoder antigo tinha ~85,3 ms (FFT n=4096) — ou seja, **ficou mais curta**.
3. **Tom e Timbre agora são ACOPLADOS** — o WSOLA aplica uma transposição única
   `t = Altura × Timbre`. O slider **"Timbre" deixa de ser formante independente** (não dá mais para
   "subir a Altura e segurar o Timbre contra o esquilo" — isso era específico do vocoder). É o mesmo
   comportamento da versão Windows. Por isso o preset **"Voz Feminina" (+24/+30) pode pedir um
   reajuste fino no ouvido**: os números continuam válidos, mas agora significam transposição
   combinada.
4. **"Voz mais natural" virou no-op** — aquele motor V2 (consoantes/transientes/soprosidade) era
   específico do phase vocoder; o WSOLA o ignora. A preferência (`mixerdeaudio.naturalVoice`) ainda
   é lida e salva, mas **não altera o som**.

**Preservado:** o **neutro bit-exato** (Altura 0 / Timbre 0 = sua voz crua, atrasada só pelo
pipeline, com transição suave de 5 ms) continua valendo — agora dentro do WSOLA. Transições de
parâmetro e de liga/desliga seguem **sem clique**. O *phase vocoder* foi mantido no código
(`FormantPitchShifter`, **desconectado**) só para comparação A/B e reversão rápida.

**Verificação:** harness numérico do WSOLA **7/7** (saída finita; razão de pitch correta subindo e
descendo; neutro bit-exato; determinismo; resiliência a NaN/Inf; liga/desliga sem clique); build
**universal** (arm64 + x86_64) limpo.

**Correção de distribuição (driver, 1.1):** o `.driver` foi **recompilado com
`-mmacosx-version-min=15.0`**. Antes ele saía com *deployment target* = versão do SDK (ex.: 26.x) por
falta do flag, e o `coreaudiod` **recusava carregá-lo** num Mac mais antigo que o SDK (o dispositivo
"Mixer de Áudio" não aparecia) — quebrava a instalação em máquinas de outras pessoas no macOS 15. O
binário do driver agora casa o mínimo anunciado (15.0) em Intel e Apple Silicon. (Funcionalidade do
driver inalterada — mesma 1.1.)

---

## Correções da versão 3.1 (app) / 1.1 (driver) — 2026-06-09

**Sintomas corrigidos (relatados):**

1. **"Me ouço com 'Ouvir minha voz' DESLIGADO depois que o Mac dorme/acorda"** — ao acordar, o
   coreaudiod renumera os dispositivos e o motor ficava preso ao número antigo: a voz com pitch
   vazava para os alto-falantes (não era o monitor — por isso desligar o toggle não resolvia).
   Agora: o app derruba o áudio ao dormir, reconstrói ao acordar, valida o vínculo REAL dos
   engines a cada verificação e observa o reinício do coreaudiod.
2. **"AirPods na case/fora da case não atualizam a lista"** — o app agora observa vida e canais
   de TODOS os dispositivos (a transição Bluetooth não gera evento de lista), atualiza a lista
   fora da main thread (sem congelar a UI) e faz um segundo refresh ~2,5 s depois.
3. **"Ouvir minha voz liga sozinho e não desliga"** — além da causa nº 1, o dispositivo virtual
   repetia em loop os últimos ~1,4 s de voz quando o motor parava de escrever (apps continuavam
   ouvindo a "voz fantasma"). O driver 1.1 ganhou uma marca-d'água: leitores só recebem o que o
   motor realmente escreveu — sem writer, silêncio.

**Outras correções importantes:** o macOS não pode mais promover o "Mixer de Áudio" a SAÍDA
padrão do sistema sozinho (era a causa de "o som do Mac some" quando os AirPods desconectavam;
consequência: o device não aparece mais como opção de saída em Ajustes ▸ Som — de propósito);
o instalador não rebaixa mais o app/driver para versões antigas (clicar num atalho velho só abre
o app instalado); o driver instalado é ATUALIZADO automaticamente quando o app traz uma versão
mais nova (uma senha); entrada padrão apontando para o próprio Mixer agora cai para um microfone
real em vez de travar; dezenas de correções de robustez (corridas de thread, relógio do driver,
recuperação automática com backoff, reset do DSP, instalação com staging atômico).

---

## Versão 3.2 — motor de voz "mais natural" (2026-06-10)

*(Nota histórica: o toggle saiu do painel na v3.9 e o padrão passou a ser o motor clássico. Desde a
**v5.0** (motor WSOLA) este modo "Voz mais natural" é **no-op** — eram melhorias específicas do phase
vocoder; o WSOLA já é naturalmente natural e ignora o parâmetro. Ver a seção **Versão 5.0**.)*

Novo toggle **"Voz mais natural"** no painel (ligado por padrão). Três melhorias de realismo no
motor de voz, todas com efeito imediato (sem blip) e com A/B honesto — **desligado = motor
anterior, bit-idêntico** (validado por comparação bitwise):

1. **Consoantes naturais** — s, f, ch são ruído, não têm "altura"; o motor antigo as deslocava
   junto (efeito robótico/esquilo nas consoantes). Agora um detector de vozeamento por quadro
   deixa as consoantes intactas e desloca só as vogais (validado: ruído puro atravessa o motor
   sem alteração de brilho; vogais continuam deslocadas exatamente pelo fator pedido).
2. **Ataques nítidos** — em transientes (plosivas/início de sílaba) as fases de síntese são
   realinhadas às de análise, eliminando o "borrão" acumulado do phase vocoder.
3. **Soprosidade sutil** — leve ruído de aspiração (2,5–9 kHz, moldado pelos formantes, ~−6 dB
   da estrutura fina local, com fade contínuo pelo vozeamento): assinatura acústica de voz
   feminina real, presente só nos trechos vozeados.

Se preferir o som antigo, é só desligar o toggle — a preferência fica salva.

---

## Versão 4.2 — revisão final (2026-06-10)

Auditoria cética completa do código (26 agentes + regressão bitwise do DSP + build sem
warnings): **nenhum bug funcional**. Ajustes de acabamento: o **padrão de fábrica do motor
passou a ser o clássico** (o toggle "Voz mais natural" não existe mais — instalação nova
não pode nascer com o V2 ligado sem ter como desligar; quem tem preferência salva continua
com ela) e comentários/README defasados foram atualizados (preset +24, seções antigas).

---

## Versão 4.1 — ações em círculos, como a Central de Controle real (2026-06-10)

A pedido ("esses botões não estão muito elegantes"): os quatro botões-laje (Reconectar
microfone / Fechar / Sair / Desinstalar) viraram **uma fileira de botões circulares de
vidro com ícone e legenda** — a mesma linguagem dos círculos da Central de Controle real
(captura/espelhamento). "Sair" é o único colorido (vermelho = destrutivo). Os presets
−7…+7 viraram **cápsulas** (pílulas). O painel ficou mais baixo (726). Tudo nativo.

---

## Versão 4.0 — preset "Voz Feminina" recalibrado (2026-06-10)

O preset **"Voz Feminina"** (e o padrão de fábrica de instalações novas) agora é
**Altura +24 / Timbre +30** (antes +17/+30), calibrado pela usuária. Fonte única em
`Config.swift` (`femininePitchStep`/`feminineFormantStep`).

---

## Versão 3.9 — Liquid Glass de volta, sem o toggle "Voz mais natural" (2026-06-10)

A pedido: o painel voltou ao **visual Liquid Glass estilo Central de Controle** (o design
das versões 3.3–3.5, com módulos de vidro translúcido, proporções naturais da Apple e a cor
de destaque do sistema) — o experimento "Ajustes do Sistema" da 3.8 e os cartões inflados
da 3.6/3.7 foram descartados. O interruptor **"Voz mais natural" saiu do painel** (pedido);
o **padrão agora é o motor clássico** (em instalações novas e para quem nunca mexeu no
toggle; quem já tinha preferência salva continua com ela) — **o som não muda em nada**.
Para experimentar o motor V2 sem o toggle: `defaults write com.local.mixerdeaudio
mixerdeaudio.naturalVoice -bool true` (e reabrir o app). Painel 320×802.

---

## Versão 3.8 — visual nativo "Ajustes do Sistema" (2026-06-10)

A pedido ("aparência mais próxima dos apps da Apple"): a janela foi **reescrita com o
componente nativo de formulário agrupado do macOS** — o mesmo do app Ajustes do Sistema.
Seções "Voz", "Microfone", "Opções" e app; linhas com a métrica padrão da Apple; fundo
claro/escuro automático; barra de título normal com fechar/minimizar nativos (fechar
esconde a janela; o áudio continua). Os tiles Voz/Microfone viraram interruptores nativos
("Alteração de voz" e "Silenciar microfone"); o botão "Fechar" saiu (a janela agora tem o
botão nativo); todo o visual custom anterior (vidro/Control Center) foi removido.

---

## Versão 3.7 — painel largo em duas colunas (2026-06-10)

A pedido: o painel ficou **mais largo (622 pt) e em duas colunas** para caber tudo numa
janela só, **sem rolagem**: à esquerda a voz (Voz Feminina/Neutro, Altura, Timbre, tiles
Voz/Microfone, presets); à direita o microfone e o comportamento (seletor, Voz mais
natural, Ouvir minha voz, Iniciar no login, Reconectar); embaixo, Fechar/Sair, status e
Desinstalar. Mantidas a altura única de 76 pt dos cartões (v3.6) e a UI 100% nativa.

---

## Versão 3.6 — painel com cartões de altura única (2026-06-10)

A pedido: a linha **Microfone**, os interruptores (Voz mais natural / Ouvir minha voz /
Iniciar no login) e os botões (Reconectar / Fechar / Sair / Desinstalar) agora têm
**exatamente a mesma altura** dos cartões "Altura (tom)" e "Timbre (formantes)" (76 pt,
token único `unifiedRowHeight`). O painel ficou mais alto que muitas telas de MacBook —
a janela se limita à altura visível da tela e o conteúdo **rola** quando não couber
(sem rolagem em telas grandes). Controles continuam 100% nativos do macOS.

---

## Versão 3.5 — neutro transparente + menos "esquilo" (2026-06-10)

*(Nota histórica: descreve o motor *phase vocoder* legado. Desde a **v5.0** o motor é o WSOLA — a
latência é **75 ms** (não ~85 ms), o **Timbre é acoplado ao tom** (a dica anti-"esquilo" de "segurar
o Timbre" não se aplica mais) e o lifter adaptativo de "Voz mais natural" virou no-op. O **neutro
bit-exato** continua valendo. Ver a seção **Versão 5.0**.)*

Duas melhorias no motor de voz, a partir de uma análise externa do DSP (validada e corrigida
— a proposta original tinha um erro de alinhamento de 10,7 ms e um erro de faixa na busca de
F0, ambos consertados antes de aplicar):

1. **Altura 0 / Timbre 0 agora é a sua voz DE VERDADE** — antes, mesmo "em 0", o áudio
   passava pelo motor inteiro (a fase era re-sintetizada e, com "Voz mais natural" ligado,
   ainda entrava soprosidade): sobrava um leve borrão. Agora, quando os dois sliders mostram
   0, a saída é a entrada crua **bit-exata** (só com o atraso normal do pipeline, ~85 ms),
   com uma transição suave de 5 ms ao entrar/sair do neutro. O limiar casa com o que o painel
   exibe: se a barra mostra "0", o bypass está ativo.
2. **Menos "esquilo" ao subir o tom** (só com **"Voz mais natural" LIGADO**) — o envelope de
   formantes agora se adapta ao tom da sua voz nos trechos vozeados (lifter cepstral segue o
   F0, com gate de vozeamento e histerese): o envelope acompanha os formantes mais de perto e
   menos timbre "vaza" para a parte que é deslocada. **Desligado = motor anterior bit-idêntico**,
   como sempre (a garantia vale para o toggle mantido desligado; ao alternar há ~100 ms de
   acomodação da suavização do envelope — efeito análogo ao que o motor já tinha).

Dica de uso contra o esquilo: o caminho do timbre mais natural é **subir a Altura e segurar o
Timbre** — timbre acima de ~+30 já é, por definição, formante para cima (mais "esquilo").

---

## Versão 3.4 — correções de robustez e acabamento (2026-06-10)

Resultado de uma auditoria completa do código (motor de áudio, DSP, dispositivos, UI,
scripts e driver). Três correções; **nenhuma mudança no som** (driver continua 1.1):

1. **Reinício do coreaudiod mais limpo** — quando o serviço de áudio do macOS reinicia
   (ex.: atualização de driver), os "vigias" dos dispositivos em uso ficavam apontando para
   números antigos, que o sistema pode REAPROVEITAR para outro aparelho — podia gerar um
   falso alarme de "microfone desconectado" durante o ~1 s da reconstrução. Agora eles são
   derrubados na hora e re-armados com os números novos.
2. **Nome do microfone não corta mais no fim** — no seletor de microfone, nomes longos
   (ex.: AirPods com nome de pessoa) agora encurtam no MEIO ("AirPods … Ingrid"), como nas
   demais linhas do painel.
3. **Texto do "Ouvir minha voz" cabia cortado** — o subtítulo "Toca sua voz alterada na
   saída do sistema" era mais largo que o espaço da linha (medido: 203 pt num espaço de
   ~178 pt) e truncava. Reescrito como "Sua voz alterada na saída do Mac" (cabe inteiro).

A auditoria também *confirmou como corretos* (sem mudança) os pontos mais delicados:
o descarte acima de Nyquist no pitch-shift (anti-aliasing correto), a normalização do
overlap-add (convenção smbPitchShift, validada bit-a-bit), o escopo Global nas notificações
de volume do driver (convenção oficial da Apple/NullAudio.c) e o ring buffer wait-free.

---

## Versão 3.3 — otimização e visual do sistema (2026-06-10)

- **~30% menos CPU no motor de voz, com som BIT-IDÊNTICO** — a FFT agora usa tabelas
  pré-computadas (mesma aritmética, mesmos bits na saída; provado por comparação bitwise contra
  a versão anterior nos dois modos do motor). Nenhuma mudança audível — é matematicamente o
  mesmo áudio, calculado mais rápido.
- **Visual idêntico ao do seu Mac** — a cor de destaque dos controles agora é a COR DO SISTEMA
  (a mesma dos toggles da Central de Controle real; acompanha Ajustes ▸ Aparência e o modo
  claro/escuro). Antes era um índigo fixo, mais roxo que o azul padrão. E o painel perdeu os
  3 botões de janela (fechar/minimizar/zoom) — a Central de Controle não os tem; feche pelo
  botão "Fechar" do painel, pelo ícone da barra de menus ou com Cmd+W.
