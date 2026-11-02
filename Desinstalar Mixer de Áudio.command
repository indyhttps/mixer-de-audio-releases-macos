#!/bin/bash
# ============================================================================
#  Desinstalador COMPLETO do "Mixer de Áudio"  (ferramenta EXTERNA — não faz parte do app)
#
#  Remove TODAS as versões, instâncias e dependências em QUALQUER Mac:
#    • o app em qualquer local, identificado por BUNDLE ID — NUNCA por nome, para JAMAIS remover
#      software de terceiros parecido (Voicemod COMERCIAL net.voicemod.desktop, Parrot, etc.);
#    • o dispositivo próprio (MixerDeAudioDriver.driver);
#    • o item de "Iniciar no login" (SMAppService — via o próprio binário, com --unregister-login);
#    • preferências, permissão de microfone (TCC) e itens de login legados;
#    • ATALHOS (symlinks) na Mesa que apontem para os apps removidos — pelo ALVO do link, nunca
#      pelo nome (um atalho da usuária com nome parecido apontando para outra coisa não é tocado);
#    • encerra a INSTÂNCIA ABERTA do app.
#
#  BlackHole, Voicemod comercial e outros drivers/apps de terceiros são preservados.
#  TUDO-OU-NADA QUANTO À SENHA: a remoção destrutiva (app + driver próprio) acontece num único
#  bloco com privilégios; se a senha for cancelada, NADA disso é removido.
#  PARIDADE com o desinstalador INTERNO (enum Uninstaller em Bootstrap.swift) — manter os dois iguais.
# ============================================================================
set -u

OUR_IDS=("com.local.mixerdeaudio" "com.local.mixerdeaudio1024" "com.local.voicemod" "com.local.voicemod1024")
LSREG="/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister"

is_ours() { local b="$1" o; for o in "${OUR_IDS[@]}"; do [ "$b" = "$o" ] && return 0; done; return 1; }

# Quota um caminho com ASPAS SIMPLES preservando os bytes LITERAIS (igual ao shellQuote do Swift).
# Mais robusto que `printf %q` do bash 3.2, que reescrevia caracteres acentuados (Á) em octal e, sob o
# locale C do `do shell script` root, NÃO casava o arquivo — deixando cópias acentuadas para trás.
sq() { builtin printf "'%s'" "$(builtin printf '%s' "$1" | /usr/bin/sed "s/'/'\\\\''/g")"; }

echo "════════════════════════════════════════════════════════════"
echo "   Desinstalador completo — Mixer de Áudio"
echo "════════════════════════════════════════════════════════════"
echo
echo "Vai remover (todas as versões): o app, o dispositivo \"Mixer de Áudio\","
echo "preferências, permissão de microfone e item de login,"
echo "e vai FECHAR o app aberto. NÃO toca em softwares de terceiros."
echo

# Confirmação robusta: só pergunta se houver terminal (stdin é um tty). Sem tty (pipe/automação),
# assume que a execução foi deliberada e prossegue — em vez de cair em "cancelado" silencioso por EOF.
if [ -t 0 ]; then
  printf "Digite  s  e Enter para confirmar (qualquer outra coisa cancela): "
  if ! read -r ans || { [ "${ans:-}" != "s" ] && [ "${ans:-}" != "S" ]; }; then
    echo "Cancelado."; exit 0
  fi
else
  echo "(sem terminal interativo — prosseguindo)"
fi
echo

# 1) Descobre os apps NOSSOS por BUNDLE ID (nunca por nome → ignora o Voicemod comercial).
echo "1) Procurando apps do Mixer de Áudio (por bundle id)…"
APPS=()
while IFS= read -r app; do
  bid=$(/usr/libexec/PlistBuddy -c "Print :CFBundleIdentifier" "$app/Contents/Info.plist" 2>/dev/null)
  if [ -n "${bid:-}" ] && is_ours "$bid"; then APPS+=("$app"); fi
