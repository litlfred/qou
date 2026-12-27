---
$schema: folio-memory/v1
id: a-data-dependency-through-a-witness-json-is-invisible-to-every-import
label: trap
summary: "a data dependency through a witness JSON is invisible to every import-cone audit"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`option_e…v3` imports only stdlib, mpmath, `_path_bridge`
and `_precision`, and takes its `tr_M` from `json.load` of a chi witness (its
line 129 copies `tr_M_at_q0` verbatim). `witness_import_cone_staleness_audit.py`
walks Python imports, so it sees none of this. Checking the *consumer's* imports
for a *data* dependency answers a question nobody asked — and the real drift was
one level up, in the chi producer's cone (`tr_m_wenzl_bridge_mpfr`).

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/measurement-hygiene-traps.md` (owner card "Traps and stable facts only")._
