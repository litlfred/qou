---
$schema: folio-memory/v1
id: a-sweep-that-cleans-stray-root-witnesses-by-pattern-deletes-tracked-on
label: trap
summary: "a sweep that cleans \"stray\" root witnesses by PATTERN deletes TRACKED ones"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`for f in listdir(ROOT): if f.endswith(".witness.json"): remove(f)` — a reasonable-looking
cleanup for producers that write CWD-relative — silently deleted
`strong-na-stokes-kernel.witness.json`, which is **tracked on `main` and written by no
producer in the tree**. Caught by a sibling reading `git status`, not by me. Delete only
what `git ls-files --others --exclude-standard` reports.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