done < <(find /Applications "$HOME/Applications" "$HOME/Downloads" "$HOME/Desktop" \
              -maxdepth 3 -name "*.app" -type d 2>/dev/null)
# rede de segurança: garante o caminho canônico instalado, mesmo que o find não o pegue.
CANON="/Applications/Mixer de Áudio.app"
if [ -d "$CANON" ]; then
  cbid=$(/usr/libexec/PlistBuddy -c "Print :CFBundleIdentifier" "$CANON/Contents/Info.plist" 2>/dev/null)
  if is_ours "${cbid:-}"; then
    seen=0; for a in ${APPS[@]+"${APPS[@]}"}; do [ "$a" = "$CANON" ] && seen=1; done
    [ "$seen" = "0" ] && APPS+=("$CANON")
  fi
fi
if [ "${#APPS[@]}" -eq 0 ]; then echo "   (nenhum app encontrado)"; else printf "   • %s\n" "${APPS[@]}"; fi

# 2) Congela o código da transação nos argumentos antes da autorização. Não há
# scripts temporários interpretados pelo root nem marcadores root em pastas da usuária.
MIXER_UNINSTALL_UID="$(/usr/bin/id -u)"
if [[ ! "$MIXER_UNINSTALL_UID" =~ ^[0-9]+$ ]] || [ "$MIXER_UNINSTALL_UID" -eq 0 ]; then
  echo "ERRO: abra este desinstalador como a usuária normal, sem sudo." >&2
  exit 1
fi
IFS= builtin read -r -d '' MIXER_UNINSTALL_USER_CODE <<'MIXER_UNINSTALL_USER' || true
set -euo pipefail
mixer_mode="$1"; shift
mixer_is_ours() {
  case "$1" in com.local.mixerdeaudio|com.local.mixerdeaudio1024|com.local.voicemod|com.local.voicemod1024) return 0 ;; *) return 1 ;; esac
}
mixer_validate_app() {
  local app="$1" bid
  if [ ! -e "$app" ] && [ ! -L "$app" ]; then return 0; fi
  test -d "$app" && test ! -L "$app" && test ! -L "$app/Contents" &&
    test -f "$app/Contents/Info.plist" && test ! -L "$app/Contents/Info.plist" || return 1
  bid="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$app/Contents/Info.plist")" || return 1
  mixer_is_ours "$bid"
}
mixer_user_removable() {
  local app="$1" parent
  if [ ! -e "$app" ] && [ ! -L "$app" ]; then return 0; fi
  mixer_validate_app "$app" || return 1
  parent="$(/usr/bin/dirname "$app")" || return 1
  test -w "$parent" && test -x "$parent"
}
# Toda validação antecede qualquer utilitário, para uma identidade trocada não
# produzir uma operação parcial silenciosa. Executar esses binários nunca exige root.
for mixer_app in "$@"; do mixer_validate_app "$mixer_app" || exit 1; done
case "$mixer_mode" in
  validate) exit 0 ;;
  removable) for mixer_app in "$@"; do mixer_user_removable "$mixer_app" || exit 1; done ;;
  utilities)
    mixer_utility_pid=""
    trap '[ -z "$mixer_utility_pid" ] || /bin/kill -KILL "$mixer_utility_pid" >/dev/null 2>&1 || true' EXIT
    trap 'exit 1' INT TERM
    for mixer_app in "$@"; do
      mixer_validate_app "$mixer_app" || exit 1
      mixer_exe="$mixer_app/Contents/MacOS/MixerDeAudio"
      [ -x "$mixer_exe" ] || continue
      test ! -L "$mixer_app/Contents/MacOS" && test -f "$mixer_exe" && test ! -L "$mixer_exe" || exit 1
      "$mixer_exe" --unregister-login --destroy-legacy-aggregate >/dev/null 2>&1 &
      mixer_utility_pid=$!
      mixer_wait=0
      while /bin/kill -0 "$mixer_utility_pid" >/dev/null 2>&1 && [ "$mixer_wait" -lt 150 ]; do
        /bin/sleep 0.1; mixer_wait=$((mixer_wait + 1))
      done
      if /bin/kill -0 "$mixer_utility_pid" >/dev/null 2>&1; then
        /bin/kill -KILL "$mixer_utility_pid" >/dev/null 2>&1 || true
        wait "$mixer_utility_pid" >/dev/null 2>&1 || true
        mixer_utility_pid=""
        exit 1
      fi
      wait "$mixer_utility_pid" || exit 1
      mixer_utility_pid=""
    done ;;
  remove)
    for mixer_app in "$@"; do
      if [ ! -e "$mixer_app" ] && [ ! -L "$mixer_app" ]; then continue; fi
      mixer_user_removable "$mixer_app" || exit 1
      /bin/rm -rf -- "$mixer_app"
      test ! -e "$mixer_app" && test ! -L "$mixer_app" || exit 1
    done ;;
  *) exit 1 ;;
