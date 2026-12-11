# Shared aliases and shell functions.

alias qs='quick-status'
alias glogin='gcloud auth login --no-launch-browser'
if [ -f "$HOME/.codex/packages/app-server-daemon/use-managed-cli" ]; then
    unalias updatecodex 2>/dev/null || true
else
    alias updatecodex='npm install -g @openai/codex@latest'
fi

pop() {
    local rc_file="${ALI_SHELL_RC:-$HOME/.bashrc}"

    if . "$rc_file"; then
        printf 'Sourced %s successfully.\n' "$rc_file"
    else
        local status=$?
        printf 'Sourcing %s failed with status %d.\n' "$rc_file" "$status" >&2
        return "$status"
    fi
}
