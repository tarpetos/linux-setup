# Runs a command in dev.slice: it gets every free CPU core, and gives them up the moment the desktop needs one.
idle() {
    if systemctl --user show-environment >/dev/null 2>&1; then
        systemd-run --user --scope --quiet --slice=dev.slice -- "$@"
    else
        "$@"
    fi
}

# Claude Code sessions, and all they start (builds, tests), run in dev.slice.
claude() {
    local bin
    bin="$(whence -p claude)" || { echo "claude: command not found" >&2; return 127; }
    idle "$bin" "$@"
}
