---
$schema: folio-memory/v1
id: re-running-in-a-thin-container-downgrades-the-environment-stamp
label: trap
summary: "re-running in a thin container DOWNGRADES the environment stamp"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
The masked diff hides it (`environment` is ephemeral). This container had mpmath 1.3.0
and no clarabel; 9 re-run witnesses silently recorded the weaker env (4 of them also mpmath 1.4.1 -> 1.3.0). Before re-running
any producer: `pip install mpmath==1.4.1 clarabel==0.11.1` (match what the witness
records), then diff `environment` against `origin/main` for every touched witness. If a
witness itself records 1.3.0, re-run under 1.3.0: mpmath renders `str(mpf('inf'))` as
`+inf` in 1.3.0 and `inf` in 1.4.1, which churns unrelated fields.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
