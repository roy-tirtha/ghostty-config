#!/bin/bash
# Ghostty runs this once per new surface. Never source it from a shell profile.
# Keep the login shell available even if drawing fails.
draw_banner() {
    local rows cols line i=0
    local colors=('191;245;249' '168;230;239' '144;214;230' '121;199;220' '97;183;211' '74;168;201')
    local art=(
        '  ####  #   #  ###   #### ##### ##### #   #'
        ' #      #   # #   # #       #     #    # # '
        ' #  ### ##### #   #  ###    #     #     #  '
        ' #    # #   # #   #     #   #     #     #  '
        '  ####  #   #  ###  ####    #     #     #  '
        '             N I G H T   O W L'
    )
    read -r rows cols < <(/bin/stty size 2>/dev/null) || return
    (( rows >= 3 && cols >= 8 )) || return
    if [[ $1 == banner ]] && (( cols >= 46 && rows >= 12 )); then
        printf '\n'
        for line in "${art[@]}"; do
            printf '\033[1;38;2;%sm%s\033[0m\n' "${colors[i++]}" "$line"
        done
        printf '\n'
    else
        printf '\033[1;38;2;94;201;214mGhostty\033[0m\n'
    fi
}

if [[ -t 0 && -t 1 && ${TERM_PROGRAM:-} == ghostty && ${TERM:-dumb} != dumb &&
      -d ${GHOSTTY_RESOURCES_DIR:-}/shell-integration &&
      -z ${SSH_CONNECTION:-}${SSH_CLIENT:-}${SSH_TTY:-}${TMUX:-}${STY:-}${VSCODE_PID:-} ]]; then
    draw_banner "$1"
fi

exec -l "${SHELL:-/bin/zsh}"
