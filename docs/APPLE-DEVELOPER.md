# Apple Developer no Mixer de Áudio

**Referência conferida em 2026-11-02; estado da 5.12.12 em 2026-12-28.** A última versão notarizada é a 5.12.10.
Este documento registra decisões e evidências,
sem prometer ausência de vulnerabilidades. Revalidar requisitos antes de cada distribuição relevante.

## Estado atual — 5.12.12

- Pacote universal assinado com Developer ID da mesma equipe, Hardened Runtime e timestamp.
- **Não foi enviado à Apple para notarização.** Está publicado nos repositórios público e privado.
  O Gatekeeper responde `Unnotarized Developer ID`: um ZIP baixado pelo navegador é bloqueado na
  primeira abertura, e o [manual](../README.md#instalar) mostra como abrir.
- O atualizador do próprio app não exige notarização, mas confere se o pacote é da mesma equipe. Da 5.12.9
  à 5.12.11 ele recusava qualquer pacote, porque a regra chegava ao `codesign -R` sem o sinal `=`. Corrigido
  na 5.12.12; quem usa uma dessas versões faz a troca pelo ZIP uma última vez.
- Uma distribuição notarizada desta linha exige um número de versão novo: o publicador recusa
  trocar os arquivos de uma release já publicada.

## Última versão notarizada — 5.12.10

- Instalada pelo SelfInstaller em `/Applications/Mixer de Áudio.app`, com remoção da cópia
  externa e executável igual ao candidato notarizado. Developer ID em todas as arquiteturas,
  Hardened Runtime, timestamp, ticket e Gatekeeper foram conferidos novamente na instalação.
- A Apple aceitou a submissão `03b98f29-3b8d-4ef1-882f-dfba2595d1a8`; o pipeline terminou em
  `complete`, código zero. Registro privado: `.build/private/notarization/20261102T190017Z-yefj_jkm/`.
- O driver 1.6 instalado permaneceu byte idêntico. As preferências e o Dock foram
  preservados. Roteamento e loopback com dois leitores HAL passaram,
  com cinco etapas e zero lacunas de timestamp; isso não comprova chamadas reais.
- A captura nativa mostrou todo o painel e confirmou a preservação dos ajustes existentes.
  Diagnóstico nativo com zero falhas e zero reparos, sem
  envio ao suporte. Passaram 127 Swift, dez testes do relay e sanitizers; 171 casos Python foram
  verificados em execuções complementares, com o módulo 22/22 após ajustar o prazo de uma fixture.
  A comparação curta de CPU/RSS foi inconclusiva. Resultados e limites nas [notas 5.12.10](releases/5.12.10.md).
- O canal desta entrega é a distribuição direta. O estado de publicação e os downloads estão
  nas [releases oficiais](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases).
  App Store Connect e Xcode Cloud não foram ativados para esta distribuição.

## Validação anterior — 5.12.9

- A validação usou Xcode 27.2, `notarytool` e `stapler`, com identidade Developer ID válida.
- A 5.12.9 instalada é universal e passou nas verificações de Developer ID, Hardened Runtime
  e timestamp. App e driver têm identidade do publicador conferida em todas as arquiteturas;
  o snapshot autenticado foi validado fora do sandbox, com recusa de Team ID ou bundle ID incorretos.
- A submissão final à Apple retornou **Accepted** na consulta de 2026-11-02 às 17:57:04 UTC.
  O pipeline concluiu com código zero, ticket anexado/validado e Gatekeeper **Notarized Developer ID**.
- A instalação via SelfInstaller foi concluída em `/Applications/Mixer de Áudio.app`.
  O driver 1.6 migrou de ad-hoc para Developer ID da mesma equipe, sem mudança do código C.
  App e driver instalados correspondem ao manifesto; há uma instância e a cópia externa foi removida.
- As preferências existentes ficaram inalteradas, sem novas chaves; os backups foram conferidos
  e a instalação não criou atalho no Dock. A topologia de entrada única e saída de alimentação passou.
- O painel instalado foi conferido inteiro até o rodapé, sem rolagem; Voz/Microfone têm papel AX
  de botão, e o Guia real está legível no início e no fim. Sobre e demais cenários de QA ainda têm pendências.
- Não houve publicação da 5.12.9 no GitHub, cadastro do Mixer no App Store Connect ou ativação do Xcode Cloud.
  As releases anteriores conservam seus artefatos e evidências.

Segundo a [equipe DTS da Apple](https://developer.apple.com/forums/thread/840373), algumas submissões
exigem análise adicional e repetir a mesma submissão não traz benefício; essa orientação geral
não estabelece um prazo garantido para futuras submissões.

## Canal de distribuição

O caminho adequado à arquitetura atual é distribuição direta no macOS com **Developer ID
e notarização**. O Mixer instala um AudioServerPlugIn na HAL compartilhada do sistema.
A regra 2.4.5 da Mac App Store exige sandbox e um pacote autossuficiente, sem instalar código
ou recursos em locais compartilhados. A incompatibilidade com esse fluxo é uma inferência
técnica da arquitetura atual e dessa regra; não é uma decisão de revisão emitida pela Apple.
Uma eventual edição para a loja exige estudo próprio, preservando os requisitos de áudio.
Fonte: [App Review Guidelines, 2.4.5](https://developer.apple.com/app-store/review/guidelines/).

### Estudo da Mac App Store — paridade obrigatória

Uma eventual edição para a loja deve manter a distribuição **gratuita**, o funcionamento e a aparência.
O preço gratuito é permitido, mas não elimina os requisitos técnicos de distribuição.
Nenhum preço ou cadastro do Mixer foi salvo no App Store Connect durante este estudo.
Fonte: [definir o preço](https://developer.apple.com/help/app-store-connect/manage-app-pricing/set-a-price/).

A referência do estudo é a 5.12.9 então instalada e as evidências históricas identificadas por versão em
[Compatibilidade](COMPATIBILITY.md). Um gravador isolado ou efeito AUv3 para hosts não substitui
o microfone virtual usado por outros aplicativos. Não publicar uma variante reduzida como
equivalente. A limitação já observada nas chamadas do WhatsApp também não pode ser apresentada
como resolvida sem nova chamada real.

Foi criado um protótipo separado, sem modificar o app, driver ou preferências instalados.
Ele usa `AudioHardwareCreateProcessTap` e `AudioHardwareCreateAggregateDevice` para investigar
uma entrada pública sem instalar código na HAL compartilhada. A existência dessas APIs não
constitui garantia de aprovação na loja nem prova de transporte de áudio.
Fonte: [Core Audio taps](https://developer.apple.com/documentation/coreaudio/capturing-system-audio-with-core-audio-taps).

| Verificação isolada de 2026-11-02 | Resultado |
|---|---|
| App Sandbox ativo | Diretório de usuário resolvido no container; entitlements de sandbox e audio-input, sem rede. |
| Tap com lista vazia e `exclusive = false` | Criado e removido com status zero; nenhum processo selecionado. |
| Agregado público somente com tap | Criado com uma entrada e nenhuma saída, sem subdispositivo físico; removido com status zero. |
| Enumeração em processo independente | Um dispositivo encontrado tanto em Core Audio quanto em AVFoundation. |
| Entrada padrão do macOS | **Lacuna de paridade:** o protótipo informa `canBeDefaultInput = 0`; a propriedade é somente leitura. O driver instalado informa `1`. |
| Alterações nos padrões de entrada/saída | Nenhuma; valores antes/depois iguais. |
| Áudio real | **Não testado neste ensaio.** Nenhum IOProc foi iniciado, nenhum microfone foi capturado e nenhum som foi reproduzido. |

A enumeração não prova que chamadas receberão áudio nem que todos os consumidores aceitarão
o dispositivo. A inelegibilidade como entrada padrão pode impedir o fluxo de aplicativos que
seguem apenas o padrão do sistema. Não foi identificada uma chave pública documentada para
forçar essa elegibilidade no agregado composto somente por tap. Não incluir microfone físico
para contornar a limitação: isso pode expor a voz original e não demonstra equivalência.

O protótipo público não usa `kAudioAggregateDeviceTapAutoStartKey`: o SDK exige um agregado
privado para essa chave. Uma eventual prova de PCM deve selecionar apenas o próprio processo,
gerar sinal sintético controlado e verificar o silenciamento antes de emitir sinal. Não usar
captura global de áudio de terceiros como substituto do transporte.

Evidências locais ignoradas pelo Git: `.build/private/app-store-readiness/`, especialmente
`StoreAudioCapabilityProbe.m`, `sandbox-public-visibility.log` e `external-observer.json`.
Referência do dispositivo atual: `.build/private/review-2026-11-02/installed-routing.log`.

O ensaio seguinte, `pcm/StorePCMProbe.m --run-silent-capability-probe`, confirmou a lacuna
**também durante IO ativo** no macOS 27.0.1 (26A434), compilado com SDK 27.2. A saída AUHAL
gerou somente zeros; o tap foi restrito ao próprio processo, com `CATapMuted`, sem restauração
por bundle ID. O agregado público tinha uma entrada, nenhuma saída e nenhum subdispositivo.
Cinco callbacks de leitura ocorreram; `canBeDefaultInput` continuou `0` e somente leitura,
com dispositivo vivo e não oculto. Nenhum frame de tom foi gerado ou microfone físico habilitado.
O ensaio terminou com código zero e confirmou dispositivos, taps e três defaults iguais ao
estado anterior. A geração de tom/medição PCM **não foi executada**: não resolveria sozinha
a perda da entrada padrão.

Duas tentativas silenciosas anteriores pararam antes de iniciar o leitor: o sistema preencheu
automaticamente `bundleIDs` com a identidade do próprio processo, embora a restauração estivesse
desligada. A validação foi ajustada para aceitar somente essa identidade exata, conferida tanto
no processo Core Audio quanto no bundle em execução, conservando o allow-list pelo AudioObjectID.
As duas tentativas geraram zero frames de tom e limparam seu tap; não foram resultados positivos
de transporte. O log final é `pcm/silent-capability-final.log`; o código e a assinatura foram
recompilados/verificados sem avisos após o ajuste.

Não há solução documentada comprovada para essa lacuna no estudo atual. A investigação local
e o requisito de preservar todas as funções permanecem; a versão instalada não foi substituída.

Antes de considerar uma edição para a loja equivalente, comprovar:

- a mesma transformação de altura/timbre, gate, presets, ganhos e controles; preservar o DSP,
  com comparação bit a bit quando aplicável e aprovação auditiva da usuária para mudança no som;
- recepção da voz alterada pelos consumidores previamente validados, inclusive seleção como
  entrada padrão, leitores simultâneos, mute e ausência de vazamento da voz original;
- latência, estabilidade, recuperação após suspensão/troca de dispositivos e funcionamento
  com os dispositivos e versões de macOS suportados;
- painel aprovado, preferências existentes, monitor com proteção contra microfonia,
  calibração, importação/exportação, início no login e acessibilidade;
- execução sem HAL externa, elevação administrativa ou atualizador próprio; diagnóstico e
  exportação compatíveis com o container e painéis de arquivo do macOS;
- declarações de privacidade fiéis, política pública e metadados correspondentes ao produto
  efetivamente testado. Só então preparar assinatura/provisionamento da loja e submissão.

AudioDriverKit não oferece uma substituição documentada para este dispositivo puramente
virtual: a Apple limita a distribuição dessa solução a hardware real. A API
`AudioServerPlugInRegisterMediaDeviceExtension` do SDK consultado é indisponível no macOS
e não resolve este caso. Nenhuma dessas rotas foi adotada.
Fontes: [criar um driver de áudio](https://developer.apple.com/documentation/audiodriverkit/creating-an-audio-device-driver)
e [AudioDriverKit, WWDC21](https://developer.apple.com/videos/play/wwdc2021/10190/).

Notarização é uma verificação automatizada do software e da assinatura. Ela não equivale
a App Review, auditoria completa de segurança ou garantia de compatibilidade com chamadas.
Fonte: [Notarizing macOS software before distribution](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution).

| Material | Identidade apropriada |
|---|---|
| App, plug-in e demais executáveis distribuídos diretamente | Developer ID Application |
| Instalador `.pkg`, caso seja adotado | Developer ID Installer, além da assinatura do código contido |
| Execução durante desenvolvimento | Apple Development, conforme o destino e as capacidades |
| Distribuição pela App Store/TestFlight | Identidade e provisionamento próprios desse canal |

Um ZIP não é assinado com Developer ID Installer. A assinatura Ed25519 do ZIP usada pelo
updater é uma proteção distinta e continua necessária ao contrato atual de atualização.
Referências: [tipos de certificados](https://developer.apple.com/help/account/certificates/certificates-overview)
e [Developer ID](https://developer.apple.com/developer-id/).

## Assinatura, permissões e instalação

Assinar todo código distribuído, conferindo componentes internos antes do bundle externo,
timestamp seguro, identidade real e Hardened Runtime nos executáveis aplicáveis.
Usar somente os entitlements necessários; não habilitar exceções amplas para fazer um build passar.
O arquivo `tools/MixerDeAudio.entitlements` declara atualmente apenas `audio-input`.
A permissão de microfone deve continuar contextual e com explicação clara para a pessoa.
Não distribuir `get-task-allow`; conferir a assinatura efetiva do produto, não só a configuração.
Fonte: [problemas e requisitos de notarização](https://developer.apple.com/documentation/security/resolving-common-notarization-issues).

O pipeline existente distingue `adhoc`, `developer-id` e `notarized`.
`MIXER_DEVELOPER_ID` seleciona uma identidade real; `MIXER_NOTARY_PROFILE` referencia
credenciais protegidas do notarytool. Não gravar senhas, chaves ou tokens em fonte, logs ou pacotes.
Assinatura, autorização administrativa e integridade do conteúdo são verificações distintas:
validar os bundles e revalidar após esperas antes de uma troca privilegiada.
Preservar a identidade do código em execução, os backups e o rollback descritos em
[AGENTS — repositório privado](https://github.com/indyhttps/MixerDeAudio-macOS/blob/main/AGENTS.md) e no [guia de desenvolvimento](DEVELOPMENT.md).

A entrega só pode ser chamada de notarizada após resposta aceita, ticket anexado quando
aplicável e validação do artefato final. Um ZIP pode ser enviado, mas não recebe staple diretamente;
anexar o ticket ao produto suportado antes de recriar o ZIP. Validar Gatekeeper e instalação
com a quarentena normal de um download; remover quarentena não comprova essa experiência.
Fonte: [fluxos personalizados de notarização](https://developer.apple.com/documentation/security/customizing-the-notarization-workflow).

## Xcode Cloud

Xcode Cloud suporta assinatura Developer ID e uma pós-ação **Notarize** para apps macOS.
Não depende de publicação na App Store para oferecer notarização. A assinatura do programa
inclui atualmente 25 horas de computação mensais; medir uso antes de contratar capacidade extra.
Fontes: [workflow de distribuição](https://developer.apple.com/documentation/xcode/creating-a-workflow-that-builds-your-app-for-distribution)
e [Xcode Cloud](https://developer.apple.com/xcode-cloud/).

O primeiro workflow é configurado no Xcode e requer projeto/workspace persistente,
scheme compartilhado com Archive, assinatura automática, bundle ID e Git remoto acessível.
O acesso ao repositório e às dependências privadas deve ser concedido pelo fluxo do provedor.
Apps precisam de registro no App Store Connect; esse registro não publica o aplicativo.
O projeto opcional gerado do Mixer precisa ser adaptado e validado para esses requisitos.
Fontes: [preparação](https://developer.apple.com/documentation/xcode/setting-up-your-project-to-use-xcode-cloud)
e [primeiro workflow](https://developer.apple.com/documentation/xcode/configuring-your-first-xcode-cloud-workflow).

Uma identidade gerenciada na nuvem não fica no Keychain do executor disponível a qualquer
chamada de `codesign`. Portanto, assinatura do driver, scripts e empacotamento próprios exigem
validação específica; não presumir que o workflow nativo reproduz `release.sh` integralmente.
Targets Aggregate/External Build podem gerar Generic Xcode Archive, inadequado ao fluxo
nativo de notarização. Conferir um archive real do app e todos os componentes distribuídos.
Fontes: [Apple DTS sobre assinatura na nuvem](https://developer.apple.com/forums/thread/799215)
e [requisitos de archive](https://developer.apple.com/documentation/security/resolving-common-notarization-issues).

## Proposta de cadastro no App Store Connect

O registro interno faz sentido junto da configuração do primeiro workflow do Xcode Cloud.
Ele começa em **Prepare for Submission** e não publica o app. Esta é uma proposta local;
nome e Bundle ID ainda precisam de disponibilidade/vínculo conferidos na equipe correta.

| Campo | Proposta |
|---|---|
| Plataforma | macOS |
| Nome | Mixer de Áudio |
| Idioma principal | Português (Brasil) |
| Bundle ID explícito | `com.local.mixerdeaudio`, preservando o identificador do projeto |
| SKU interno | `mixerdeaudio-macos`, sem número de versão |
| Acesso | Limitado às pessoas necessárias da equipe |

Nome aceita 2–30 caracteres. O SKU é imutável após criar o registro; o Bundle ID fica imutável
após o primeiro upload. Remover o registro não libera o SKU e, se houve upload, não libera o
Bundle ID para outro registro. Conferir acordos e papéis de acesso antes do cadastro.
Fontes: [novo app](https://developer.apple.com/help/app-store-connect/create-an-app-record/add-a-new-app/),
[campos](https://developer.apple.com/help/app-store-connect/reference/app-information/app-information/)
e [remoção](https://developer.apple.com/help/app-store-connect/create-an-app-record/remove-an-app/).

O App ID explícito deve coincidir com o identificador do projeto; possuir certificado Developer ID
não confirma que esse identificador está registrado na equipe. Preservá-lo evita uma migração
sem necessidade demonstrada, mas não torna o pacote atual elegível para a loja: o limite da HAL
compartilhada descrito acima continua aplicável. O `project.yml` declara assinatura automática;
seu script do driver e o archive precisam de validação própria no Cloud.
Fonte: [registro de App ID](https://developer.apple.com/help/account/identifiers/register-an-app-id/).

## Privacidade, design e qualidade

Mapear microfone, diagnósticos, telemetria, suporte e SDKs terceiros pelo comportamento real.
Explicar coleta, destino e consentimento; conservar processamento de voz local e minimizar dados.
Na App Store, as declarações precisam cobrir também parceiros e SDKs; a definição de coleta
considera o acesso a dados transmitidos para fora do dispositivo além do atendimento em tempo real.
Fonte: [App Privacy Details](https://developer.apple.com/app-store/app-privacy-details/).

A revisão do fonte atual encontrou telemetria de erros ligada por padrão em `Settings.swift`
e envio de diagnóstico mediante ação no suporte. O processamento local da voz não autoriza
declarar que o aplicativo não coleta nenhum dado. O identificador aleatório persistente do
relatório permite correlacionar relatórios da mesma instalação. A 5.12.10 instalada corrige a
descrição em `DiagnosticsService.swift`, retirando a afirmação “não identifica você nem o Mac”, e
explica os dados técnicos enviados ao Sentry em Preferências, sem gravações de voz. As regressões
isoladas de geração e preferência passaram; o diagnóstico instalado mostrou os novos textos.
A ativação/desativação foi testada em harness isolado, sem envio de teste ao Sentry ou teste
nativo do toggle de Preferências.
Revisar também os nomes de dispositivos e demais dados técnicos,
destinos, retenção, exclusão e o comportamento real dos serviços; não presumir anonimização
completa ou uma exceção automática à declaração de privacidade por se tratar de suporte.

`PrivacyInfo.xcprivacy`, quando necessário, deve ter conteúdo válido e corresponder ao uso real;
no macOS fica em `Contents/Resources/`. A documentação de required-reason APIs enumera
iOS, iPadOS, tvOS, visionOS e watchOS: não generalizar essa obrigação específica ao macOS.
Conferir separadamente SDKs sujeitos a manifesto e assinatura, plataforma e canal de distribuição.
Fontes: [manifestos](https://developer.apple.com/documentation/bundleresources/privacy-manifest-files)
e [required-reason APIs](https://developer.apple.com/documentation/bundleresources/describing-use-of-required-reason-api).

Preservar a composição já aprovada do Mixer usando as [HIG do macOS](https://developer.apple.com/design/human-interface-guidelines/designing-for-macos)
como referência. Conferir no app instalado: janela inteira, Retina, temas, teclado, VoiceOver,
contraste, transparência reduzida, valores longos, menus e erros. O Accessibility Inspector
complementa a inspeção; não substitui o uso real. Medir CPU, memória e energia com Instruments,
comparando antes/depois sem alterar a voz calibrada ou criar consultas fora de uso.
Fontes: [Accessibility Inspector](https://developer.apple.com/documentation/accessibility/accessibility-inspector)
e [desempenho e métricas](https://developer.apple.com/documentation/xcode/performance-and-metrics).

## Recursos a adotar conforme a necessidade

TestFlight é pertinente a testes de apps compatíveis com esse canal;
builds duram até 90 dias e a primeira beta externa exige revisão. Não estender essa adequação
automaticamente ao Mixer com instalador HAL. CloudKit, Push, StoreKit, Sign in with Apple,
App Groups e extensões só devem ser habilitados para funções concretas e compatíveis.
Fontes: [TestFlight](https://developer.apple.com/help/app-store-connect/test-a-beta-version/testflight-overview/)
e [capacidades macOS](https://developer.apple.com/help/account/reference/supported-capabilities-macos).

O titular deve conferir equipe, renovação e acordos aplicáveis. Usar acessos com os papéis
necessários, sem compartilhar a conta ou exportar credenciais para documentação.
Fontes: [papéis e acesso](https://developer.apple.com/help/account/access/roles)
e [proteção dos certificados](https://developer.apple.com/help/account/certificates/certificates-overview).

## Próximas verificações

1. Completar o QA pendente: janela Sobre, VoiceOver completo, tema claro, redimensionamento,
   múltiplos monitores, áudio/chamadas reais e medições de desempenho; registrar os limites físicos.
2. Resolver a lacuna de entrada padrão e comprovar o transporte de áudio da alternativa para
   a loja. Se não conservar os cenários existentes, não substituir o app instalado nem submeter
   essa variante como equivalente.
3. Conferir política pública, dados técnicos, retenção e exclusão nos serviços antes de finalizar
   os metadados de privacidade de uma edição para a loja. O pacote local notarizado da 5.12.10 já
   existe; suas melhorias de texto não substituem essa conferência, e esse pacote não equivale
   a um produto pronto para a Mac App Store.
4. Preparar e validar projeto/archive/scripts para o Xcode Cloud antes de ativar o workflow;
   manter a distribuição gratuita e conferir requisitos e estado real da conta.

Na validação histórica da 5.12.9, passaram 121 testes Swift, 150 Python na suíte completa e mais 11 de DriverTrust
mais 3 de publicador em todas as arquiteturas, executados separadamente: 164 casos Python
verificados, sem uma execução única de 164. Também passaram 10 testes do relay e ASan/UBSan/TSan.
As [notas 5.12.9](releases/5.12.9.md) reúnem esses resultados e as evidências de instalação/notarização.

O primeiro build Cloud e a compatibilidade física de chamadas ainda não foram comprovados.
Notarização não equivale a App Review nem a garantia de funcionamento em todos os aplicativos.
As evidências anteriores permanecem vinculadas às versões de [Compatibilidade](COMPATIBILITY.md).
