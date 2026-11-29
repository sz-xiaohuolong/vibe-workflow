# Integrating Vibe Workflow with Cursor, Windsurf & Cline

Cursor, Windsurf, and Cline support workspace rule files. Vibe Workflow ships thin rule adapters synced with `vibe-workflow`'s `SKILL.md`. Run the installer **from your target project root**:

## Cursor Integration

```bash
/path/to/vibe-workflow/install.sh cursor
# Copies adapters/cursor/vibe-workflow.mdc -> .cursor/rules/vibe-workflow.mdc
```

## Windsurf Integration

```bash
/path/to/vibe-workflow/install.sh windsurf
# Copies adapters/windsurf/.windsurfrules -> .windsurfrules
```

## Cline / Roo Code Integration

```bash
/path/to/vibe-workflow/install.sh cline
# Copies adapters/cline/.clinerules -> .clinerules
```

For full on-demand references and templates inside the workspace, optionally also run `/path/to/vibe-workflow/install.sh project` (or install globally via `./install.sh agents`).
