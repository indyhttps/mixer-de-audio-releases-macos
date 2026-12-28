# Mapa do projeto

**Versão deste manual:** 5.12.12 · **Última publicação pública:** 5.12.12 · **Driver:** 1.6 · **Mínimo:** macOS 15

Este mapa reúne os caminhos para usar, desenvolver, verificar e distribuir o Mixer de Áudio. A **5.12.12** traz o ícone novo, corrige a atualização pelo próprio app e retira o endereço IP e a cidade do registro de erros. O processamento de voz, os presets, o driver 1.6 e o visual aprovado foram preservados, e o microfone continua ligado somente durante o uso, como na 5.12.11. Suas [notas](releases/5.12.12.md) reúnem as evidências e o QA restante. Os downloads para todos ficam nas [releases oficiais](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases), com a 5.12.12 como a mais recente; versões anteriores conservam seus artefatos e evidências próprios.

## Por onde começar

| Quero… | Abrir |
|---|---|
| Instalar ou usar o aplicativo | [Manual de uso](../README.md) |
| Conhecer o propósito e a apresentação do app | [Sua voz, do seu jeito](APRESENTACAO.md) |
| Configurar microfone e chamada | [Configurar a chamada](../README.md#configurar-a-chamada) |
| Fixar ou retirar o aplicativo do Dock | [Usar o Dock](../README.md#usar-o-dock) |
| Saber quando o microfone fica ligado | [Quando o microfone fica ligado](../README.md#quando-o-microfone-fica-ligado) |
| Ajustar gate, canal e monitor | [Gate, canal e monitor](../README.md#gate-canal-e-monitor) |
| Guardar presets e configuração | [Presets, backup e atraso](../README.md#presets-backup-e-atraso) |
| Resolver falta de som | [Roteiro de diagnóstico](../README.md#quando-falta-som) |
| Entender o código e compilar | [Guia de desenvolvimento](DEVELOPMENT.md) |
| Preparar assinatura Apple, notarização e Xcode Cloud | [Apple Developer no Mixer](APPLE-DEVELOPER.md) |
| Conferir cenários testados e pendentes | [Compatibilidade](COMPATIBILITY.md) |
| Conferir a versão atual | [Notas 5.12.12](releases/5.12.12.md) |
| Baixar a versão atual | [Release 5.12.12](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases/tag/v5.12.12) |
| Baixar o pacote com o código-fonte, com acesso ao repositório privado | [Release privada 5.12.12](https://github.com/indyhttps/MixerDeAudio-macOS/releases/tag/v5.12.12) |
| Consultar a publicação anterior | [Notas 5.12.11](releases/5.12.11.md) |
| Consultar a última versão notarizada | [Notas 5.12.10](releases/5.12.10.md) |
| Consultar decisões e versões anteriores | [Histórico](CHANGELOG.md) |

## Pastas e arquivos principais

Os caminhos de fonte e ferramentas abaixo pertencem ao [repositório privado](https://github.com/indyhttps/MixerDeAudio-macOS). O pacote público contém o aplicativo, o driver, o desinstalador e os manuais; não inclui código-fonte ou configuração privada de publicação.

| Caminho | Conteúdo e finalidade |
|---|---|
| `Sources/MixerDeAudio/` | Aplicativo, interface, captura, roteamento, instalação, atualização e diagnóstico |
| `Sources/MixerCore/` | Regras reutilizáveis e testáveis, buffers, configuração e verificações de atualização |
| `Vendor/MixerDsp/` | Motor WSOLA em C++, compartilhado com o projeto Windows |
| `Vendor/MixerDeAudioDriver-src/` | Fonte C e metadados do driver virtual |
| `Vendor/MixerDeAudioDriver.driver/` | Snapshot assinado do driver 1.5 para recuperação; builds novos compilam a fonte |
| `Vendor/instalar-driver.command` | Instalação independente do driver com validação e rollback |
| `Services/SupportRelay/` | Serviço separado que encaminha o relatório de suporte revisado |
| `Tests/` | Regressões Swift, harnesses do driver e testes da distribuição |
| `tools/` | Versão, compilação, assinatura, manifestos e instrumentos de diagnóstico |
| `Resources/` | Desenho do ícone (`AppIcon.icon`) e os arquivos gerados dele: catálogo `Assets.car`, ICNS e PNG |
| `docs/` | Este mapa, desenvolvimento, compatibilidade, histórico e notas de cada release |
| `.github/workflows/testes.yml` | CI de regressões, projeto Xcode, distribuição universal e fallback de toolchain |
| `Package.swift` | Alvos SwiftPM do app, MixerCore, DSP e testes |
| `project.yml` | Configuração do projeto opcional gerado pelo XcodeGen |
| `VERSION` | Versão autoritativa; `Info.plist` e `Version.xcconfig` recebem os valores por sincronização |
| `Info.plist` | Identidade, versão, mínimo macOS e metadados do aplicativo |
| `.gitignore` | Exclusões de caches, produtos gerados e projeto Xcode gerado |
| `AGENTS.md` e `REVISAO-CETICA.md` | Regras operacionais e registros de revisão no repositório privado |
| `.build/` | Produtos locais, ferramentas, artefatos de release e dados privados de manutenção; ver a distinção abaixo |

### Código do aplicativo

| Responsabilidade | Arquivos em `Sources/MixerDeAudio/` |
|---|---|
| Início e coordenação | `main.swift`, `AppDelegate.swift`, `MixerDeAudioController.swift`, `ControlWindow.swift` |
| Instalação, remoção e registro no macOS | `Bootstrap.swift`, `AuthorizedInstallation.swift`, `AuthorizedRemoval.swift`, `InstalledApplicationRegistration.swift` |
| Painel e componentes visuais | `ContentView.swift`, `CCComponents.swift`, `DesignTokens.swift` |
| Janelas auxiliares | `PreferencesView.swift`, `PresetsView.swift`, `GuideView.swift`, `DiagnosticsView.swift` |
| Captura e caminho de áudio | `CaptureUnit.swift`, `AudioGraph.swift`, `AudioDeviceMonitor.swift`, `FormantPitchAU.swift` |
| Preferências, preset e ações de configuração | `Settings.swift`, `Config.swift`, `ConfigurationUIActions.swift` |
| Diagnóstico, atualização e telemetria | `DiagnosticsService.swift`, `AutoUpdater.swift`, `Telemetria.swift` |

`FormantPitchAU.swift` conserva também o motor legado desconectado para A/B e reversão. O preset macOS vem de `Config.swift`; valores históricos de outro produto não devem substituir esse preset durante uma limpeza.

### Regras do MixerCore

| Responsabilidade | Arquivos em `Sources/MixerCore/` |
|---|---|
| Buffers, saúde e atraso | `AudioRingBuffer.swift`, `AudioReliability.swift`, `AudioLatencyMeasurement.swift` |
| Gate e proteção de monitor | `NoiseGate.swift`, `MonitorGuard.swift` |
| Estado de transmissão e demanda dos medidores | `MixerPresentationState.swift` |
| Quando o microfone real precisa estar ligado | `MicrophoneDemand.swift` |
| Presets e configuração portátil | `UserPreset.swift`, `ConfigurationArchive.swift` |
| Identidade e troca de bundles | `ApplicationIdentity.swift`, `VerifiedBundleReplacement.swift` |
| Atualização verificada | `UpdateGuards.swift`, `UpdatePipeline.swift`, `ReleaseSignatureVerifier.swift` |
| Privacidade e desafio de suporte | `PrivacyRedactor.swift`, `SupportChallenge.swift` |

### Serviço de suporte

| Caminho em `Services/SupportRelay/` | Finalidade |
|---|---|
| `worker/index.js` | Rotas de desafio e envio, validações e limites |
| `db/schema.ts`, `drizzle.config.ts`, `drizzle/` | Schema e migrações SQLite; migrações aplicadas são preservadas |
| `tests/relay.test.mjs` | Regressões com SQLite em memória e transporte simulado |
| `scripts/build.sh`, `scripts/validate-artifact.mjs` | Preparo e conferência do artefato ESM |
| `package.json`, `pnpm-lock.yaml`, `pnpm-workspace.yaml` | Comandos, dependências fixadas e configuração do pnpm |
| `.openai/hosting.json` | Identidade da hospedagem e vínculo do banco |
| `.gitignore` | Exclusão de dependências, produtos e configuração local privada |

O [manual do relay — privado](https://github.com/indyhttps/MixerDeAudio-macOS/blob/main/Services/SupportRelay/README.md) está disponível no fonte privado. Publicar o aplicativo não republica automaticamente o serviço. Os segredos são configurados na hospedagem e não acompanham os pacotes.

## Comandos e ferramentas

Execute os comandos a partir da raiz do código-fonte. O [guia de desenvolvimento](DEVELOPMENT.md#compilar-e-testar) registra o ambiente, as opções e os limites de cada verificação.

| Quero… | Comando ou arquivo |
|---|---|
| Conferir metadados | `python3 tools/version.py check` |
| Atualizar os metadados após editar VERSION | `python3 tools/version.py sync` |
| Rodar regressões Swift | `./test.sh` |
| Rodar harnesses do driver e sanitizers | `bash Tests/Driver/test.sh` |
| Rodar testes de manifesto, instalação e publicação | `python3 -m unittest discover -s Tests/Release -p 'test_*.py'` |
| Compilar app e driver universais | `./build.sh` |
| Preparar e validar os dois ZIPs | `./release.sh` |
| Conferir o plano de publicação, após preparar pacotes válidos | `./publicar.sh docs/releases/<versão>.md --dry-run` |
| Publicar uma versão nos dois repositórios, somente após validação e autorização; notarização só a pedido da usuária | `./publicar.sh docs/releases/<versão>.md` |
| Remover a própria instalação | `Desinstalar Mixer de Áudio.command` ou a opção Desinstalar no app |

| Ferramentas em `tools/` | Responsabilidade |
|---|---|
| `toolchain.sh` | Seleção do compilador, backend SwiftPM e caminhos de caches |
| `build-driver.sh` | Build universal do driver a partir do C |
| `build-icon.sh` | Gera de novo o ícone depois de editar `Resources/AppIcon.icon`; precisa do Xcode |
| `check-bundle.py` | Estrutura, identidade, arquitetura, mínimo macOS e selos do bundle |
| `release_manifest.py`, `publish_release.py` | Vínculo de fonte/commit/binários/ZIPs e publicação retomável |
| `sign-release.swift` | Assinatura Ed25519 do ZIP público |
| `notarize.sh`, `MixerDeAudio.entitlements` | Assinatura Apple e notarização com identidade/perfil protegidos; evidências e validação do produto final |
| `MixerDsp.modulemap` | Integração do módulo DSP no projeto Xcode |
| `check-installed-routing.swift` | Leitura da topologia real do driver instalado |
| `test-installed-loopback.c`, `benchmark-installed-loopback.c` | Testes sintéticos do transporte; requisitos e modos estão no guia de desenvolvimento |

Os testes sintéticos de áudio exigem as condições documentadas e não substituem uma chamada real nem a aprovação auditiva da usuária.

## Produtos locais e dados privados

`.build/` é ignorado pelo Git, mas reúne categorias diferentes. Uma limpeza deve distinguir produtos que podem ser recompostos dos dados necessários para publicação e recuperação.

| Categoria | Tratamento |
|---|---|
| Produtos SwiftPM, intermediários, caches e logs temporários | Podem ser recompostos pelos scripts a partir da mesma fonte |
| `.build/distribution/` | Saída local do build do aplicativo; o app em uso tem o caminho canônico `/Applications/Mixer de Áudio.app` |
| `.build/releases/` | ZIPs, assinaturas e manifestos validados; preservar as releases anteriores |
| `.build/tooling/` | Ferramentas locais e helpers; preservar executáveis ainda usados pela autenticação/publicação |
| `.build/private/` | Credenciais, configuração privada e registros de manutenção; preservar acesso restrito e manter fora dos pacotes |
| `.build/private/install-backup/` | Backups de instalação e preferências para recuperação; preservar durante atualização e limpeza |
| `Services/SupportRelay/node_modules/`, `dist/` | Dependências e produtos gerados do relay; reconstruíveis sem alterar fonte ou migrações |

Nenhum segredo, chave privada, relatório pessoal ou backup privado deve ser copiado para os repositórios públicos ou ZIPs de distribuição.

## Distribuição e conectores

A **5.12.12** está publicada para todos no [repositório público](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases/tag/v5.12.12) e, com o código-fonte, no [repositório privado](https://github.com/indyhttps/MixerDeAudio-macOS/releases/tag/v5.12.12). O app e o driver são os mesmos nos dois pacotes, com assinatura Developer ID e **sem notarização da Apple**. As verificações ficam nas [notas 5.12.12](releases/5.12.12.md). A [5.12.11](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases/tag/v5.12.11), publicada no mesmo dia, continua disponível com seus próprios arquivos e [notas](releases/5.12.11.md).

**5.12.10, última versão notarizada:** build universal, Developer ID, Hardened Runtime, timestamp, ticket e Gatekeeper conferidos. Passaram 127 Swift, dez testes do relay e sanitizers do driver. Os 171 casos Python foram verificados em execuções complementares: 170 aprovados na suíte completa e módulo 22/22 após corrigir apenas o prazo insuficiente de uma fixture; não houve execução única com os 171 aprovados. O app instalado corresponde ao candidato, e o driver 1.6 instalado permaneceu byte idêntico. As nove preferências e o Dock inteiro ficaram inalterados, com zero itens do Mixer. Roteamento e loopback básico passaram, incluindo dois leitores HAL e zero lacunas de timestamp. A captura nativa confirmou o painel completo; o diagnóstico terminou com zero falhas e zero reparos, sem envio ao suporte. A comparação curta de CPU/RSS foi inconclusiva. Os resultados e limites ficam nas [notas 5.12.10](releases/5.12.10.md). Os resultados históricos abaixo pertencem às versões indicadas.

A **5.12.8** foi publicada e instalada com aparência constante, escala por monitor e proteção dos instaladores. Passaram 121 testes Swift, 79 Python, 10 do relay, sanitizers e os quatro jobs da [CI 38646688474](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38646688474). Dez checks da instalação e 20 do download público passaram, com Ed25519, app/HAL iguais aos ZIPs e nove preferências/Dock preservados. O fonte dos pacotes é `25e08b6f0714ae831c0f8672fd324b4e89600684`; tags e assets da 5.12.7 foram preservados. As ferramentas do suporte tiveram três alertas corrigidos e pnpm audit sem vulnerabilidades conhecidas. Os resultados e limites estão nas [notas 5.12.8](releases/5.12.8.md); os manifestos e ZIPs conservam o fonte de sua criação.

A **5.12.7** tem pacotes validados a partir do fonte `5b631f66ffb987505b07b0d8150f676ed4037521`, reinstalação limpa conferida e assinatura Ed25519 do ZIP público. Nove preferências foram recuperadas de um backup anterior validado; o Dock permaneceu idêntico antes e depois da reinstalação, sem atalho próprio do Mixer. A [CI 38609884214](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38609884214) terminou sem executar os quatro jobs por restrição de execução no GitHub Actions; isso não substitui nem invalida os resultados locais. Os dois pacotes foram publicados e conferidos; o download público sem credenciais e Ed25519 passaram, e as árvores de app/driver instalados coincidem com o ZIP baixado. A auditoria posterior aprovou os oito checks de artefatos/instalação. Na comparação histórica, 8/10: duas chaves do gate diferiam do backup recuperado anteriormente, além da diferença preexistente do Dock. Preferências e Dock completos permaneceram iguais durante a auditoria, sem atribuição de autoria às diferenças. Os registros anteriores abaixo continuam associados à versão indicada.

| Destino | O que fica nele |
|---|---|
| [GitHub privado](https://github.com/indyhttps/MixerDeAudio-macOS) | Fonte, documentação técnica, testes, commit/tag e ZIP completo `Mixer-de-Audio-v5.12.12.zip` |
| [GitHub público](https://github.com/indyhttps/mixer-de-audio-releases-macos) | README de downloads, manuais e releases de `mixer-de-audio-macos.zip` com assinatura `.sig` |
| Sites | Relay versão 4. **Fora do ar em 28/12/2026:** o endereço usado pelo app responde HTTP 404 (`Site not found`), e o envio de relatórios ao suporte fica indisponível. Última conferência com HTTP 200 e `ready: true`: 14/10/2026 |
| [Notion](https://app.notion.com/p/39fb69db4e188113a17ce909f6718720) | Registro do projeto, com histórico e demais projetos preservados; 5.12.12 com estado, evidências e limites da entrega |
| Sentry | Uma release por versão publicada, com o commit, a data e o link. A credencial do projeto só grava releases; os erros são lidos pelo conector do Sentry. Da 5.12.12 em diante, os eventos ficam sem o endereço IP e sem a cidade |

A entrega 5.12.6 tem 113 testes Swift, 60 testes Python e 10 testes do relay aprovados, além dos harnesses do driver e benchmark arm64. O build universal e a instalação via SelfInstaller do desenho final foram confirmados. O painel de 795 pt apareceu inteiro, com Entrada e gate no mesmo slider, seletor integrado, tiles centralizados e rodapé de ícones com ajuda/AX. O teste do gate 6 → 7 refletiu −36 → −35 dB e terminou restaurado em +6; os nove ajustes e o Dock foram preservados. A entrada estava em silêncio (−90 dB), sem comprovar movimento do medidor com voz ou uso real do VoiceOver. O diagnóstico anterior registrou zero falhas e zero reparos. Os dois pacotes foram publicados, com downloads e `releases/latest` conferidos. O ZIP público e sua assinatura foram baixados sem credenciais; hashes, bytes e Ed25519 passaram. O app e o driver instalados coincidem com o ZIP público baixado e com o ZIP privado validado. Os quatro jobs da [CI 38599070069](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38599070069) passaram no fonte `9fa15f75e2ca3d293d2e8edfdddcb835256dbfc1`. ZIPs, manifestos e tag do fonte conservam esse commit; a tag pública conserva `d904eba6a386f5347cb159d61f52609ac6edefc9`, e o registro editorial final fica em `main`. O relay Sites v4 foi publicado de forma independente.

A tag, a versão e o commit da entrega devem corresponder aos manifestos e pacotes. A 5.12.5 usa notas e artefatos próprios. Os testes, o build universal, a instalação limpa e quatro aberturas reais estão registrados. Os dois pacotes foram publicados e seus downloads e `releases/latest` conferidos; a assinatura Ed25519 passou. A CI aprovou os quatro jobs ([run 38570203789](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38570203789)). Os manifestos, os ZIPs e a tag `v5.12.5` do fonte permanecem no commit `36c4988f221877e0cc2c52fa8decb51ebcbfbb22`; os manuais atuais e a manutenção posterior da CI registram o acompanhamento em commits separados, sem alterar esses artefatos. O seletor manual de runner do commit `f1382c8427cd7546c5108ec4d8cf283d76bd4589` permite `macos-26-intel` diante da indisponibilidade de ARM, mantendo `macos-latest` para pushes e pull requests; a execução manual Intel [38578342396](https://github.com/indyhttps/MixerDeAudio-macOS/actions/runs/38578342396) concluiu com quatro jobs aprovados, incluindo testes Swift, sanitizers e build universal da distribuição. Na 5.12.4, os ZIPs e a tag de fonte conservam o snapshot do commit `f011bf8186f3a3cf748ea0a488e723b26df0b6c0`. A documentação em `main` e os manuais públicos foram atualizados após publicar para registrar os resultados finais daquela versão; esse registro não refaz os pacotes. Uma mudança do aplicativo ou dos pacotes publicados exige uma nova versão. O README e as notas públicas usam somente resultados já conferidos. Credenciais dos conectores ficam na configuração privada; não pertencem ao fonte distribuído.

## Documentação e histórico

| Documento | Para que consultar |
|---|---|
| [README](../README.md) | Instalação, uso, calibração, presets, diagnóstico e desinstalação |
| [DEVELOPMENT](DEVELOPMENT.md) | Arquitetura, build, testes, publicação, instalação e regras de mudança |
| [APPLE-DEVELOPER](APPLE-DEVELOPER.md) | Assinatura, notarização, Xcode Cloud, políticas e preparação aplicáveis |
| [COMPATIBILITY](COMPATIBILITY.md) | Evidências de campo, cenários pendentes e roteiro de verificação |
| [CHANGELOG](CHANGELOG.md) | Histórico completo do projeto |
| [IMPROVEMENTS-5.11.0](IMPROVEMENTS-5.11.0.md) | Registro das melhorias daquela versão |
| [AGENTS — privado](https://github.com/indyhttps/MixerDeAudio-macOS/blob/main/AGENTS.md) | Regras do projeto e cuidados operacionais |
| [REVISAO-CETICA — privado](https://github.com/indyhttps/MixerDeAudio-macOS/blob/main/REVISAO-CETICA.md) | Resultados, decisões e limites das revisões |

| Release | Assunto |
|---|---|
| [5.12.12 — atual](releases/5.12.12.md) | Ícone novo, atualização pelo app corrigida e registro de erros sem IP e cidade |
| [5.12.11](releases/5.12.11.md) | Microfone ligado somente durante o uso; painel **Em espera** |
| [5.12.10 — última notarizada](releases/5.12.10.md) | Diagnóstico sem consulta adicional, privacidade clara e ativação imediata da telemetria; notarizada |
| [5.12.9 — local anterior](releases/5.12.9.md) | Instalação/remoção protegidas, menor atividade visual e primeira instalação notarizada |
| [5.12.8](releases/5.12.8.md) | Aparência constante, painel por monitor e instaladores protegidos |
| [5.12.7](releases/5.12.7.md) | VU responsivo, preset atual e cartão Microfone |
| [5.12.6](releases/5.12.6.md) | Confiabilidade do driver, interface e manutenção; entrega publicada |
| [5.12.5](releases/5.12.5.md) | Dock opcional e instalação sem fixação automática |
| [5.12.4](releases/5.12.4.md) | Desinstalação e expiração de desafios no suporte |
| [5.12.3](releases/5.12.3.md) | Limpeza e organização do projeto |
| [5.12.2](releases/5.12.2.md) | Menor espera nos buffers e verificações de áudio |
| [5.12.1](releases/5.12.1.md) | Apresentação do microfone e rodapé |
| [5.12.0](releases/5.12.0.md) | Microfone virtual único e driver 1.5 |
| [5.11.2](releases/5.11.2.md) | Instalação definitiva única |
| [5.11.1](releases/5.11.1.md) | Controles visíveis e janelas nativas |
| [5.11.0](releases/5.11.0.md) | Melhorias de configuração, diagnóstico e confiabilidade |
| [5.10.4](releases/5.10.4.md) | Distribuição e verificações da versão anterior |

Notas antigas preservam o contexto da versão em que foram escritas. O estado da instalação e da publicação atuais fica nas notas 5.12.12. Confirmações humanas anteriores não são apresentadas como novos testes desta versão.
