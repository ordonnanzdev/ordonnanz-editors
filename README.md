# Editor integrations

Both integrations are clients of the same binary, `ordonnanz lsp`. Neither contains a rule:
the server runs the checker, completion, hover, fixes, symbols and semantic tokens, so an
editor and CI cannot disagree.

| Editor | Path | State |
| --- | --- | --- |
| VS Code | `vscode/` | Thin client: `vscode-languageclient`, `npm install && npm run compile` |
| Neovim | `nvim/ordonnanz.lua` | Built-in LSP client, no plugin, no build |

`cargo xtask check` does not build these: they need `npm` and an editor host, and CI keeps the
gate offline. The server they talk to is covered by [the CLI LSP integration tests](https://github.com/ordonnanzdev/ordonnanz/blob/main/apps/ordonnanz-cli/tests/lsp_session.rs).