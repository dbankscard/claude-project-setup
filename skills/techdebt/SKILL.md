---
name: techdebt
description: Find and report technical debt, duplicated code, and cleanup opportunities. Run at end of sessions.
disable-model-invocation: true
context: fork
agent: Explore
allowed-tools: Read, Grep, Glob
---

# Technical Debt Audit

Scan the codebase for technical debt and report findings.

## What to Look For

1. **Duplicated Code**: Find similar code blocks that could be refactored
2. **TODO/FIXME Comments**: List all TODO, FIXME, HACK, XXX comments
3. **Dead Code**: Identify unused functions, variables, imports
4. **Large Files**: Flag files over 500 lines that may need splitting
5. **Complex Functions**: Functions with high cyclomatic complexity

## Process

1. Use Grep to find TODO/FIXME/HACK comments
2. Use Glob to identify large files
3. Look for patterns of duplication
4. Summarize findings by priority

## Output Format

Provide a markdown report with:
- **Critical**: Issues that should be fixed immediately
- **High**: Issues to address soon
- **Medium**: Cleanup opportunities
- **Low**: Nice-to-have improvements

Include file paths and line numbers for each issue.
