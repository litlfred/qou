---
$schema: folio-memory/v1
id: the-restore-s-temp-tarball-is-1-6g-and-nothing-reaps-it
label: trap
summary: "the restore's temp tarball is ~1.6G and nothing reaps it"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
One leaked `/tmp/tmp.*` survived thirteen days and drove the container to
**92K free**, where the Bash harness cannot write its own output and *every*
command fails, including the `rm`. Keep `trap 'rm -f "$TGZ"' EXIT INT TERM`.
`df` lies: ~252G nominal at 100% with ~38G used = a per-session quota near 38G.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
