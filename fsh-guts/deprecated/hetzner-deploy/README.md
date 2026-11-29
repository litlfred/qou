# Retired: Hetzner folio / remote-MCP deployment

Moved here from qou main on 2026-11-29 (bean `qou-ezqh`). The owner confirmed on a
card that the server is not in use ("Not in use, retire"). The site is published
to GitHub Pages by `site-publish.yml`.

- `deploy/` — the former `deploy/` tree, except the two owner-protected whitelists
  (`deploy/google-viewers.txt`, `deploy/github-collaborators.txt`), which stay on
  main because agents may not modify them.
- `workflows/deploy-folio.yml` — the former provisioning workflow.

Kept bytes, not graph nodes. To restore, copy back to the repository root.
