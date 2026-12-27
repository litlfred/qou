---
$schema: folio-memory/v1
id: physical-proton-is-a-manifest-key-not-a-q0anchor-token
label: trap
summary: "`physical_proton` is a MANIFEST KEY, not a `q0Anchor` token"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`q0_anchor_manifest.json` groups stems under `physical_proton` / `ideal_muon`; the
witness field takes `proton` / `muon` / `ambiguous` / `independent` / `comparison`.
Five probes wrote the key name and were filed `Q0_ANCHOR_UNRECOGNISED` (= "nothing
checked", and blocking under `--strict`). Watch for duplicate `q0AnchorReason` keys
when adding a reason to a dict literal that already has one -- Python keeps the LAST.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
