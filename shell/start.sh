#!/bin/bash
# No login shell, no sourcing of user dotfiles. Only Ghostty launches this.
if [[ ${TERM_PROGRAM:-} != ghostty || ! -t 0 || ! -t 1 || ${TERM:-dumb} == dumb ||
      -z ${GHOSTTY_RESOURCES_DIR:-} || -n ${SSH_CONNECTION:-}${SSH_TTY:-}${SSH_CLIENT:-}${VSCODE_PID:-}${TMUX:-}${STY:-} ]]; then
    unset ZDOTDIR GHOSTTY_ZSH_ZDOTDIR
    exec /bin/zsh -f
fi
unset GHOSTTY_ZSH_ZDOTDIR
export ZDOTDIR="${0%/*}"
exec /bin/zsh -i
