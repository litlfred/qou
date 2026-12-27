---
$schema: folio-memory/v1
id: mtime-is-not-a-staleness-test-in-this-tree-and-another-agent-may-be-bu
label: trap
summary: "mtime is not a staleness test in this tree, and another agent may be building beside you"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`source newer than olean` by mtime flagged **1774 of 2619** QOU modules — a
checkout artifact (they cluster at a uniform ~26 d), not staleness. Use git
commit time. And mid-build I found `lean -o` processes writing
`Archimedean/PauliWitness/Witness12B.olean` into the per-paper tree that were
**not mine** — a sibling session building in the same worktree. Consequences:
shared disk pressure, a one-core box running two heavy `lean`s, and a
half-written olean visible through your hardlink mirror (exit 139, harness §3).
Check `ps aux | grep '[l]ean -o'` before blaming your own harness.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
