# Claude Code Shell Aliases
# Add to your ~/.zshrc or ~/.bashrc:
#   source ~/Projects/claude-project-setup/shell-aliases.sh

# Quick worktree navigation (customize paths as needed)
alias za="cd ~/Projects/\$(basename \$PWD)-a && claude"
alias zb="cd ~/Projects/\$(basename \$PWD)-b && claude"
alias zc="cd ~/Projects/\$(basename \$PWD)-analysis && claude"

# Create worktrees for current project
create-worktrees() {
    local base=$(basename "$PWD")
    git worktree add "../${base}-a" main
    git worktree add "../${base}-b" main
    git worktree add "../${base}-analysis" main
    echo "Created worktrees: ${base}-a, ${base}-b, ${base}-analysis"
}

# New project setup
new-project() {
    ~/Projects/claude-project-setup/new-project-setup.sh "$@"
}

# Quick Claude commands
alias cplan="claude '/plan'"
alias cfix="claude 'Go fix the failing CI tests'"

# Voice dictation reminder (macOS)
alias voice="echo 'Press fn+fn to start voice dictation'"
