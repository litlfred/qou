---
$schema: folio-memory/v1
id: where-the-qou-oleans-live-varies-per-container
label: trap
summary: "WHERE the QOU oleans live varies per container"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
2026-08-29: `lake-cache/qou-v4-24-0` extracted to ROOT `.lake/` (3407 mathlib
+ 2275 QOU oleans) and the per-paper `content/…/lean/.lake` tree was a partial
decoy (~726 mathlib, QOU = 0). 2026-09-03, same repo, different container: root
mathlib 6990 but the QOU oleans were ONLY in the per-paper tree (942, 168 of
them rebuilt lean-direct 2026-08-29). **Look at both.** An orchestrator-supplied
`LEAN_PATH.txt` may carry RELATIVE `.lake/packages/…` entries — valid only with
cwd = repo root; absolutise them (cwd resets between calls). 2026-09-04, a third
container: per-paper **1236**, root **9721**, with `Data/Real/Basic.olean` MISS
under the per-paper tree and present at the root — the mirror image of the
2026-09-03 reading, and reading only one of them nearly triggered a redundant
1.6 GB fetch.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/MEMORY.md` (owner card "Traps and stable facts only")._
