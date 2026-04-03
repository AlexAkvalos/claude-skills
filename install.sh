#!/bin/bash
# Install Claude Code skills to ~/.claude/commands/
mkdir -p ~/.claude/commands
cp commands/*.md ~/.claude/commands/
echo "Skills installed to ~/.claude/commands/"
echo "Available skills:"
ls ~/.claude/commands/*.md | xargs -I{} basename {} .md | sed 's/^/  \//'
