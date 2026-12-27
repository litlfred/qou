---
$schema: folio-memory/v1
id: the-clone-is-shallow-git-cannot-date-a-source-against-its-olean-and-pr
label: trap
summary: "the clone is SHALLOW: git cannot date a source against its olean, and presence ≠ currency"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`git log -- <file>` bottoms out at the shallow-boundary merge (`b831ff34c3`,
2026-08-29, which shows *every* file as "new file"), so "olean dated Jul 2,
source committed Aug 29" is undecidable from git. Do not argue freshness from it.

**Presence is not currency either.** 2026-09-03: `QOU/Interactions/
GramMatrixH3Symbolic.olean` was present (55 MB, mtime Jul 2) and held ZERO of
the convention-D declarations added 2026-08-15; its import
`HeckeH3GramNondegeneracy.olean` was absent; `Mathlib/Tactic.olean` (Jul 18) was
newer than the QOU oleans built against it. **The 1-second currency test is
`grep -c -a <declName> <olean>`** for a declaration you need. Fix: rebuild the
changed file's whole QOU import cone from current source into a `cp -al`
mirror (`verification-harness.md` §3), never the shared tree — ~4 min for a
light 4-module cone; 207 s for one parent carrying four 40M-heartbeat proofs.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/MEMORY.md` (owner card "Traps and stable facts only")._
