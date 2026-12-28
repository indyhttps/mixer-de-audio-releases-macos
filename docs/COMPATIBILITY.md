# Compatibilidade e validação de campo

**Navegação:** [Mapa do projeto](INDEX.md) · [Manual de uso](../README.md) · [Notas 5.12.12](releases/5.12.12.md)

Esta matriz separa a validação local das evidências históricas. A **5.12.12/driver 1.6** muda o ícone, a atualização pelo app e os dados enviados ao Sentry. A entrada permanece **Mixer de Áudio — Microfone**; captura, DSP, código C/versão do driver, gate, buffers, presets, painel e Dock opcional são os da 5.12.11, cujos resultados ficam na seção daquela versão. Resultados anteriores não constituem novos testes da 5.12.12.

A evidência histórica vem de [REVISAO-CETICA.md no repositório privado](https://github.com/indyhttps/MixerDeAudio-macOS/blob/main/REVISAO-CETICA.md) e do [histórico de versões](CHANGELOG.md). O registro privado exige acesso; confira as notas e os documentos correspondentes ao pacote usado. Registre aqui a versão do app/driver, macOS, consumidor, dispositivo e resultado ao executar um cenário novo.

## Validação local 5.12.12 — 2026-12-28

App 5.12.12/driver 1.6, macOS 27.2.1, Apple Silicon. Chamadas e gravações não foram repetidas: a captura, o motor de
voz e o driver são os da 5.12.11.

| Cenário | Resultado observado |
|---|---|
| Instalação e configuração | Troca pelo instalador do próprio app; todos os arquivos iguais aos do pacote; driver, ajustes e Dock preservados. |
| Mixer aberto, Voz ligada, sem uso | Nenhum microfone em uso. |
| Ícone | O macOS mostra o app instalado com o desenho novo. Para o macOS 15, foram conferidas somente as imagens do pacote. |
| **Atualizar para…**, pela internet e em cópias isoladas | A 5.12.8 e o código novo chegaram à 5.12.12 publicada. O código da 5.12.11 recusou o pacote e manteve a versão instalada. |
| Registro de erros no Sentry | Evento de teste relido no serviço sem o endereço IP, a cidade, a região e o país. |
| Pendências | As mesmas da 5.12.11, na próxima seção. |

Resultados completos nas [notas 5.12.12](releases/5.12.12.md).

## Validação local 5.12.11 — 2026-12-28

App 5.12.11/driver 1.6, macOS 27.2.1, Apple Silicon, uma interface USB como fonte e AirPods como entrada e
saída padrão do Mac. O uso dos microfones foi lido da HAL por um observador que não abre dispositivos.

| Cenário | Resultado observado |
|---|---|
| Mixer aberto, Voz ligada, sem uso | Nenhum microfone em uso; o processo do Mixer sem entrada aberta. |
| **Ouvir minha voz** | Microfone ligado com o botão e desligado depois de desativado. O instante dos cliques não foi registrado. |
| Discord | Microfone ligado 0,07 segundo depois de o Discord abrir a entrada e desligado 3,2 segundos depois de ele a soltar. O registro não distingue chamada de **Teste do microfone**. |
| Indicador aceso após o teste do Discord | Visto com a primeira compilação da 5.12.11: o Discord continuava com a entrada aberta. Não é falha do Mixer; ele desliga quando o último aplicativo solta a entrada. |
| Entrada padrão do Mac | O microfone dos AirPods, padrão do sistema, não foi aberto enquanto o Mixer ligava e desligava a fonte escolhida. |
| Pendências | AirPods como fonte, inclusive sair do modo de chamada durante a espera; aplicativos que mantêm a entrada aberta, como o OBS; FaceTime, Meet e WhatsApp; dormir e acordar; VoiceOver; Intel e macOS 15. |

Resultados completos nas [notas 5.12.11](releases/5.12.11.md).

## Validação local 5.12.10 — 2026-11-02

A instalação pelo SelfInstaller substituiu o app canônico pela 5.12.10 notarizada, mantendo o
driver 1.6 instalado byte idêntico. Assinatura em todas as arquiteturas, ticket e Gatekeeper
passaram na cópia instalada. A comparação de 37 fontes protegidos confirmou a preservação de
voz, presets, painel e driver; isso não substitui aprovação auditiva ou novas chamadas.

| Cenário | Resultado observado |
|---|---|
| Instalação e configuração | Executável igual ao candidato, cópia externa removida; preferências e Dock inteiro idênticos, sem criação de atalhos. |
| Roteamento | Entrada virtual única e saída de alimentação aprovadas após a instalação. |
| Loopback básico do driver instalado | **PASS**, cinco etapas, dois leitores HAL e zero lacunas de timestamp; sinal sintético pelo transporte virtual, sem chamada. |
| Painel instalado | Captura nativa integral de 640 × 1692 px, até o rodapé; preset e ajustes existentes preservados. |
| Diagnóstico e preferência de telemetria | Diagnóstico nativo com **zero falhas e zero reparos**; novos textos renderizados e comparação correta entre 5.12.10 local e v5.12.8 pública. Nenhum envio ao suporte. Ativação/desativação da telemetria validada em harness isolado, sem envio de teste ao Sentry ou teste nativo do toggle. |
| CPU e memória | Amostras de 20 s: CPU 4,30% de um núcleo antes e 8,95% / 13,64% depois; RSS aproximadamente 50,5 → 83 MiB. Condições não controladas, com diferença no tempo aberto, entrada física variável e reconstrução do grafo. **Inconclusivo** para melhora/equivalência de consumo; não mede energia. |
| Limites | Inspeção nativa desta rodada limitada ao painel principal e diagnóstico. Preferências, Sobre, temas, redimensionamento, VoiceOver completo, múltiplos monitores, chamadas reais, aprovação auditiva e Intel/macOS 15 físicos não foram revalidados. |

Evidências privadas: `.build/private/improvements-2026-11-02/`, incluindo
`installed-verification.json`. O driver empacotado tem assinatura/timestamp novos; seus
CodeDirectory hashes são iguais aos do driver instalado nas duas arquiteturas. O instalador
preservou a cópia já confiável, portanto os hashes de arquivo do driver no ZIP e no sistema não
precisam ser iguais. As [notas 5.12.10](releases/5.12.10.md) reúnem os resultados finais.

## Validação local 5.12.9 — 2026-11-02

App 5.12.9 e driver 1.6 instalados com **Developer ID da mesma equipe**. Notarização aceita pela
Apple, ticket validado e Gatekeeper **Notarized Developer ID**; hashes iguais ao manifesto privado.
O roteamento confirmou a entrada virtual única e o escritor somente de saída, sem elegibilidade
como saída padrão do Mac. A publicação pública permanece na 5.12.8.

| Cenário | Resultado observado |
|---|---|
| Loopback básico do driver instalado | **PASS**, saída zero, cinco etapas aprovadas e nenhuma lacuna de timestamp. Ensaio com tons sintéticos pelo transporte virtual, sem chamada. |
| Dois leitores HAL | **PASS** nos casos executados: frequência e RMS esperados, zero lacunas de timestamp e continuidade ao abrir/fechar o segundo leitor. |
| Modo opcional `--voice-processing` | **Inconclusivo**: a inicialização Apple VPIO com saída desabilitada falhou com OSStatus `-10875` (`kAudioUnitErr_FailedInitialization`). A execução que incluiu esse modo não passou integralmente; o resultado não comprova falha ou sucesso em FaceTime. |
| Instalação e configuração | Uma instância, cópia externa removida automaticamente, preferências existentes inalteradas e nenhuma nova chave; a instalação não criou atalho no Dock. |
| Painel e Guia instalados | Captura real confirmou painel inteiro até o rodapé, sem rolagem; Voz/Microfone com papel AX de botão. Guia legível no início e no fim. |
| Conferências ainda pendentes | Sobre visual, VoiceOver completo, tema claro, redimensionamento, múltiplos monitores, chamadas reais, aprovação auditiva, CPU/energia e Intel/macOS 15 físicos. |

Logs privados: `.build/private/review-2026-11-02/installed-loopback.log` (inclui a falha VPIO)
e `installed-loopback-basic.log`, na mesma pasta (rodada básica separada aprovada).
O transporte HAL testado não comprova a recepção em aplicativos de chamada, a qualidade ouvida
ou a recuperação de AirPods. A evidência histórica de WhatsApp abaixo permanece inalterada.

## WhatsApp no Mac — 2026-10-18

Ambiente: Mixer **5.12.8**, driver **1.6**, macOS **27.0.1**. O processamento de voz, a fonte física e a instalação do Mixer foram preservados.

| Função / versão do WhatsApp | Resultado observado |
|---|---|
| Mensagens de voz, 26.38.74 | A usuária confirmou que a gravação usa a voz alterada pelo Mixer. |
| Chamada de áudio, 26.38.74 | A usuária confirmou que a outra pessoa ouve a voz original, mesmo com o Mixer como entrada padrão do Mac e “Usar a configuração do sistema” selecionado no WhatsApp. |
| Seletor de chamadas, 26.38.74 e 26.40.77 | Mostra somente os microfones físicos do iPhone e do MacBook; o Mixer não aparece. A 26.40.77 foi instalada pela App Store e reaberta. Ainda não houve nova chamada nessa versão. |
| Videochamada | Sem teste real; não declarar compatibilidade com base nas mensagens de voz. |

A entrada dedicada foi descoberta pela HAL, pelo AVFoundation e por uma sessão Catalyst AVAudioSession nos modos padrão, voz e vídeo. Essas consultas não capturam áudio e não comprovam o uso dentro do WhatsApp. Três agregados temporários (entrada do Mixer; entrada com saída física; entrada com microfone físico) também não apareceram no seletor e foram removidos. Alternar a entrada padrão para o microfone físico, voltar ao Mixer e reabrir o WhatsApp não fez o Mixer aparecer. As listas de dispositivos por processo retornaram vazias até para o Mixer ativo; não foram usadas para atribuir uma rota exata à chamada.

**Chamadas no WhatsApp nativo permanecem sem solução comprovada neste ambiente.** O resultado não identifica o filtro interno do WhatsApp nem justifica alterar o DSP, a identidade do microfone ou o transporte virtual do driver. Este registro posterior não modifica os pacotes publicados da 5.12.8.

## Validação 5.12.8 — 2026-10-14

A preparação local passou 121 testes Swift e build universal; a sonda mediu 845 pt de altura natural. A instalação limpa e nove preferências foram recuperadas e conferidas, com driver 1.6, um registro canônico, instalador externo removido e Dock completo idêntico, sem itens próprios. Captura nativa e AX confirmaram painel inteiro sem área rolável, sliders cinza durante mudanças e switches neutros. Altura +23, timbre +43, monitor desligado e login ligado foram restaurados. A revisão posterior corrige o centro da pintura do puxador compacto e duas corridas de instalação; seus testes e a conferência dos pacotes finais ficam nas [notas 5.12.8](releases/5.12.8.md).

A validação final passou 121 testes Swift, 79 Python, 10 do relay e sanitizers; quatro jobs da [CI do fonte publicado](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38646688474) aprovados. Os dois ZIPs e o download público coincidem com app/HAL instalados; HTTP 200, Ed25519 e 20 verificações passaram. Dez checks da instalação, nove preferências e Dock completo preservados; diagnóstico nativo zero falhas/zero reparos. Os três alertas de dependências de desenvolvimento foram corrigidos, com pnpm audit em zero; Worker publicado preservado.

Trinta cenários raster comprovaram alinhamento e círculo inteiro nos hosts compactos; 36 cenários geométricos exercitaram telas e origens diferentes. Isso não constitui teste físico com múltiplos monitores, VoiceOver real, chamada ou nova aprovação auditiva. A usuária informou que o aplicativo parece estar funcionando bem; essa observação não substitui os cenários específicos ainda pendentes.

## Validação 5.12.7 — 2026-10-14

A suíte passou com **121 testes Swift**, e o build universal foi aprovado. A sonda mediu **845 pt** de conteúdo. App e driver instalados coincidem com os dois ZIPs locais do fonte `5b631f66ffb987505b07b0d8150f676ed4037521`; assinatura e arquiteturas passaram. App e driver estavam ausentes antes da execução dos instaladores nativos. Nove preferências foram recuperadas do backup anterior já validado; início no login está ligado e monitor desligado. Há uma cópia canônica, um registro no LaunchServices e zero atalhos próprios no Dock. O registro da reinstalação confirmou a recuperação das nove preferências e o estado completo do Dock idêntico antes/depois. A auditoria posterior passou os oito checks de artefatos/instalação, com app/HAL iguais ao ZIP público baixado sem credenciais. O comparador histórico passou 8/10: duas chaves do gate diferiam do backup recuperado anteriormente, além da diferença preexistente do Dock. As preferências e o Dock completos não mudaram durante a auditoria; não se atribui autoria às diferenças e os valores atuais foram conservados. Captura nativa confirmou app aberto, Microfone Enviando e níveis reais de Entrada/Saída variando; diagnóstico com dois reparos (driver e roteamento) e zero falhas. A regra de demanda seleciona 60 Hz com painel visível, 10 Hz para diagnóstico/calibração ocultos e encerra o timer ao terminar o último uso. As regressões do preset não substituem a conferência humana de cada cenário abaixo.

A [CI 38609884214](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38609884214), do mesmo fonte, terminou com quatro jobs sem runner ou passos executados. As anotações do GitHub registram uma restrição da conta que impediu a execução. Nenhum teste remoto foi aprovado ou reprovado por execução; os resultados locais permanecem separados.

| Cenário da 5.12.7 | Resultado e conferência ainda necessária |
|---|---|
| VU visível e oculto | Níveis reais de Entrada/Saída variando observados no painel instalado. Interação prolongada, retomada e consumidores ocultos exigem conferência de campo; o harness isolado registra a cadência |
| Preset atual | Aplicar nome salvo e nome longo, ajustar até Personalizado, renomear/excluir/desfazer e reabrir; conferir nome exibido e valores preservados |
| Painel e ações | Painel instalado e cartão Microfone conferidos; sonda de 845 pt e prévia de três cartões de 292 × 56 pt aprovadas. VoiceOver real e demais cenários de acessibilidade exigem verificação própria |
| Distribuição 5.12.7 | Build universal, pacotes, assinatura e reinstalação limpa conferidos. Publicação e downloads conferidos; HTTP 200 sem credenciais, bytes e Ed25519 aprovados, app/HAL iguais ao ZIP baixado. CI remota impedida por restrição do GitHub Actions, sem reutilizar o resultado da 5.12.6 |

## Validação 5.12.6 — 2026-10-14

Passaram **113 testes Swift**, **60 testes Python** e **10 testes do relay**, além dos harnesses do driver com **ASan/UBSan/TSan**. O driver possui regressões determinísticas de expiração, sobrescrita A → B → A e colisão de escritores, e stress com dois escritores/leitores. Os testes de desinstalação usam bundles falsos e não removem a instalação real. O benchmark sintético arm64 confirmou PCM válido bit idêntico e mediu o custo de publicação abaixo dos prazos nos blocos observados; não abriu HAL ou microfone.

Antes da revisão visual final, o build universal arm64/x86_64 passou sem avisos de fonte; restou apenas aviso de caminho de frameworks da Command Line Tools. O SelfInstaller instalou app **5.12.6** e driver **1.6**. A interface dessa etapa confirmou o `NSSlider` original sem marcas, ainda separado do medidor Entrada. O valor foi exercitado por `setValue` e restaurado a **+6 dB**; altura **+23**, timbre **+43**, monitor desligado e início no login ativado foram preservados. O diagnóstico local exibiu **zero falhas, zero reparos e driver 1.6**. Isso não comprova arrasto manual, VoiceOver, chamada ou qualidade ouvida.

A revisão visual posterior reúne nível e gate em um único `NSSlider`, usando nível bruto em dB e o puxador original na mesma escala. O seletor fica no cartão Microfone e mostra a fonte capturada; a escolha persistida permanece no menu e na acessibilidade. Tiles centralizados, rótulos curtos e ícones no rodapé reduzem o texto; calibração, estado de pausa do monitor, ajuda e nomes de acessibilidade permanecem disponíveis. **Build universal e instalação desse desenho final passaram.** A sonda mediu 795 pt de conteúdo, frente aos 922 pt anteriores, e a captura nativa confirmou o painel inteiro sem cortes, os tiles centralizados, o seletor integrado, Entrada com um único slider, Saída separada e ícones no rodapé com ajuda/nomes AX. O `setValue` mudou gate 6 → 7 e limiar −36 → −35 dB, depois restaurado a +6. Nove preferências, altura +23, timbre +43, monitor desligado, login ativado e Dock foram preservados. A entrada permaneceu em −90 dB no ambiente observado: não há evidência de variação do medidor com voz nem de uso real do VoiceOver.

O relay Sites **v4** foi publicado separadamente; `/health` e `/ready` retornaram HTTP 200, com `ready: true`. Nenhum envio real ao suporte faz parte dessas verificações. A release técnica Sentry `mixer-de-audio-macos@5.12.6` foi sincronizada e relida, associada ao fonte `9fa15f75e2ca3d293d2e8edfdddcb835256dbfc1` e a um commit. A credencial continua restrita a releases; a consulta de issues permanece indisponível, sem conclusão sobre ausência de erros.

| Cenário novo | Evidência automatizada | Conferência nativa e pendências |
|---|---|---|
| Validade temporal do driver 1.6 | Frame expirado/futuro silenciado; publicação concorrente não mistura gerações/canais; bits, ganho e mute conferidos | Instalação 1.6 confirmada; leitura por consumidores reais, suspensão/retomada, macOS 15 e Intel físico pendentes |
| Estado efetivo do microfone | Estados desligado, mudo, ausência, aquecimento, falha e recuperação nas regras puras | Tile e barra concordantes durante transições reais |
| Diagnóstico e timer | Demandas independentes para painel, calibração e diagnóstico; snapshot assíncrono no app | Diagnóstico instalado com zero falhas/reparos; fechar/reabrir painel durante a operação e encerramento do timer ainda exigem cenário próprio |
| Entrada e gate no mesmo slider | Nível bruto e limiar na mesma escala de dB; puxador AppKit original, faixa e passo preservados | Build/instalação e `setValue` 6 → 7 → 6 conferidos; entrada em −90 dB. Cruzamento com voz, arrasto, foco e VoiceOver real pendentes |
| Painel compacto | Seletor integrado com fonte efetiva, tiles centralizados, rótulos curtos e rodapé de ícones com nomes de acessibilidade | Captura nativa confirmou painel inteiro em 795 pt e nomes/ajuda AX do rodapé; fallback, pausa do monitor e calibração em andamento exigem cenários próprios |
| Presets e monitor pausado | Política comum para todas as aplicações de presets | Conferir explicação uniforme no painel, menu e janela |
| Desinstalação completa | Cancelamento, falha parcial, symlink restante e sucesso com fixtures | Instalação via SelfInstaller concluída; não equivale a executar remoção completa na suíte |

Os dois pacotes foram publicados, com downloads e `releases/latest` conferidos. O ZIP público e sua assinatura foram baixados sem credenciais; hashes, bytes e Ed25519 passaram. O app e o driver instalados coincidem com o ZIP público baixado e com o ZIP privado validado. Os quatro jobs da [CI 38599070069](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38599070069) passaram no fonte `9fa15f75e2ca3d293d2e8edfdddcb835256dbfc1`. A comparação das árvores conferiu nomes, tipos, permissões, destinos de links e bytes; não inclui timestamps ou atributos estendidos.

Não há nova chamada, gravação ou aprovação auditiva atribuída à 5.12.6. O estado final da entrega está registrado nas [notas próprias](releases/5.12.6.md).

## Matriz de referência da 5.12.6

| Cenário | Comportamento observado / evidência anterior | Roteiro da 5.12.6/driver 1.6 e pendências |
|---|---|---|
| Dock opcional | A 5.12.4 instalada tinha um registro canônico no LaunchServices e um ícone no Dock. A normalização anterior podia acrescentar um atalho mesmo quando a usuária o havia removido. | Na 5.12.5, conferir ausência de ícone após remover o atalho, abrir, reabrir, iniciar no login e instalar. Fixar manualmente o app canônico, conferir abertura e permanência de um único atalho após reabrir/atualizar, sem mover a posição escolhida. Conferir registros próprios e ausência de cópias temporárias. Quatro aberturas reais confirmaram política accessory, instância canônica única e itens persistentes 0 → 0 → 1 → 0, com zero recentes. O atalho temporário introduzido por helper nativo foi preservado após reiniciar; sua remoção foi respeitada na abertura seguinte. Não foi um teste de arrastar no Finder; início no login e atualização com atalho fixado precisam de cenários próprios. A conferência do painel instalado usou acessibilidade e captura nativa. |
| Nome da fonte e estado no painel | A captura fornecida pela usuária na 5.12.0 mostrava o nome da fonte escolhida novamente na linha **Em uso**. | No desenho final, conferir a fonte efetiva no seletor integrado ao cartão Microfone e a escolha persistida no menu/descrição de acessibilidade. Em padrão ou fallback, mostrar o microfone capturado; sem captura, manter a escolha ou **Microfone indisponível**. Incluir nomes iguais com UIDs diferentes e conferir ajuda/AX. |
| Cápsula de estado e avisos | O rodapé anterior apresentava a frase completa de estado e roteamento dentro do painel. | Conferir estados curtos, símbolo e legibilidade da cápsula. Abrir/fechar o popover nativo e conferir centralização do título, textos e botão, incluindo linhas quebradas. Ler o estado completo e um aviso transitório, e abrir **Todos os avisos…**. Conferir prioridade de **Novo aviso**, foco, primeiro clique, teclado, acessibilidade e aparência com Reduzir Transparência. |
| Janela Estado e avisos | O histórico continua sendo da sessão; a 5.12.1 apresenta o formulário agrupado com títulos, mensagens e horários centralizados e altura inicial compacta. | Conferir estado atual, histórico vazio e histórico com mensagens longas/horários. Redimensionar e rolar sem ocultar conteúdo; conferir seleção de texto e apresentação da inicial maiúscula sem alterar os textos armazenados. |
| Uma única entrada virtual | Até o driver 1.4, o Mixer publicava duas entradas, uma no dispositivo duplex original e outra no microfone dedicado. O driver 1.5 remove a entrada do escritor. | Conferir na HAL e nos seletores de microfone que somente **Mixer de Áudio — Microfone** tem canais de entrada. Confirmar que **Mixer de Áudio** conserva a saída necessária ao motor e não é promovido a saída padrão do macOS. |
| Migração de seleção salva | O UID dedicado `MixerDeAudio_Microphone_UID` é preservado. O UID legado `MixerDeAudio_UID` continua identificando o escritor, que deixa de ter entrada. | Em consumidores antes fixados em **Mixer de Áudio**, selecionar **Mixer de Áudio — Microfone** manualmente e conferir o sinal. Reabrir os consumidores após atualizar o driver; testar também uma seleção já salva no UID dedicado e o uso como entrada padrão do macOS. |
| Google Meet no Safari, entrada dedicada | A 5.10.4/driver 1.3 recebeu voz usando **Mixer de Áudio — Microfone**. A 7ª revisão registra confirmação da usuária; o histórico identifica macOS 26.5.2/Safari 26.5.2. | Repetir chamada e gravação de teste após atualizar o app/driver. Confirmar saída física e entrada dedicada no Meet. |
| Meet/Safari, antiga entrada duplex | Antes da entrada dedicada, o Meet enumerava o dispositivo e podia atenuar a voz; uma leitura nativa do driver ainda tinha sinal. | A entrada duplex foi retirada na 1.5. Se o Meet guardava essa seleção, escolher a entrada dedicada e repetir a chamada; não usar a antiga configuração como evidência da versão atual. |
| AirPods conectados antes de abrir Safari | A usuária confirmou funcionamento na 5.10.4 após reabrir o Safari com os fones conectados. | Repetir seleção, chamada, mute e gate com os fones já conectados. Documentar perfil Bluetooth ativo. |
| Hotplug de AirPods durante Meet/Safari | Houve interrupção de captura no Meet apesar de áudio presente em leitura nativa. Alternar microfone não resolveu o caso observado; encerrar e reabrir Safari resolveu. | **Recuperação automática permanece sem comprovação.** Testar conectar, desconectar e trocar saída durante a sessão. Se falhar, sair da chamada e reabrir Safari; registrar o consumidor e a sequência. |
| Discord e OBS, entrada dedicada | O fluxo anterior documentava **Mixer de Áudio** como entrada nesses consumidores; revisões anteriores exercitaram a transmissão pelo driver. | Selecionar **Mixer de Áudio — Microfone** nos dois aplicativos atuais. Validar fala, mute, gate, liga/desliga e mudança de preset. Não inferir sucesso apenas do VU do Mixer ou de leituras HAL. |
| FaceTime, entrada dedicada | Em 06/10/2026, app 5.12.0/driver 1.5, macOS 27.0.1/Apple Silicon: uma única entrada do Mixer no menu Vídeo, seleção confirmada e **funcionamento em chamada real confirmado pela usuária**. A Apple documenta a escolha no [menu Vídeo](https://support.apple.com/pt-br/guide/facetime/fctm26739220/mac). | Mute, troca de fonte, reconexão e outros dispositivos ainda exigem cenário próprio. Usar saída física; não extrapolar a confirmação desta chamada para todas as funções/apps Apple. |
| Ligação do iPhone pelo Mac | Em 06/10/2026, na 5.12.0/driver 1.5, a usuária confirmou funcionamento e esclareceu o cenário como **ligação do iPhone pelo Mac**. | Preservar o cenário relatado e repetir chamada, mute e troca de fonte na 5.12.6 quando houver teste humano específico. O relato não identifica uma validação separada de todos os aplicativos de telefonia. |
| QuickTime Player, entrada dedicada | Em 06/10/2026, app 5.12.0/driver 1.5, macOS 27.0.1/Apple Silicon: único microfone do Mixer enumerado e selecionado na prévia de áudio, com volume de monitor zero. Nenhuma gravação iniciada. | Confirmar gravação e qualidade ouvida em teste humano específico; a prévia não comprova o arquivo gravado. |
| Apps nativos e entrada padrão do macOS | A entrada dedicada pode ser escolhida nos [ajustes de Som → Entrada](https://support.apple.com/pt-br/guide/mac-help/mchlp2567/mac). Cada consumidor pode seguir o padrão do sistema ou manter seleção própria. | Fixar um microfone físico dentro do Mixer e colocar o virtual como padrão do Mac. Nos apps sem seletor que seguem esse padrão, conferir recepção de áudio e mute. Nos apps com seletor, escolher a entrada dedicada. Registrar nome/versão de cada app; não extrapolar uma gravação para todos os apps Apple. |
| Siri e ativação por voz | A Apple permite escolher uma entrada externa em Som, mas [não oferece ativação por “Siri”/“E aí Siri” com microfones externos de terceiros](https://support.apple.com/en-gb/guide/mac-help/mchl4e4b758d/mac). | A entrada virtual não remove essa restrição do sistema. Ativar Siri pelo botão/atalho e testar recepção separadamente; não prometer ativação por voz através do Mixer. |
| Consumidores simultâneos | Os harnesses do driver e a 8ª revisão exercitaram escritor e dois leitores, incluindo TSan. A 7ª revisão registra leitores sem reiniciar o clock do escritor. | Abrir consumidor de chamada e gravador simultaneamente, ambos usando o microfone dedicado; verificar sinal em ambos, abrir/fechar um deles e confirmar continuidade do outro. |
| Microfone/alto-falantes embutidos e monitor ligado | A 5ª revisão reproduziu eco em cascata e validou a pausa do monitor pela guarda, mantendo transmissão. A 6ª também validou avisos e aplicação dos presets. | Repetir guarda na versão atual. Confirmar entrada/saída virtual presentes, saída física pausada e aviso completo. |
| Fones com fio / saída USB de fones | A guarda original preserva dispositivos externos; testes lógicos cobrem a decisão sem classificá-los todos como caixas. | Testar saída explícita de monitor e fallback. Confirmar que declarar “alto-falantes externos” desligado permite o monitor em fones. |
| Alto-falantes externos USB/HDMI | A 5ª revisão deixou o risco acústico externo como resíduo. A nova preferência declara explicitamente que essa saída usa caixas. | Testar a proteção com a preferência ligada, sem provocar realimentação audível prolongada. Confirmar retomada ao escolher fones/desligar a declaração. |
| Interface multicanal | A seleção explícita de canal é recurso novo; `nil` conserva a mistura anterior. | Injetar sinais distintos por canal, escolher cada entrada e validar que só o canal desejado é transmitido. Trocar para aparelho com menos canais e verificar estado de indisponibilidade/fallback previsto. |
| Troca de microfone e calibração por UID | A preservação da fonte indisponível/fallback já existe; as calibrações individuais são novas. | Calibrar dois microfones com pisos diferentes, alternar entre eles e verificar restauração do valor de cada UID. Incluir desaparecimento e retorno da fonte fixada. |
| Suspensão/retomada e reinício de serviço de áudio | O histórico 3.1 registra desmontagem/reconstrução e proteção contra saída apontada incorretamente após renumeração. | Repetir dormir/acordar, reconexão Bluetooth e reinício controlado do serviço. Confirmar fonte, mute, monitor e destino virtual; não repetir reinícios em rajada. |
| macOS 15 e Mac Intel | São alvos mínimos declarados. A 8ª revisão verificou binários universais da 5.10.4 e mínimo 15.0 do app/driver. | Compatibilidade funcional da 5.12.6 precisa de execução em macOS 15 e Intel reais, além de build/verificação binária. Os controles devem usar a aparência nativa correspondente ao sistema instalado. |
| macOS 27 e Apple Silicon | A 5.11.0 foi exercitada na máquina da usuária, macOS reportado como 27.0.1 (26A434), com captura e saída ativas; detalhes abaixo. A instalação 5.11.2 confirmou um único aplicativo e o painel por captura nativa/AX. | Repetir uso físico da 5.12.6/driver 1.6. Registrar versão exata do sistema e arquitetura; uma compilação não comprova o som ouvido nem o desenho visível. |
| Interface nativa, várias telas e acessibilidade | A 6ª revisão validou geometria AX/cliques da 5.10.3. Na 5.11.0, a usuária reportou cartões vazios apesar de os controles aparecerem na árvore AX. A 5.11.2 foi conferida por captura nativa/AX. | Conferir painel principal e cinco janelas auxiliares na 5.12.6 contra o [UI Kit oficial do macOS 27](https://developer.apple.com/design/resources/). Verificar nome da fonte e estado sem repetição, instruções da entrada única, captura nativa, legibilidade, Dock conforme a escolha da usuária, telas diferentes, rolagem, redimensionamento, primeiro clique, foco, VoiceOver e Reduzir Movimento/Transparência. AX completo sozinho não aprova a renderização. |
| Configuração portátil e presets | A 8ª revisão exportou preferências para o pacote privado; importação/exportação JSON, edição e undo são novos. | Exportar configuração com presets/perfis de microfone, alterar, importar e comparar. Testar cancelamento, formato inválido e versão futura sem mudanças parciais. Não transferir permissões TCC/login por arquivo. |
| Estimativa e medição de atraso | O histórico distingue atraso algorítmico do WSOLA, buffers e Bluetooth. A medição por correlação da 5.11.0 é nova. | Comparar estimativa/medição com fala suficiente, silêncio, ruído e mudança de preset. Silêncio/correlação insuficiente deve resultar em inconclusivo. Confirmar ausência de arquivos de áudio persistentes. |
| Diagnóstico local e envio separado | A 4ª revisão validou o fluxo antigo acoplado à entrega no canal. A 5.11.0 separa geração e envio. | Gerar e ler relatório sem envio; revisar filtros de privacidade, dados técnicos e reparos. Na 5.12.10, a geração reutiliza a consulta de atualização já existente em memória, sem outra requisição ao GitHub. QA automatizada deve usar transporte falso e não postar relatório real. Testar envio somente sob uma ação humana específica. |
| Cancelamento e falha na desinstalação | A 12ª revisão reproduziu dois defeitos da 5.12.3 com operações simuladas: limpeza de estado após autorização cancelada em **Remover só o app**, e limpeza de login/agregado/LaunchServices antes da senha no desinstalador externo. | Na 5.12.4, conferir cancelamento, falha e sucesso com bundles falsos e ferramentas simuladas. O cancelamento preserva todas as cópias e o estado. No externo, login/agregado são executados como usuário após a autorização e revalidação, antes da remoção dos arquivos; uma falha posterior pode alterá-los e deve informar esse limite. A limpeza restante depende da ausência dos bundles. Resultados próprios ficam nas notas 5.12.4; não executar desinstalação real em QA automatizada. |
| Desafio de suporte durante esperas no banco | Na preparação da 5.12.4, sete testes do relay passaram, incluindo duas novas regressões: replay aguardando o consumo do identificador enquanto sua expiração permite a limpeza, e expiração durante a checagem de quotas. Banco e transporte são simulados; nenhum relatório real é enviado. A versão 3 foi publicada separadamente pelo Sites no endpoint existente. | Preservar os resultados dos testes e a publicação separada registrada nas notas 5.12.4. Envio real continua dependendo de uma ação humana específica; nenhuma postagem ao suporte foi feita na validação/publicação. |
| Assinatura Developer ID/notarização e Gatekeeper | A 8ª revisão verificou assinatura ad-hoc e Ed25519 dos artefatos 5.10.4. | Identidade/credencial Apple e pacote final precisam de validação específica. Perfis no projeto não comprovam notarização. Testar Gatekeeper no artefato distribuído com seu perfil real. |

## Registros e roteiro

Execução local em 05/10/2026, app 5.11.0/driver 1.4, Apple Silicon, macOS reportado pelo runtime como 27.0.1 (26A434): instalação dos bundles novos e ativação do driver concluídas, fonte física MacBook Pro, monitor desligado, captura e saída ativas. A medição mic real → entrada virtual retornou 95 ms (correlação 0,97, resolução 5 ms, alta confiança); cancelamento também passou. Exportação JSON pela interface preservou altura 1,078125 st/timbre 2,203125 st. Diagnóstico local concluiu zero falhas e apresentou botão separado para envio. Nenhum relatório foi enviado ao suporte. Esses resultados não validam uma chamada de Safari/Discord/OBS nem hotplug de AirPods.

Execução local em 06/10/2026, app 5.12.0/driver 1.5, Apple Silicon, macOS 27.0.1 (26A434): a HAL confirmou escritor 0 entradas/2 saídas e microfone único 2 entradas/0 saídas. O teste instalado de dois leitores HAL recebeu tons sem lacunas, inclusive ao abrir/fechar o segundo leitor. VPIO sem saída permaneceu inconclusivo. A entrada padrão virtual foi escolhida em Som, com fonte embutida fixa no Mixer e roteamento ativo. FaceTime passou pela seleção e pela chamada confirmada pela usuária; ela confirmou também **ligação do iPhone pelo Mac**. QuickTime passou pela seleção em prévia. Diagnóstico local terminou com zero reparos/falhas; nenhum relatório enviado.

Na preparação da 5.12.1/driver 1.5, a instalação foi recuperada com autorização da usuária e os hashes do app/driver foram conferidos contra os manifestos. As preferências na recuperação eram iguais ao backup: +23/+42, gate 3 dB, AirPods, monitor desligado e início no login ativado. Durante a QA final, a usuária acionou o monitor e sua escolha foi respeitada; voz, gate e fonte permaneceram preservados. O roteamento confirmou uma única entrada virtual. A captura do painel de 320 × 922 pt confirmou nome da fonte uma vez, **Em uso**, cabeçalho e rodapé sem cortes; a usuária aprovou o painel visualmente. No app final instalado, conferido igual ao candidato validado, a cápsula **Ativo** abriu o popover com estado completo, inicial maiúscula e título, texto e botão centralizados. **Todos os avisos…** abriu a janela nativa de 420 pt de largura e 360 pt de altura inicial de conteúdo; três avisos reais e seus horários foram conferidos centralizados em todas as linhas, com rolagem até o fim e sem truncamento. O histórico vazio foi conferido durante a recuperação. Aviso transitório no popover, fallback e outros estados da cápsula não foram exercitados especificamente. Essa QA não constitui novo teste de som ou chamada.

Os resultados automatizados e de instalação da 5.12.0 estão registrados nas [notas dessa release](releases/5.12.0.md). A evidência da apresentação do painel fica nas [notas 5.12.1](releases/5.12.1.md); a dos buffers, nas [notas 5.12.2](releases/5.12.2.md). Os cenários desta matriz continuam pendentes quando não houver resultado explícito no aplicativo consumidor atual. Não transferir confirmações humanas de versões anteriores para os novos ciclos da 5.12.2.

Para cada execução, registre:

- Data, versão do app e driver, arquitetura e versões de macOS/consumidor.
- Microfone real, canal, saída de monitor e tipo de conexão.
- Entrada virtual escolhida pelo consumidor e sequência executada.
- Resultado ouvido e resultado no aplicativo consumidor; VU/contadores são evidência complementar.
- Falhas, forma de recuperação, relatório local e pendência restante.

Não grave nem envie voz ou relatório ao suporte como efeito colateral dos testes. Mudanças de som exigem A/B auditivo da usuária, conforme [AGENTS.md no repositório privado](https://github.com/indyhttps/MixerDeAudio-macOS/blob/main/AGENTS.md).


## Validação dos buffers 5.12.2 — 2026-10-06

A 5.12.2 altera o agendamento dos buffers, preservando o DSP, o gate e o driver 1.5. Instalação universal, assinatura e hashes foram conferidos no caminho canônico. Em Apple Silicon/macOS 27.0.1 (26A434), AirPods Pro 3 com preset +23/+47 e gate +3 dB: captura nativa 32 frames a 24 kHz, produtor/render 64 frames a 48 kHz e reserva 960 frames (20 ms). A estimativa anterior de 121,3 ms caiu para 103,0 ms. A suíte Swift passou com transmissão ativa; o diagnóstico seguinte registrou 133.845 callbacks, sem faltas, descartes, contenção, erros, drenos ou prazos excedidos. O pior DSP completo foi 1,236 ms, frente ao orçamento de 1,333 ms; reduzir novamente o quantum diminuiria essa margem. A reserva BT de 20 ms foi mantida para absorver jitter, que a folga de CPU isolada não comprova ser dispensável.

A usuária participou de uma medição de fala de oito segundos: resultado **90,0 ms**, confiança moderada, correlação 0,99 e resolução 5,0 ms entre microfone real e entrada virtual. A medição não inclui fones nem navegador/chamada. Não há baseline de fala equivalente nesta execução para inferir percentual de redução medida. Os ajustes e o processamento foram preservados; o teste não constitui aprovação auditiva de uma chamada.

A usuária então ligou o monitor e escolheu o microfone do MacBook Pro (+23/+47, perfil de gate +6 dB). Confirmou som preservado, sem estalos ou cortes. No diagnóstico acumulado após as transições: captura e render ainda com 64 frames, captura saudável, sem erros ou prazos excedidos; micRing com reserva recuperada para 352 frames, 192 frames de falta, duas contenções de leitura e dois drenos cumulativos. O monitor teve uma falta de 256 frames e um dreno; o tap do AVAudioEngine entregou rajadas reais de 4.800 frames apesar do pedido de 256. Esse tap alimenta apenas a audição local e não está no caminho para o microfone virtual. Estes números não são uma aprovação irrestrita de hotplug ou do monitor Bluetooth; a estimativa do monitor não cobre toda a agregação do tap.

Na volta aos AirPods com monitor desligado e gate +6 dB, dois snapshots separados por aproximadamente 50 segundos mostraram 37.386 callbacks novos, sem aumento de faltas (352 frames cumulativos), recuperações (4), erros ou prazos excedidos. O backlog transitório de 11.648 frames drenou para 1.216; a reserva recuperada de 1.200 frames foi mantida e a estimativa ficou em 108,0 ms. Drenos mic 3→4 e contenções de leitura 3→4 nesse intervalo. Essa observação separa a recuperação transitória de uma falta contínua e registra os limites sem limpar os contadores.

O benchmark HAL verifica somente transporte sintético e continuidade com leitores concorrentes. As fases estáveis passaram por bits; o reinício apresentou 2.076 frames zerados no aquecimento, registrado antes da janela avaliada. O teste de mudança de buffer HAL foi recusado sem escrita pois não comprovou ausência de outros clientes. A inspeção somente leitura posterior confirmou a topologia e clientes ativos; o valor HAL do processo de inspeção não determina o quantum do Mixer nem o de outros aplicativos. Chamada real, Bluetooth sob interferência, hotplug prolongado, sleep/wake, Intel e macOS 15 precisam de evidência própria da nova versão. Não extrapole os testes humanos anteriores da 5.12.0 para esses novos ciclos.

## Correção da desinstalação e do relay 5.12.4 — 2026-10-06

A correção preserva o áudio, os buffers, o visual e o driver 1.5. O cancelamento conserva bundles e estado de usuário. O desinstalador externo só executa os utilitários originais de login/agregado depois da autorização; se a remoção posterior falhar, o aviso informa que esses itens podem já ter mudado. As demais limpezas e a mensagem de sucesso dependem da ausência confirmada dos bundles.

Na validação local, 105 testes Swift, 47 testes Python distintos, sete testes do relay e os harnesses do driver com ASan/UBSan/TSan foram aprovados. A suíte Python completa passou com 46 testes; depois do ajuste final, os oito casos afetados do externo e as três guardas anteriores de escopo passaram novamente, incluindo a nova regressão do marcador com prova vermelha. O build universal arm64/x86_64 do app e do driver passou com mínimo macOS 15.0 e assinaturas ad-hoc estritas válidas.

A 5.12.4 foi instalada no caminho canônico pelo SelfInstaller, com backup recuperável e retirada do instalador temporário. O executável instalado coincide com o build validado; o driver 1.5 conserva o mesmo binário. Nove preferências ficaram iguais após encerrar e reabrir: +23/+47, gate +6 dB, microfone do MacBook Pro, monitor desligado e início no login ativado. Painel conferido por acessibilidade e captura nativa, com estado **Ativo**; um registro canônico no LaunchServices e um ícone no Dock. Os dois ZIPs definitivos e seus downloads foram conferidos com os manifestos; a assinatura Ed25519 do ZIP público passou. A comparação das árvores instaladas com os dois pacotes confirmou diretórios, arquivos, links, permissões e conteúdo.

O relay foi publicado separadamente pelo Sites, versão 3, commit `ebd6debad9046c1313270ce140743471543f7d60`, no [endpoint existente](https://mixer-de-audio-suporte.ingryd.chatgpt.site), sem envio de relatório real. A release técnica 5.12.4 foi sincronizada e relida no Sentry; o token temporário foi revogado. A CI passou nos quatro jobs. As evidências atuais ficam nas [notas 5.12.4](releases/5.12.4.md). Os resultados de áudio acima pertencem às versões indicadas e não constituem novas chamadas ou aprovação auditiva desta manutenção.

A documentação em `main` registra a conclusão após a publicação. Os ZIPs e a tag **v5.12.4** do repositório de fonte conservam o snapshot do commit `f011bf8186f3a3cf748ea0a488e723b26df0b6c0`; a atualização deste registro não altera os pacotes nem acrescenta validação humana. Uma próxima mudança do aplicativo ou dos pacotes exige uma nova versão.


## Dock opcional 5.12.5 — 2026-10-14

A mudança elimina a fixação automática e conserva a política de agente na barra de menus. Um atalho já escolhido pela usuária permanece no caminho canônico; a ausência de atalho também permanece. O driver continua em 1.5, e as evidências históricas de áudio acima pertencem às versões indicadas.

Na validação local, 106 testes Swift e 47 testes Python passaram, incluindo as regressões da normalização do Dock. Os harnesses do driver passaram com ASan/UBSan/TSan e o autoteste do benchmark passou. O build universal foi conferido e o SelfInstaller concluiu a substituição completa do bundle canônico pela 5.12.5. O hash do executável instalado é igual ao candidato `3c7877837d51d1102841b6f82adc4eba63729442dfc2ce8cc68b0b6cfecf72dd`. Nove preferências conservaram os valores byte a byte, com voz atual +23/+43; o binário do driver 1.5 instalado permaneceu igual. Duas cópias antigas de desenvolvimento foram preservadas em backups ZIP privados e retiradas, e o instalador temporário se removeu após confirmar o destino.

Quatro aberturas reais com PIDs distintos (`84406`, `84538`, `84593`, `84624`) conservaram somente a instância canônica ativa, política accessory (valor 1) e registro único no LaunchServices. A sequência de itens persistentes próprios foi 0 → 0 → 1 → 0; os recentes ficaram em 0 em todas as execuções. Um helper nativo de `UserDefaults` preparou temporariamente o atalho para simular a escolha de fixá-lo, e um reinício completo o conservou. Após removê-lo, outro reinício respeitou a ausência. Os outros itens do Dock permaneceram preservados; não houve teste de arrastar o ícone no Finder.

A conferência final por acessibilidade e captura nativa mostrou painel **Ativo**, voz +23/+43, microfone do MacBook Pro, gate +6 dB, monitor desligado e início no login ativado. Na abertura final, **Iniciando** passou para **Ativo** após atualizar a captura. As nove preferências e o driver instalado permaneceram byte a byte iguais. Os dois ZIPs foram publicados e os downloads privado/público, incluindo uma conferência pública sem autenticação e `releases/latest`, passaram byte a byte. A assinatura Ed25519 foi validada. As árvores completas do app e do driver instalados coincidiram com ambos os ZIPs: arquivos, diretórios, links, permissões e conteúdo. A CI aprovou os quatro jobs ([run 38570203789](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38570203789)).

A publicação pública de 14/10/2026 às 10:15:56 BRT (13:15:56 UTC), e a privada às 10:15:54 BRT (13:15:54 UTC), usam o commit `36c4988f221877e0cc2c52fa8decb51ebcbfbb22`. O SHA-256 do ZIP público é `6fda832aedd07b180a13306be9abf3d621239381870dbbd295875284f4ae9a4b`. A release técnica `mixer-de-audio-macos@5.12.5` foi registrada e relida no Sentry, com o mesmo commit, data e link público. A credencial restrita a `project:releases` foi preservada na configuração privada a pedido da usuária; nenhuma credencial foi incluída na distribuição. O runtime do relay no Sites permanece na versão 3; as verificações HTTP 200/405 confirmaram a compatibilidade sem mudança do serviço.

A CI documental posterior teve três jobs macOS cancelados antes de executar passos por indisponibilidade de runners ARM. O workflow `f1382c8427cd7546c5108ec4d8cf283d76bd4589` passou a aceitar `macos-26-intel` apenas em execução manual, conservando `macos-latest` nos demais eventos. A execução manual Intel [38578342396](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38578342396), no commit `f1382c8427cd7546c5108ec4d8cf283d76bd4589`, concluiu com quatro jobs aprovados: relay, XcodeGen, fallback nativo e distribuição, incluindo testes Swift, ASan/UBSan/TSan e build universal dos pacotes. Esses testes em runner Intel e o build arm64 não constituem uso físico do app em ARM nem nova chamada.

Os manuais e a manutenção da CI em `main` recebem o acompanhamento posterior à publicação em commits separados. Os ZIPs, os manifestos e a tag `v5.12.5` do fonte conservam o snapshot `36c4988f221877e0cc2c52fa8decb51ebcbfbb22`; essa atualização não refaz os pacotes. Não atribuir à 5.12.5 resultados de chamada ou aprovação auditiva de versões anteriores.
