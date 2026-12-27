---
$schema: folio-memory/v1
id: qa-staleness-ts-says-fresh-0-of-3557-blocks-that-is-not-evidence-about
label: trap
summary: "`qa-staleness.ts` says `fresh: 0` of 3557 blocks; that is not evidence about a PR"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_MergeRequest
references:
  - kind: agent
    id: merge-coordinator
---
Its `want_criteria` list carries watcher criteria the reactive sweep never populates, so every block is "stale_or_partial" corpus-wide. Measure a PR's sidecars directly: `source_hashes.md/ts` vs sha256 of the files, then the LAST verdict per criterion, then the same criterion on `origin/main`'s copy (`git show`) — a `fail` that is also `fail` on main is inherited, not a regression (6 of 7 on #7426). And a dependency-cycle `fail` can be FRESH on its own md/ts hashes and stale on `field_hash.graph`: fixing the cycle in the OTHER blocks leaves this block's verdict saying `fail`; re-run that one criterion (`qa-sweep <stem> --only detangler-no-dependency-cycle` → pass, 0 findings).

_Converted 2026-12-27 from `.claude/agent-memory/merge-coordinator/MEMORY.md` (owner card "Traps and stable facts only")._
