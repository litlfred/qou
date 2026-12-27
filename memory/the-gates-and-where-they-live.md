---
$schema: folio-memory/v1
id: the-gates-and-where-they-live
label: stable
summary: "the gates and where they live"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
- `scripts/precision-gates.sh` — the whole NO-FLOAT64 family in one pass:
  two ratchets (raw-float64, float64-padding), three source-level gates
  (`mpf(<float>)`, `mp.dps` no-op, module-const), the q₀ anchor-flip and
  drift gates, plus the no-free-parameter certificate as advisory. Exits 1
  on any blocking red; does not stop at the first failure. `--changed`
  makes it cheap.
- `scripts/check-sidecars.sh` — maps changed files → applicable QA sidecar
  criteria; also runs the §7c base-ring check on un-sidecar'd library Lean.
- `scripts/precommit-precision-warn.sh` — a `PreToolUse` Bash hook that runs
  the **raw-float64 ratchet only** on commits touching a witness or a
  `computations/` script.
- `computations/lp_dual_witness_validator.py` — LP/SDP dual-field presence.
- `computations/witness_staleness_triage.py` — see the triage entry below.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/MEMORY.md` (owner card "Traps and stable facts only")._
