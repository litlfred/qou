---
$schema: folio-memory/v1
id: a-slow-first-lean-direct-run-is-cold-page-cache-not-a-rebuild
label: trap
summary: "a slow first `lean`-direct run is COLD PAGE CACHE, not a rebuild"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
First run 1m50s–3m34s wall but 5–30 s `user`; second ~5 s. **`time` it; `user`
is the discriminator.** Concluding "rebuilding" leads to `lake build` = eviction.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
