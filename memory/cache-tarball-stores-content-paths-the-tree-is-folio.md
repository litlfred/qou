---
$schema: folio-memory/v1
id: cache-tarball-stores-content-paths-the-tree-is-folio
label: trap
summary: "cache tarball stores `content/…` paths; the tree is `folio/…`"
createdAt: 2026-10-05
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Extract with `tar xzf - --transform 's,^content/,folio/,'`, or the 2703 QOU oleans
land in a `content/` dir nothing reads. `lean-content-sweep.sh`,
`lean-library-sweep.py`, `lean-shadow-verify.sh`, `lean-restore-gap-oleans.sh`
still glob `content/*` (read, not run) — the first finds zero targets.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/MEMORY.md` (owner card "Traps and stable facts only")._
