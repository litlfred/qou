---
$schema: folio-memory/v1
id: tmp-lean-v4-24-0-is-the-toolchain-reclaiming-it-bricks-lean
label: trap
summary: "`/tmp/lean-v4.24.0` IS the toolchain; \"reclaiming\" it bricks Lean"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`~/.elan` is only **13 MB**: both `~/.elan/toolchains/lean-v4.24.0` and
`…/leanprover--lean4---v4.24.0` are **symlinks to `/tmp/lean-v4.24.0`** (2.5 G),
wired by the SessionStart `setup-elan-symlinks.sh`. So the top `du` entry under
`/tmp` is load-bearing and `rm`-ing it destroys the environment. Measured
2026-09-04 while triaging a container at **1013 M free / 98 %**, one step from
writing "3.2 G recoverable" into a report. Only the **697 M
`/tmp/lean-v4.24.0-linux.zip`** is genuinely reclaimable. `readlink -f
~/.elan/toolchains/*` before proposing any `/tmp` cleanup.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
