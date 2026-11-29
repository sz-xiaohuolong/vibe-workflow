# Installing Vibe Workflow for Antigravity & Gemini CLI

## Global Installation

Install to `~/.gemini/config/skills/` or the shared `~/.agents/skills/` directory using the repo installer:

```bash
./install.sh gemini
# or for the shared cross-agent directory (~/.agents/skills/vibe-workflow):
./install.sh agents
```

## Project Workspace Installation

To enable Vibe Workflow for a specific project workspace:

```bash
./install.sh project
# Installs to ./.agents/skills/vibe-workflow
```

The agent discovers `vibe-workflow` hierarchically from the current working directory to the Git root.
