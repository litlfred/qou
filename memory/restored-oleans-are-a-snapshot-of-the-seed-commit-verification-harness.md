---
$schema: folio-memory/v1
id: restored-oleans-are-a-snapshot-of-the-seed-commit-verification-harness
label: trap
summary: "restored oleans are a SNAPSHOT of the seed commit → `verification-harness.md` §11"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Imports resolve out of oleans built at the cache branch's **seed** commit, so a
file whose cone moved since is checked against old declarations — silently, error
pointing at your call site. `ls -l <olean>` vs `git log -1 -- <source>` before
trusting a green OR debugging a red. Does NOT invalidate every restore.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
