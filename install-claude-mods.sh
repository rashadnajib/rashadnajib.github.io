#!/usr/bin/env bash
# Installs the 9 mods from the "9 NEW Claude Mods" video. Run on YOUR computer (not the cloud container).
# Needs Claude Code >= 2.1.287. Review each mod's code first: mods run with your permissions, unsandboxed.
set -e
claude update || true

# 1. Savvy Progress
claude plugin marketplace add johnnyvizz/claude-kit
claude plugin install savvy-progress@claude-kit

# 2. Claude Skins (then type /skin)
claude plugin marketplace add hellosverre/claude-skins
claude plugin install skins@hellosverre-mods

# 3. You Should Know (built in)
claude plugin enable cc-plugin-you-should-know@builtin || echo "Run inside Claude Code: /plugin enable cc-plugin-you-should-know@builtin"

# 4. File Tree
claude plugin marketplace add data-goblin/claude-code-filetree
claude plugin install filetree@claude-code-filetree

# 5. Cache Tax (then /keepwarm)
claude plugin marketplace add karanb192/claude-code-mods
claude plugin install cache-tax@claude-code-mods

# 6 + 9. Blast Radius and Replay Theater (Anthropic's playground samples)
git clone https://github.com/anthropics/claude-code-playground.git ~/claude-code-playground
( cd ~/claude-code-playground/claude-code/mods \
  && claude plugin marketplace add ./ \
  && claude plugin install blast-radius@claude-code-playground-mods --scope user \
  && claude plugin install replay-theater@claude-code-playground-mods --scope user )

# 7. Reflect
claude plugin marketplace add bayramannakov/claude-reflect
claude plugin install claude-reflect@claude-reflect-marketplace

# 8. Terminal Browser (WSL on Windows). The installer script is downloaded from terminal-browser.sh; read it first.
curl -fsSL https://terminal-browser.sh/install -o /tmp/terminal-browser-install.sh
echo "Read /tmp/terminal-browser-install.sh, then run: bash /tmp/terminal-browser-install.sh"
claude plugin marketplace add zenbu-labs/terminal-browser
claude plugin install terminal-browser@terminal-browser
# Its README also asks for "env": {"CLAUDE_CODE_ENABLE_FUNCTION_HOOKS": "1"} in ~/.claude/settings.json.

echo "Done. Restart Claude Code."
