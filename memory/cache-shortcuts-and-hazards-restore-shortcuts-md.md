---
$schema: folio-memory/v1
id: cache-shortcuts-and-hazards-restore-shortcuts-md
label: stable
summary: "cache shortcuts and hazards → `restore-shortcuts.md`"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
Before fetching 1.6 GB, check whether a **leaked `/tmp/tmp.*`** already IS the
cache (it was, 2026-09-04). Run the restore **serially** — the global
`FETCH_HEAD` makes a concurrent fetch silently truncate the tarball. And a
partial restore is normal: 2970 of Mathlib's 6996 modules, so outside that cone
`object file … does not exist` is a gap, not a defect. Detail in the sibling.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-stable.md` (owner card "Traps and stable facts only")._
