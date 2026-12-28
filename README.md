# Mixer de Áudio — manual de uso

**Acesso rápido:** [Instalar](#instalar) · [Configurar chamada](#configurar-a-chamada) · [Quando o microfone liga](#quando-o-microfone-fica-ligado) · [Gate e monitor](#gate-canal-e-monitor) · [Presets e backup](#presets-backup-e-atraso) · [Diagnóstico](#quando-falta-som) · [Mapa do projeto](docs/INDEX.md)

**Sua voz, do seu jeito.**

O Mixer de Áudio foi criado para apoiar pessoas da comunidade LGBTQIA+ que vivenciam disforia ou desconforto com a própria voz. A proposta é oferecer mais liberdade para explorar como você deseja soar nas suas interações digitais, respeitando suas preferências, suas necessidades e seu ritmo.

Com controles de altura e timbre, você pode experimentar combinações, ouvir o resultado com fones e salvar os ajustes que fazem sentido para você. Os presets são pontos de partida: a escolha da voz continua sendo sua. O processamento de voz acontece no próprio Mac, e o áudio ajustado pode ser usado em chamadas, gravações e jogos compatíveis. Tudo fica em um painel compacto na barra de menus, com os controles essenciais à mão. Conheça a [apresentação do app](docs/APRESENTACAO.md).

Para começar, instale o app, escolha seu microfone físico no Mixer e selecione **Mixer de Áudio — Microfone** no aplicativo de chamada ou gravação. Mantenha seus fones como saída de som. As instruções abaixo explicam cada etapa; a [matriz de compatibilidade](docs/COMPATIBILITY.md) registra os cenários já observados e os que ainda precisam de teste.

**Versão 5.12.12.** O aplicativo ganhou um ícone novo, com alto-falante branco sobre vidro escuro, que acompanha a aparência de ícones do macOS. A opção **Atualizar para…** volta a funcionar a partir desta versão, e o registro de erros no Sentry deixa de guardar o endereço IP e a cidade. O motor de voz, os presets, o driver e a composição do painel foram preservados, e o microfone continua ligado somente durante o uso: veja [Quando o microfone fica ligado](#quando-o-microfone-fica-ligado). As [notas 5.12.12](docs/releases/5.12.12.md) reúnem as verificações e os limites.

O instalador gratuito está na [release 5.12.12](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases/tag/v5.12.12); o pacote completo com fontes pertence somente ao [repositório privado](https://github.com/indyhttps/MixerDeAudio-macOS/releases). A distribuição conserva o driver **1.6**. O [histórico de versões](docs/CHANGELOG.md) registra as entregas anteriores, cujos artefatos permanecem preservados.

## Instalar

Requisitos: macOS 15 ou mais novo. A distribuição é preparada para Apple Silicon e Intel.

**Se você já usa o Mixer**, seus ajustes são preservados. Na 5.12.10 e na 5.12.11, a opção **Atualizar para…** do menu da barra não conclui a instalação, por uma falha na conferência da assinatura: instale pelo ZIP mais uma vez, com os passos abaixo. A partir da 5.12.12, a atualização pelo menu volta a funcionar.

1. Baixe `mixer-de-audio-macos.zip` na [release 5.12.12](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases/tag/v5.12.12) e extraia o ZIP.
2. Se o Mixer estiver aberto, use **Sair**. Abra **Mixer de Áudio.app** na pasta extraída e siga a instalação em **Aplicativos**; o macOS pode pedir sua senha de administrador.
3. Quando o Mixer solicitar, autorize a instalação do dispositivo virtual. Faça isso fora de uma chamada e reabra os aplicativos de áudio depois.
4. Autorize o acesso ao microfone quando o macOS pedir. Abra o painel pela barra de menus para escolher seu microfone e ajustar a voz.

**Se o macOS bloquear a abertura:** a 5.12.12 tem assinatura Developer ID, mas não passou pela notarização da Apple. Por isso, uma cópia baixada pelo navegador não abre na primeira tentativa. Confira se o ZIP veio da release oficial. Depois, abra **Ajustes do Sistema → Privacidade e Segurança**, role até **Segurança** e clique em **Abrir Mesmo Assim**, como explica a [Apple](https://support.apple.com/pt-br/102445). A última versão notarizada é a [5.12.10](https://github.com/indyhttps/mixer-de-audio-releases-macos/releases/tag/v5.12.10), que mantém o microfone ligado enquanto a **Voz** estiver ativa.

O instalador copia ou atualiza o app em **Aplicativos** e remove a cópia temporária após validar o destino. Uma instalação cancelada ou falha conserva essa cópia para nova tentativa. Depois, abra o Mixer em **Aplicativos**, pela barra de menus ou por um atalho que você tenha escolhido fixar no Dock.

**Ao atualizar para a 5.12.0:** encerre os aplicativos que usam áudio, instale o novo driver e reabra-os. Se uma chamada ou gravação tinha **Mixer de Áudio** salvo como entrada, selecione **Mixer de Áudio — Microfone** nas configurações desse aplicativo. A antiga entrada deixa de existir e o Mixer não altera as preferências de outros programas. Quem já selecionava **Mixer de Áudio — Microfone** conserva a identidade desse dispositivo, embora um aplicativo possa exigir nova seleção após reiniciar o serviço de áudio.

Antes de uma instalação limpa com remoção de preferências, use **Exportar configuração** e guarde o JSON fora da pasta do aplicativo. Depois de reinstalar, importe-o e conceda novamente as permissões de microfone e início no login. A configuração do microfone nos aplicativos de chamada deve ser conferida separadamente.

A assinatura e a notarização de um pacote dependem do perfil usado na distribuição. A existência do perfil Developer ID no projeto não significa que um download já esteja assinado ou notarizado com ele.

## Usar o Dock

O Mixer funciona na barra de menus e pode ficar fora do Dock mesmo enquanto está aberto. Instalar, iniciar no login ou abrir o aplicativo novamente conserva essa escolha.

- Para fixá-lo, abra **Aplicativos** no Finder e arraste **Mixer de Áudio.app** para a área de aplicativos do Dock. O atalho deve apontar para `/Applications/Mixer de Áudio.app`.
- Para deixá-lo fora do Dock, clique com o botão direito no atalho e desmarque **Opções → Manter no Dock**, ou arraste o ícone para fora até aparecer **Remover**. O Mixer continua funcionando; use seu item na barra de menus para abrir o painel.
- Se já houver um atalho fixado, a atualização o conserva na mesma posição e reúne duplicatas próprias. Depois de removê-lo, o Mixer não o cria novamente.

## Configurar a chamada

No cartão **Microfone**, escolha seu **microfone real**. O seletor mostra a fonte efetivamente capturada, inclusive ao seguir o padrão do sistema ou usar outra fonte temporariamente. O menu preserva sua escolha; a ajuda e a descrição de acessibilidade informam a seleção e o uso atual. Enquanto ninguém usa o microfone, o seletor mostra a fonte que será ligada; sem fonte disponível, mostra a escolha ou **Microfone indisponível**.

| Aplicativo | Microfone a selecionar nele | Saída de som |
|---|---|---|
| Google Meet/Safari, Discord, OBS e demais aplicativos | **Mixer de Áudio — Microfone** | Seus fones ou alto-falantes físicos |
| FaceTime | **Mixer de Áudio — Microfone**, no menu **Vídeo** | Seus fones ou alto-falantes físicos |
| Apps que seguem a entrada padrão do macOS | **Mixer de Áudio — Microfone**, em **Ajustes do Sistema → Som → Entrada** | Seus fones ou alto-falantes físicos |

No FaceTime, abra o menu **Vídeo** na barra de menus e escolha o microfone dedicado. O seletor está descrito no [manual da Apple](https://support.apple.com/pt-br/guide/facetime/fctm26739220/mac). Para um app sem seletor que usa a entrada padrão, escolha o virtual nos [ajustes de entrada do macOS](https://support.apple.com/pt-br/guide/mac-help/mchlp2567/mac) e reabra o app se necessário. Aplicativos com seleção própria podem continuar exigindo a escolha dentro deles.

**Ao usar o virtual como entrada padrão do Mac, mantenha um microfone físico escolhido dentro do Mixer**, como o microfone do MacBook ou seu USB/AirPods. Assim o Mixer captura a fonte real e o outro app recebe a voz processada. O seletor do cartão **Microfone** confirma a fonte em uso. **Mixer de Áudio** é a saída de alimentação usada pelo motor e não deve ser escolhida como saída de som da chamada. A entrada única simplifica a seleção; os cenários de funcionamento já observados e os que ainda precisam de teste estão na [matriz de compatibilidade](docs/COMPATIBILITY.md).

**WhatsApp no Mac:** as mensagens de voz foram confirmadas com a voz alterada, mas as chamadas ainda apresentam incompatibilidade neste ambiente. O seletor de chamadas não mostra o Mixer, inclusive após atualizar o WhatsApp para 26.40.77. Os resultados por função e versão estão na [matriz de compatibilidade](docs/COMPATIBILITY.md).

**AirPods e Safari:** conecte os fones antes de abrir o navegador. Se trocar ou conectar fones durante o Meet e perder a voz, saia da chamada, encerre e reabra o Safari. A recuperação automática desse cenário ainda precisa ser validada; confira a [matriz de compatibilidade](docs/COMPATIBILITY.md).

## Usar o painel

- Clique no ícone da barra de menus para abrir o painel; o botão direito abre o menu completo.
- O controle superior mostra o **nome do preset atual**. Abra seu menu para escolher uma voz de fábrica ou salva, salvar a voz atual ou gerenciar presets. Sem correspondência com os valores de altura e timbre, ele mostra **Personalizado**. **Neutro** retorna os dois controles para zero em um clique. **Altura** e **Timbre** permitem ajustes finos; no WSOLA atual, ambos contribuem para a transposição combinada.
- **Microfone: Em espera** indica que ninguém está usando o microfone do Mixer e que o seu está desligado; **Enviando** depende da captura e do roteamento saudáveis; **Mudo** interrompe o envio. O tile também informa **Desligado**, **Sem microfone**, **Conectando** ou **Interrompido**, e a barra de menus usa o mesmo estado. **Voz: Desligada** desliga o processamento; **Ligada** solicita sua ativação.
- **Entrada** mostra o sinal cru; **Saída** mostra o sinal entregue pelo Mixer aos aplicativos. A recepção na chamada também depende da entrada selecionada no aplicativo.
- Os botões circulares com legenda **Fechar** e **Sair** escondem o painel mantendo o áudio ou encerram o aplicativo, respectivamente. **Reconectar**, **Diagnóstico** e **Desinstalar** também ficam na linha de ações. A ajuda ao passar o ponteiro e os nomes de acessibilidade identificam cada ação. O painel principal abre no canto superior direito do monitor da abertura e reduz proporcionalmente para mostrar tudo sem rolagem, com cabeçalho próprio para arrastar; as janelas auxiliares permitem redimensionar.
- A cápsula no rodapé mostra estados curtos, como **Ativo**, **Em espera**, **Microfone mudo** ou **Desligado**. Um aviso recente aparece como **Novo aviso**. Clique para abrir os detalhes do áudio e o aviso completo, apresentados com texto centralizado. **Todos os avisos…** abre **Estado e avisos**, uma janela compacta com estado atual e histórico centralizados; ela permite rolagem e redimensionamento. As mensagens usam inicial maiúscula, como **Ativo**, também nos detalhes. As opções do painel dão acesso a **Preferências**, **Presets de voz** e **Guia de uso**.

## Quando o microfone fica ligado

Com a **Voz** ligada, o Mixer fica de prontidão, mas seu microfone só é ligado durante o uso. Em espera, ele não aparece no indicador nem no painel de microfone do macOS, e as barras de **Níveis** ficam paradas.

| Situação | Seu microfone |
|---|---|
| Nenhum aplicativo usando **Mixer de Áudio — Microfone** | Desligado; o painel mostra **Em espera** |
| Um aplicativo começa a usar **Mixer de Áudio — Microfone** | Liga sozinho |
| O último aplicativo para de usar | Desliga sozinho, cerca de 3 segundos depois |
| **Ouvir minha voz** ativo | Ligado até você desativar |
| **Calibrar**, **Medir atraso** ou **Diagnóstico** | Ligado somente durante o teste |

Um aplicativo que mantém o microfone aberto, como um programa de gravação com essa entrada adicionada, mantém o Mixer ligado mesmo sem você falar. O Discord, por exemplo, pode continuar com ele aberto depois de terminado o **Teste do microfone** em **Voz e vídeo**; o indicador apaga cerca de 3 segundos depois que ele o solta. O painel de microfone do macOS mostra qual aplicativo está usando. Como o microfone liga no instante em que o uso começa, a primeira sílaba pode se perder; com fones Bluetooth, a troca para o modo de chamada pode levar mais tempo.

## Gate, canal e monitor

**Calibrar** prepara o microfone, mede 3 segundos de silêncio e 5 de fala, e ajusta o gate. A calibração fica associada ao microfone real; dispositivos ainda não calibrados usam o valor de fallback. O resultado pode ser desfeito nas opções do painel ou nas preferências. Ajustes mais baixos favorecem fala baixa; mais altos bloqueiam mais ruído.

O slider nativo de **Entrada** reúne o nível ao vivo e o ajuste do gate, sem marcas de escala. Arraste o puxador para definir o limiar indicado em dB: o sinal ultrapassa esse ponto na mesma escala da barra. A faixa, o passo de 1 dB e a calibração permanecem iguais. As instruções aparecem durante a calibração; a ajuda do controle conserva a explicação do gate.

Em **Preferências → Entrada e monitor**, uma interface com várias entradas pode usar um **canal específico**. “Misturar todos” conserva o comportamento de mistura original. Os canais são apresentados a partir de 1; um canal indisponível é indicado.

**Ouvir minha voz** toca o sinal processado na saída escolhida nas preferências, ou na saída padrão do Mac. Use fones. A guarda pausa o monitor no par microfone embutido + alto-falantes embutidos. Se usar caixas externas, marque **Esta saída usa alto-falantes externos** para proteger também esse cenário. O estado **Pausado · Use fones** identifica essa proteção. A pausa do monitor não interrompe a transmissão aos aplicativos.

## Presets, backup e atraso

Em **Presets de voz**, salve a voz atual, renomeie, duplique ou atualize um preset. Substituição e exclusão pedem confirmação; **Desfazer última alteração** recupera a lista anterior na mesma sessão. O nome no controle superior corresponde aos valores reais de altura e timbre, inclusive para presets salvos. O nome aplicado é lembrado quando há presets equivalentes; ajustar manualmente os valores pode mostrar outro preset correspondente ou **Personalizado**. Renomear, excluir e desfazer atualizam essa preferência junto da lista.

**Exportar configuração** cria um JSON versionado com voz, presets, calibrações e preferências de dispositivos, atualização e telemetria. **Importar configuração** valida o arquivo e mostra um resumo antes de substituir as preferências. Não inclui gravações, credenciais, permissão de microfone ou autorização de início no login. Depois de reinstalar o macOS, essas autorizações precisam ser concedidas novamente.

**Preferências → Saúde e atraso** distingue estimativas de buffers de uma medição. **Medir atraso** pede fala por alguns segundos e compara captura e saída virtual usando áudio somente em memória. Silêncio ou sinal inadequado podem produzir um resultado inconclusivo. Atraso do monitor e atraso de transmissão são caminhos diferentes; Bluetooth pode acrescentar atraso fora do motor.

## Quando falta som

1. Confira se o aplicativo da chamada usa **Mixer de Áudio — Microfone**, principalmente após atualizar de uma versão com duas entradas.
2. Com o aplicativo usando o microfone, confira **Voz: Ligada**, **Microfone: Enviando**, a fonte exibida no seletor do cartão **Microfone** e o medidor **Saída**. Se continuar **Em espera**, o aplicativo não está usando **Mixer de Áudio — Microfone**: volte ao passo 1.
3. Use **Reconectar** depois de uma transição de dispositivo.
4. Abra **Diagnóstico** para gerar e ler um relatório local. Driver e roteamento podem ser reparados durante a verificação.
5. Se precisar de suporte, confira a prévia e use **Enviar este relatório ao suporte**. O envio ao canal privado do Discord é uma ação separada; o relatório não inclui gravação de voz.

Gerar o diagnóstico aproveita a última consulta de atualização guardada em memória, sem iniciar outra requisição ao GitHub. O relatório mostra a hora dessa consulta e informa se ainda não há uma resposta disponível. Gerar e ler o relatório não o envia ao suporte.

Atualizações e telemetria podem ser controladas em **Preferências**. A telemetria envia dados técnicos de erros e saúde ao Sentry, sem gravações de voz; ativar a opção vale imediatamente, e desligar bloqueia novos envios. Desde a 5.12.12, o registro do erro não guarda seu endereço IP nem sua cidade; as versões anteriores guardavam os dois. O identificador aleatório do relatório permite relacionar relatórios da mesma instalação, por isso revise o conteúdo antes de compartilhar. Uma atualização que troca o aplicativo precisa reiniciá-lo; faça isso fora da chamada.

## Desinstalar

No painel, escolha **Desinstalar**, ou use **Desinstalar o Mixer de Áudio…** no menu da barra. É possível remover apenas o aplicativo ou remover também o driver. A remoção completa do driver pede autorização de administrador.

Se cancelar a autorização, os aplicativos e o estado de usuário são preservados. Tanto **Remover só o app** quanto a remoção completa conferem os bundles e links restantes antes de limpar o estado ou anunciar sucesso. Uma falha parcial é informada e mantém o app aberto. O desinstalador externo executa a retirada do login e do agregado legado depois da autorização, antes de remover os arquivos; as demais limpezas dependem da remoção confirmada. Se essa remoção autorizada falhar, login e agregado podem já ter sido alterados, e o aviso informa esse limite. Uma falha não produz a mensagem de sucesso.

Os pacotes públicos completos também incluem **Desinstalar Mixer de Áudio.command** para limpeza das versões anteriores e resíduos próprios. O ZIP local contém o app, com a opção **Desinstalar** no próprio painel. A identificação de aplicativos e do driver usa o bundle id exato; itens de login e atalhos são removidos pelos caminhos confirmados. BlackHole, Voicemod comercial e outros dispositivos/programas de terceiros são preservados.

## Documentação do projeto

| Preciso consultar… | Documento |
|---|---|
| O mapa de todas as partes do projeto | [Mapa do projeto](docs/INDEX.md) |
| A arquitetura, os testes e a distribuição | [Guia de desenvolvimento](docs/DEVELOPMENT.md) |
| Assinatura Apple, notarização e Xcode Cloud | [Apple Developer no Mixer](docs/APPLE-DEVELOPER.md) |
| Os cenários conferidos e as pendências de campo | [Compatibilidade](docs/COMPATIBILITY.md) |
| O histórico completo de versões | [Changelog](docs/CHANGELOG.md) |
| A versão atual | [Notas 5.12.12 — ícone novo, atualização pelo app e privacidade](docs/releases/5.12.12.md) |
| A última versão notarizada | [Notas 5.12.10 — diagnóstico local e privacidade clara](docs/releases/5.12.10.md) |
| As melhorias da 5.11.0 | [Registro das melhorias](docs/IMPROVEMENTS-5.11.0.md) |
| As regras e os resultados de revisão | [AGENTS — privado](https://github.com/indyhttps/MixerDeAudio-macOS/blob/main/AGENTS.md) · [REVISAO-CETICA — privado](https://github.com/indyhttps/MixerDeAudio-macOS/blob/main/REVISAO-CETICA.md) |

### Releases anteriores

| Versão | Assunto |
|---|---|
| [5.12.11](docs/releases/5.12.11.md) | Microfone ligado somente durante o uso |
| [5.12.9](docs/releases/5.12.9.md) | Instalação protegida e menor trabalho visual |
| [5.12.8](docs/releases/5.12.8.md) | Aparência constante e painel por monitor |
| [5.12.7](docs/releases/5.12.7.md) | VU responsivo e preset atual |
| [5.12.6](docs/releases/5.12.6.md) | Confiabilidade do driver, interface e manutenção |
| [5.12.5](docs/releases/5.12.5.md) | Dock opcional |
| [5.12.4](docs/releases/5.12.4.md) | Desinstalação e envio de suporte |
| [5.12.3](docs/releases/5.12.3.md) | Limpeza e organização do projeto |
| [5.12.2](docs/releases/5.12.2.md) | Menor espera no áudio |
| [5.12.1](docs/releases/5.12.1.md) | Microfone sem repetição e rodapé compacto |
| [5.12.0](docs/releases/5.12.0.md) | Microfone único e driver 1.5 |
| [5.11.2](docs/releases/5.11.2.md) | Instalação única |
| [5.11.1](docs/releases/5.11.1.md) | Controles visíveis e janelas nativas |
| [5.11.0](docs/releases/5.11.0.md) | Melhorias de configuração e confiabilidade |
| [5.10.4](docs/releases/5.10.4.md) | Distribuição e verificações anteriores |
