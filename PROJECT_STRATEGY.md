# Default Claude Code Project Strategy

A reusable strategy for all projects, based on tips from the Claude Code team.

---

## 1. Workspace Setup

### Git Worktrees
Spin up 3-5 worktrees for parallel work:
```bash
# Create worktrees for parallel sessions
git worktree add ../project-a feature-a
git worktree add ../project-b feature-b
git worktree add ../project-analysis main  # Read-only for logs/analysis
```

### Shell Aliases (add to ~/.zshrc or ~/.bashrc)
```bash
alias za="cd ~/Projects/project-a && claude"
alias zb="cd ~/Projects/project-b && claude"
alias zc="cd ~/Projects/project-analysis && claude"
```

### Terminal Setup
- Use Ghostty, iTerm2, WezTerm, or Kitty (24-bit color, unicode support)
- Color-code terminal tabs per worktree
- Run `/statusline` to show context usage and git branch
- Use tmux for session persistence
- Run `/terminal-setup` to configure Shift+Enter for line breaks
- Enable Vim mode with `/vim` if preferred

---

## 2. Planning First

### Start Complex Tasks in Plan Mode
```
/plan [task description]
```

**Key practices:**
- Pour energy into the plan so Claude can 1-shot implementation
- If things go sideways, immediately switch back to plan mode and re-plan
- Use plan mode for verification steps, not just building
- Consider having a second Claude session review plans as a "staff engineer"

---

## 3. CLAUDE.md Management

### Structure
```
CLAUDE.md           # Root project instructions
docs/notes/         # Task-specific notes (Claude maintains these)
```

### Self-Improvement Loop
After every correction, say:
> "Update CLAUDE.md so you don't make that mistake again."

Ruthlessly edit over time until Claude's mistake rate drops.

### Template CLAUDE.md
```markdown
# Project: [Name]

## Overview
[Brief description]

## Tech Stack
- [List technologies]

## Architecture
[Key patterns and structure]

## Commands
- `npm run dev` - Start development server
- `npm test` - Run tests
- `npm run lint` - Lint code

## Conventions
- [Code style rules]
- [Naming conventions]
- [File organization]

## Common Pitfalls
- [Things Claude has gotten wrong before]

## Notes Directory
See `docs/notes/` for task-specific context.
```

---

## 4. Reusable Skills

### Create Skills for Repeated Tasks
If you do something more than once a day, make it a skill.

**Recommended skills to build:**
- `/techdebt` - Find and kill duplicated code (run end of every session)
- `/context-sync` - Pull 7 days of Slack, GDrive, project management into one dump
- `/fix-ci` - Automatically fix failing CI tests
- `/review` - Have Claude grill you on changes before PR

### Skill File Format (SKILL.md)
Skills live in directories with a `SKILL.md` file:

```
~/.claude/skills/review/
├── SKILL.md           # Main instructions (required)
├── examples/          # Example outputs
└── scripts/           # Scripts Claude can run
```

**SKILL.md structure:**
```yaml
---
name: review
description: Review changes and grill the developer before PR
disable-model-invocation: true  # User-only (not auto-triggered)
allowed-tools: Read, Grep, Glob, Bash(git diff *)
context: fork                    # Run in isolated subagent
---

Review all staged changes and challenge the developer:

1. Run `git diff --cached` to see staged changes
2. Identify potential issues, edge cases, bugs
3. Ask probing questions about the implementation
4. Don't approve until answers are satisfactory
```

**Key frontmatter options:**
| Field | Purpose |
|-------|---------|
| `disable-model-invocation: true` | Only you can trigger (not auto) |
| `context: fork` | Run in isolated subagent |
| `allowed-tools` | Restrict what Claude can use |
| `agent: Explore` | Use specific subagent type |

### Dynamic Context in Skills
Inject live data with `!`command``:
```yaml
---
name: pr-summary
---
## Current PR context
- Diff: !`gh pr diff`
- Comments: !`gh pr view --comments`

Summarize this PR...
```

