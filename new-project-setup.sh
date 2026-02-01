#!/bin/bash
# New Project Setup Script
# Run this in your new project root to apply the Claude Code strategy

set -e

PROJECT_NAME=${1:-$(basename "$PWD")}
TEMPLATE_DIR="$HOME/Projects/claude-project-setup"

echo "Setting up Claude Code strategy for: $PROJECT_NAME"

# 1. Copy CLAUDE.md template
if [ ! -f "CLAUDE.md" ]; then
    cp "$TEMPLATE_DIR/CLAUDE_TEMPLATE.md" "CLAUDE.md"
    sed -i '' "s/\[PROJECT_NAME\]/$PROJECT_NAME/g" "CLAUDE.md"
    echo "✓ Created CLAUDE.md"
else
    echo "⏭ CLAUDE.md already exists, skipping"
fi

# 2. Create notes directory
mkdir -p docs/notes
if [ ! -f "docs/notes/.gitkeep" ]; then
    touch docs/notes/.gitkeep
    echo "✓ Created docs/notes/"
fi

# 3. Create worktrees (if in a git repo)
if [ -d ".git" ]; then
    echo ""
    echo "To create worktrees for parallel work, run:"
    echo "  git worktree add ../$(basename $PWD)-a main"
    echo "  git worktree add ../$(basename $PWD)-b main"
    echo "  git worktree add ../$(basename $PWD)-analysis main"
fi

echo ""
echo "Setup complete! Next steps:"
echo "1. Edit CLAUDE.md with your project specifics"
echo "2. Review PROJECT_STRATEGY.md for workflow tips"
echo "3. Start with: claude /plan [your first task]"
