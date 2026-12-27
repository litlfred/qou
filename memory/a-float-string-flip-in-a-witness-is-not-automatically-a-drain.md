---
$schema: folio-memory/v1
id: a-float-string-flip-in-a-witness-is-not-automatically-a-drain
label: trap
summary: "a float→string flip in a witness is NOT automatically a drain"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
The ratchet counts **JSON floats**. A value that becomes a string leaves its
view whether or not it gained any information. Two ways this happens without
anyone intending it:

- **An upstream constant became an `mpf`.** `experimental_constants.M_E_MEV` is
  now `mpf`, so `x / M_E_MEV` is an `mpf` and the witness writer renders `mpf`
  as text. Measured on `rho_f_volume_binding_gap.py`: re-running the
  **unmodified** producer flipped 28 fields float→string and the committed
  witness was simply older than the constant change.
- **`mp.dps` was never raised.** `import _precision` leaves `mp.dps` at
  mpmath's default **15**. So those strings carried 15 significant digits —
  float64-grade, in string clothing the ratchet can no longer see.

**Before crediting a float→string flip as a drain, check both:** was
`set_compute_dps()` called, and what is the *divisor's* precision?

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/draining-raw-float64.md` (owner card "Traps and stable facts only")._
