---
$schema: folio-memory/v1
id: seeding-route-depends-on-how-you-built
label: trap
summary: "seeding route depends on how you built"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`lake build` output → `scripts/lean-olean-cache-seed.sh`. `lean`-direct output
writes **no `.trace`**, so that script correctly *refuses*; never force it (bean
`02kc`). Preserve lean-direct output as a plain-`tar` addon orphan branch
(e.g. `lake-cache/qou-v4-24-0-h4-wedderburn-cone`), restored with `tar xzf`.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
