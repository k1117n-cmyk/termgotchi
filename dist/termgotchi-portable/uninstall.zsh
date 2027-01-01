#!/bin/zsh

set -u

readonly TG_INSTALL_DIR="${HOME}/.termgotchi"
readonly TG_SOURCE_LINE='[[ -f "$HOME/.termgotchi/termgotchi.zsh" ]] && source "$HOME/.termgotchi/termgotchi.zsh" # termgotchi'
readonly TG_ZSHRC_FILE="${HOME}/.zshrc"

tg_log() {
  printf '%s\n' "$*"
}

tg_fail() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

tg_remove_source_line() {
  local temp_file target grep_status=0

  [[ -f "${TG_ZSHRC_FILE}" ]] || return 0
  # Replace the resolved target beside the original, leaving dotfile links intact.
  target="${TG_ZSHRC_FILE:A}"
  grep -Fqx "${TG_SOURCE_LINE}" "${target}" || grep_status=$?
  (( grep_status == 1 )) && return 0
  (( grep_status == 0 )) || return 1

  temp_file="$(mktemp "${target:h}/.zshrc.termgotchi.XXXXXX")" || return 1
  cp -p "${target}" "${temp_file}" || {
    rm -f "${temp_file}"
    return 1
  }

  awk -v line="${TG_SOURCE_LINE}" '$0 != line' "${target}" > "${temp_file}" || {
    rm -f "${temp_file}"
    return 1
  }

  mv "${temp_file}" "${target}" || {
    rm -f "${temp_file}"
    return 1
  }
}

tg_remove_install_dir() {
  [[ -d "${TG_INSTALL_DIR}" ]] || return 0
  rm -rf "${TG_INSTALL_DIR}"
}

main() {
  tg_remove_source_line || tg_fail "failed to update ~/.zshrc"
  tg_remove_install_dir || tg_fail "failed to remove ${TG_INSTALL_DIR}"

  tg_log "Removed Term-gotchi from ${TG_INSTALL_DIR}"
  tg_log "Open a new shell to finish cleanup."
}

main "$@"
