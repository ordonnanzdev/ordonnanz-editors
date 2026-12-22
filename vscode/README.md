# ordonnanz for VS Code

A thin client: it starts `ordonnanz lsp` and lets the server do the analysis. No rule lives
in this extension, so the editor and `ordonnanz check` cannot disagree.

```bash
npm install
npm run compile
```

Then press `F5` to launch an Extension Development Host, or package with `vsce package`.
Set `ordonnanz.server.path` when the binary is not on `PATH`.

`out/` and `node_modules/` are build output and are not committed.