esac
MIXER_UNINSTALL_USER
IFS= builtin read -r -d '' MIXER_UNINSTALL_ROOT_CODE <<'MIXER_UNINSTALL_ROOT' || true
set -euo pipefail
[ "$(/usr/bin/id -u)" -eq 0 ] && [ "$#" -ge 3 ] || exit 1
mixer_uid="$1"; mixer_user_home="$2"; mixer_user_code="$3"; shift 3
[[ "$mixer_uid" =~ ^[0-9]+$ ]] && [ "$mixer_uid" -ne 0 ] || exit 1
mixer_private=""; mixer_preserve_private=0; mixer_slot=0; mixer_user_capture=""
mixer_driver='/Library/Audio/Plug-Ins/HAL/MixerDeAudioDriver.driver'
mixer_cleanup() {
  local status=$?
  trap - EXIT
  # Um container entregue à usuária nunca é limpo recursivamente pelo root.
  if [ -n "$mixer_user_capture" ] && { [ -e "$mixer_user_capture" ] || [ -L "$mixer_user_capture" ]; }; then
    if ! /bin/rmdir -- "$mixer_user_capture" 2>/dev/null; then
      echo "ERRO: cópia preservada para recuperação em $mixer_user_capture; a limpeza restante não foi autorizada." >&2
    fi
  fi
  if [ -n "$mixer_private" ]; then
    if [ "$mixer_preserve_private" -eq 1 ]; then
      echo "ERRO: um bundle foi preservado para recuperação em $mixer_private; nenhuma limpeza de preferências foi autorizada." >&2
    else
      /bin/rm -rf -- "$mixer_private"
    fi
  fi
  exit "$status"
}
trap mixer_cleanup EXIT
mixer_trusted_directory() {
  local directory="$1" mode
  test -d "$directory" && test ! -L "$directory" || return 1
  test "$(/usr/bin/stat -f %u "$directory")" = 0 || return 1
  mode="$(/usr/bin/stat -f %p "$directory")" || return 1
  (( (8#$mode & 0022) == 0 )) || return 1
  [ "$(/bin/ls -lde "$directory" | /usr/bin/wc -l)" -eq 1 ]
}
mixer_prepare_private() {
  [ -z "$mixer_private" ] || return 0
  mixer_trusted_directory / && mixer_trusted_directory /private || return 1
  test -d /private/tmp && test ! -L /private/tmp && test "$(/usr/bin/stat -f %u /private/tmp)" = 0 || return 1
  local mode
  mode="$(/usr/bin/stat -f %p /private/tmp)" || return 1
  (( (8#$mode & 01000) != 0 )) || return 1
  [ "$(/bin/ls -lde /private/tmp | /usr/bin/wc -l)" -eq 1 ] || return 1
  umask 077
  mixer_private="$(/usr/bin/mktemp -d /private/tmp/MixerDeAudio-uninstall-root.XXXXXXXX)" || return 1
  /bin/chmod -N "$mixer_private" && /bin/chmod 700 "$mixer_private"
}
# Só árvores já pertencentes ao root e não graváveis pela usuária podem ser
# apagadas como root. Mover uma árvore da usuária não revoga FDs já abertos.
mixer_root_tree_trusted() {
  local bundle="$1" entry mode device
  mixer_prepare_private || return 1
  device="$(/usr/bin/stat -f %d "$bundle")" || return 1
  /usr/bin/find -x "$bundle" -print0 > "$mixer_private/tree-list" || return 1
  while IFS= read -r -d '' entry; do
    test ! -L "$entry" && { test -d "$entry" || test -f "$entry"; } || return 1
    [ "$(/usr/bin/stat -f %d "$entry")" = "$device" ] || return 1
    [ "$(/usr/bin/stat -f %u "$entry")" = 0 ] || return 1
    mode="$(/usr/bin/stat -f %p "$entry")" || return 1
    (( (8#$mode & 0022) == 0 )) || return 1
    [ "$(/bin/ls -lde "$entry" | /usr/bin/wc -l)" -eq 1 ] || return 1
  done < "$mixer_private/tree-list"
}
mixer_bundle_id() {
  local bundle="$1"
  test -d "$bundle" && test ! -L "$bundle" && test ! -L "$bundle/Contents" &&
    test -f "$bundle/Contents/Info.plist" && test ! -L "$bundle/Contents/Info.plist" || return 1
  /usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$bundle/Contents/Info.plist"
}
mixer_owned_id() {
  case "$1:$2" in
    driver:com.local.mixerdeaudio.driver|app:com.local.mixerdeaudio|app:com.local.mixerdeaudio1024|app:com.local.voicemod|app:com.local.voicemod1024) return 0 ;;
    *) return 1 ;;
  esac
}
mixer_direct_system_app() {
  case "$1" in /Applications/*.app) ;; *) return 1 ;; esac
  case "${1#/Applications/}" in */*|''|.|..) return 1 ;; esac
}
mixer_app_requires_root() {
  mixer_direct_system_app "$1" && [ "$(/usr/bin/stat -f %u "$1")" = 0 ]
}
mixer_trusted_applications() {
  local mode
  mixer_trusted_directory / || return 1
  test -d /Applications && test ! -L /Applications && test "$(/usr/bin/stat -f %u /Applications)" = 0 || return 1
  mode="$(/usr/bin/stat -f %p /Applications)" || return 1
  (( (8#$mode & 0002) == 0 )) || return 1
  # /Applications normalmente é root:admin 0775. Somente o filho DIRETO será
  # renomeado: nunca percorremos uma subpasta mutável com privilégios elevados.
  if (( (8#$mode & 0020) != 0 )); then
    [ "$(/usr/bin/stat -f %g /Applications)" = 80 ] || return 1
  fi
  [ "$(/bin/ls -lde /Applications | /usr/bin/wc -l)" -eq 1 ]
}
mixer_remove_system_bundle() {
  local bundle="$1" kind="$2" original_id captured_id captured
  if [ ! -e "$bundle" ] && [ ! -L "$bundle" ]; then return 0; fi
  if [ "$kind" = app ]; then
    mixer_trusted_applications || return 1
  else
    local parent
    for parent in / /Library /Library/Audio /Library/Audio/Plug-Ins /Library/Audio/Plug-Ins/HAL; do
      mixer_trusted_directory "$parent" || return 1
    done
  fi
  original_id="$(mixer_bundle_id "$bundle")" && mixer_owned_id "$kind" "$original_id" || return 1
  mixer_root_tree_trusted "$bundle" || return 1
  mixer_slot=$((mixer_slot + 1))
  captured="$mixer_private/bundle-$mixer_slot"
  # rename(2), sem o fallback cp+rm do mv quando o volume muda. O destino é novo
  # e inacessível à usuária. Só o objeto revalidado DEPOIS da captura é apagado.
  mixer_preserve_private=1
  /usr/bin/perl -e 'rename($ARGV[0], $ARGV[1]) or die "rename recusado: $!\n"' -- "$bundle" "$captured" || return 1
  mixer_root_tree_trusted "$captured" || return 1
  captured_id="$(mixer_bundle_id "$captured")" && [ "$captured_id" = "$original_id" ] &&
    mixer_owned_id "$kind" "$captured_id" || return 1
  /bin/rm -rf -- "$captured" || return 1
  test ! -e "$captured" && test ! -L "$captured" || return 1
  mixer_preserve_private=0
}
# Uma conta padrão pode possuir o app sem poder remover seu nome de /Applications.
# Root só captura o filho direto. A árvore continua sendo apagada exclusivamente
# pelo UID original, num container separado que nunca recebe inventários do root.
mixer_remove_user_system_app() {
  local bundle="$1" original_id captured_id captured
  if [ ! -e "$bundle" ] && [ ! -L "$bundle" ]; then return 0; fi
  mixer_direct_system_app "$bundle" && mixer_trusted_applications || return 1
  [ "$(/usr/bin/stat -f %u "$bundle")" = "$mixer_uid" ] || return 1
  original_id="$(mixer_bundle_id "$bundle")" && mixer_owned_id app "$original_id" || return 1
  mixer_prepare_private || return 1
  mixer_user_capture="$(/usr/bin/mktemp -d /private/tmp/MixerDeAudio-uninstall-user.XXXXXXXX)" || return 1
  /bin/chmod -N "$mixer_user_capture" && /bin/chmod 700 "$mixer_user_capture" || return 1
  captured="$mixer_user_capture/${bundle##*/}"
  # mixer_user_capture já está armado: mesmo rename seguido de erro preserva tudo.
  /usr/bin/perl -e 'rename($ARGV[0], $ARGV[1]) or die "rename recusado: $!\n"' -- "$bundle" "$captured" || return 1
  mixer_trusted_applications && mixer_trusted_directory "$mixer_user_capture" || return 1
  [ "$(/usr/bin/stat -f %u "$captured")" = "$mixer_uid" ] || return 1
  captured_id="$(mixer_bundle_id "$captured")" && [ "$captured_id" = "$original_id" ] &&
    mixer_owned_id app "$captured_id" || return 1
  /usr/sbin/chown "$mixer_uid" "$mixer_user_capture" || return 1
  mixer_as_user remove "$captured" || return 1
  if [ -e "$mixer_user_capture" ] || [ -L "$mixer_user_capture" ]; then
    /bin/rmdir -- "$mixer_user_capture" || return 1
  fi
  mixer_user_capture=""
}
mixer_as_user() {
  # launchctl muda a sessão bootstrap, não o UID. sudo -u é indispensável aqui.
  /bin/launchctl asuser "$mixer_uid" /usr/bin/sudo -n -u "#$mixer_uid" -- \
    /usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin HOME="$mixer_user_home" \
    /bin/bash --noprofile --norc -c "$mixer_user_code" mixer-uninstall-user "$@"
}
# A senha já foi confirmada, mas ainda não houve utilitários, remoções ou limpeza.
if [ -e "$mixer_driver" ] || [ -L "$mixer_driver" ]; then
  for mixer_parent in / /Library /Library/Audio /Library/Audio/Plug-Ins /Library/Audio/Plug-Ins/HAL; do
    mixer_trusted_directory "$mixer_parent" || exit 1
  done
  mixer_id="$(mixer_bundle_id "$mixer_driver")" && mixer_owned_id driver "$mixer_id" || exit 1
  mixer_root_tree_trusted "$mixer_driver" || exit 1
fi
for mixer_app in "$@"; do
  if [ ! -e "$mixer_app" ] && [ ! -L "$mixer_app" ]; then continue; fi
  if mixer_direct_system_app "$mixer_app"; then
    mixer_trusted_applications || exit 1
    if mixer_app_requires_root "$mixer_app"; then
      mixer_root_tree_trusted "$mixer_app" || exit 1
    else
      [ "$(/usr/bin/stat -f %u "$mixer_app")" = "$mixer_uid" ] || exit 1
    fi
  else
    mixer_as_user removable "$mixer_app" || exit 1
  fi
done
if [ "$#" -gt 0 ]; then
  mixer_as_user validate "$@" || exit 1
  mixer_as_user utilities "$@" || exit 1
fi
if [ -e "$mixer_driver" ] || [ -L "$mixer_driver" ]; then
  mixer_remove_system_bundle "$mixer_driver" driver || exit 1
  /usr/bin/killall coreaudiod >/dev/null 2>&1 || true
fi
for mixer_app in "$@"; do
  if [ ! -e "$mixer_app" ] && [ ! -L "$mixer_app" ]; then continue; fi
  if mixer_app_requires_root "$mixer_app"; then
    mixer_remove_system_bundle "$mixer_app" app || exit 1
  elif mixer_direct_system_app "$mixer_app"; then
    mixer_remove_user_system_app "$mixer_app" || exit 1
  else
    mixer_as_user remove "$mixer_app" || exit 1
  fi
done
MIXER_UNINSTALL_ROOT
MIXER_UNINSTALL_COMMAND="/usr/bin/env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin /bin/bash --noprofile --norc -c $(sq "$MIXER_UNINSTALL_ROOT_CODE") mixer-uninstall $(sq "$MIXER_UNINSTALL_UID") $(sq "$HOME") $(sq "$MIXER_UNINSTALL_USER_CODE")"
for app in ${APPS[@]+"${APPS[@]}"}; do MIXER_UNINSTALL_COMMAND="$MIXER_UNINSTALL_COMMAND $(sq "$app")"; done

echo "2) Removendo o app e o driver próprio (vai pedir a sua senha)…"
MIXER_UNINSTALL_RESULT="$(/usr/bin/osascript -e '
  on run argv
    try
      do shell script (item 1 of argv) with administrator privileges
      return "MIXER_UNINSTALL_OK"
    on error messageText number errorNumber
      if errorNumber is -128 then return "MIXER_UNINSTALL_CANCELLED"
      return "MIXER_UNINSTALL_FAILED: " & messageText
    end try
  end run
' "$MIXER_UNINSTALL_COMMAND" 2>&1)"
if [ "$MIXER_UNINSTALL_RESULT" = MIXER_UNINSTALL_OK ]; then
  # Sucesso administrativo não basta: confira também os caminhos originais.
  RESIDUO=""
  if [ -e "/Library/Audio/Plug-Ins/HAL/MixerDeAudioDriver.driver" ] || [ -L "/Library/Audio/Plug-Ins/HAL/MixerDeAudioDriver.driver" ]; then RESIDUO="o dispositivo de áudio"; fi
  for app in ${APPS[@]+"${APPS[@]}"}; do
    if [ -e "$app" ] || [ -L "$app" ]; then RESIDUO="${RESIDUO:+$RESIDUO e }uma cópia do app"; break; fi
  done
  if [ -n "$RESIDUO" ]; then
    echo "   ⚠ remoção incompleta: $RESIDUO ainda está no disco. Login/agregado podem já ter sido alterados; a limpeza restante não foi executada."
    exit 1
  fi
  # Cancela somente os registros comprovados, após confirmar que os bundles foram removidos.
  for app in ${APPS[@]+"${APPS[@]}"}; do "$LSREG" -u "$app" >/dev/null 2>&1 || true; done
  # Encerra aplicações pela identidade registrada pelo AppKit, nunca pelo nome do executável.
  # O registro da aplicação em execução continua disponível após remover seu bundle.
  osascript -l JavaScript -e '
    ObjC.import("AppKit");
    var ourIds = ["com.local.mixerdeaudio", "com.local.mixerdeaudio1024", "com.local.voicemod", "com.local.voicemod1024"];
    var running = $.NSWorkspace.sharedWorkspace.runningApplications;
    var ours = [];
    for (var i = 0; i < running.count; i++) {
      var app = running.objectAtIndex(i);
      if (ourIds.indexOf(ObjC.unwrap(app.bundleIdentifier)) >= 0) { ours.push(app); app.terminate; }
    }
    for (var attempt = 0; attempt < 15; attempt++) {
      if (ours.every(function(app) { return app.isTerminated; })) break;
      delay(0.2);
    }
    ours.forEach(function(app) { if (!app.isTerminated) app.forceTerminate; });
  ' >/dev/null 2>&1 || true
  echo "   ✓ apps e driver próprios removidos; dispositivos de terceiros preservados"
else
  if [ "$MIXER_UNINSTALL_RESULT" = MIXER_UNINSTALL_CANCELLED ]; then
    echo "   ⚠ senha não confirmada — nenhuma alteração foi iniciada."
  else
    echo "   ⚠ a remoção não terminou. Se a senha foi confirmada, login/agregado podem já ter sido alterados; a limpeza restante não foi executada."
    printf '%s\n' "$MIXER_UNINSTALL_RESULT" >&2
  fi
  exit 1
fi

# 4) Só APÓS o sucesso (sem senha): preferências, permissão de microfone e itens de login legados pelos
#    caminhos dos bundles identificados antes da remoção. O nome de um login item não prova sua origem.
echo "3) Limpando preferências, permissão de microfone e itens de login…"
for bid in "${OUR_IDS[@]}"; do
  defaults delete "$bid" >/dev/null 2>&1 || true
  tccutil reset Microphone "$bid" >/dev/null 2>&1 || true
done
if [ "${#APPS[@]}" -gt 0 ]; then
  osascript -e '
    on run approvedPaths
      tell application "System Events"
        repeat with loginEntry in (get every login item)
          try
            set itemPath to path of loginEntry
            if itemPath is in approvedPaths then delete loginEntry
          end try
        end repeat
      end tell
    end run
  ' "${APPS[@]}" >/dev/null 2>&1 || true
fi

# Atalhos (symlinks) na Mesa apontando para os apps removidos — identificados pelo ALVO do link
# (readlink), nunca pelo nome. Roda após a remoção (o alvo já não existe), por isso compara o texto
# do link com a lista APPS validada ANTES. PARIDADE: removeOurShortcuts() no interno.
while IFS= read -r lnk; do
  tgt=$(readlink "$lnk") || continue
  case "$tgt" in
    /*) abs="$tgt" ;;
    *)  abs="$(dirname "$lnk")/$tgt" ;;
  esac
  ours=0
  for a in ${APPS[@]+"${APPS[@]}"}; do [ "$abs" = "$a" ] && ours=1; done
  if [ "$ours" = "1" ]; then rm -f "$lnk" && echo "   • atalho da Mesa removido: $(basename "$lnk")"; fi
done < <(find "$HOME/Desktop" -maxdepth 1 -type l 2>/dev/null)

echo
if [ -n "$RESIDUO" ]; then
  echo "⚠ A desinstalação terminou com resíduos; confira o aviso acima."
else
  echo "✅ Pronto. O Mixer de Áudio e seu driver foram removidos."
fi
echo "   Se algum ícone antigo persistir no Launchpad/Dock, reiniciar o Mac limpa o cache."
echo
if [ -t 0 ]; then printf "Pode fechar esta janela. "; read -r _ 2>/dev/null || true; fi