### Store Skills in Git
Keep skills in a shared location:
```
~/.claude/skills/
├── techdebt/SKILL.md
├── context-sync/SKILL.md
├── fix-ci/SKILL.md
└── review/SKILL.md
```

---

## 5. Bug Fixing Workflow

### Zero-Context-Switch Debugging
1. Enable Slack MCP
2. Paste bug thread into Claude
3. Say "fix"

### CI Failures
```
Go fix the failing CI tests.
```
Don't micromanage how.

### Distributed Systems
Point Claude at docker logs:
```
Analyze docker logs and troubleshoot the issue.
```

---

## 6. Prompting Patterns

### Challenge Claude
- "Grill me on these changes and don't make a PR until I pass your test"
- "Prove to me this works" (diff behavior between main and feature branch)

### Demand Elegance
After a mediocre fix:
> "Knowing everything you know now, scrap this and implement the elegant solution"

### Reduce Ambiguity
Write detailed specs before handing work off. The more specific, the better.

---

## 7. Subagents

### When to Use
Append "use subagents" when you want more compute thrown at a problem.

### Keep Context Clean
Offload individual tasks to subagents to preserve main agent's context window.

### Permission Auto-Approval with Hooks
Route permission requests to Opus 4.5 via hooks to auto-approve safe operations.

**Create `.claude/settings.json`:**
```json
{
  "hooks": {
    "PermissionRequest": [
      {
        "matcher": "Bash",
        "hooks": [
          {
            "type": "prompt",
            "prompt": "Evaluate if this Bash command is safe: $ARGUMENTS. Return {\"ok\": true} to allow or {\"ok\": false, \"reason\": \"...\"} to deny. Block: rm -rf, sudo, curl|bash, etc.",
            "model": "opus"
          }
        ]
      }
    ]
  }
}
```

**Hook Types:**
| Type | Use Case |
|------|----------|
| `command` | Run shell script for validation |
| `prompt` | Single LLM call for yes/no decision |
| `agent` | Multi-turn subagent that can read files |

**Key Hook Events:**
- `PreToolUse` - Before tool runs (can block)
- `PostToolUse` - After tool succeeds
- `PermissionRequest` - When permission dialog appears
- `Stop` - When Claude finishes (can force continue)

---

## 8. Data & Analytics

### Database CLI Integration
Use `bq` CLI (BigQuery) or equivalent for on-the-fly analysis:
```
Pull and analyze [metric] from the last 7 days using bq.
```

Works with any database that has CLI, MCP, or API.

---

## 9. Learning Mode

### Enable Explanatory Output
```
/config
```
Select "Explanatory" or "Learning" output style.

### Visual Learning
- "Generate an HTML presentation explaining this code"
- "Draw ASCII diagrams of this system architecture"

### Voice Dictation
Use fn+fn on macOS. You speak 3x faster than you type, prompts get more detailed.

---

## 10. Session Checklist

### Start of Session
- [ ] Open worktree for this task
- [ ] Check CLAUDE.md is up to date
- [ ] Use plan mode for complex tasks

### During Session
- [ ] Challenge Claude to prove correctness
- [ ] Use subagents for heavy lifting
- [ ] Keep main context clean

### End of Session
- [ ] Run `/techdebt` to find duplicated code
- [ ] Update CLAUDE.md with any corrections
- [ ] Update notes directory if applicable
- [ ] Commit skill improvements to git

---

## Quick Reference

| Action | Command/Prompt |
|--------|----------------|
| Start planning | `/plan [task]` |
| Fix CI | "Go fix the failing CI tests" |
| Self-improve | "Update CLAUDE.md so you don't make that mistake again" |
| Demand quality | "Knowing everything you know now, scrap this and implement the elegant solution" |
| Challenge | "Grill me on these changes" |
| Parallelize | "use subagents" |
| Learn | `/config` → Explanatory mode |
