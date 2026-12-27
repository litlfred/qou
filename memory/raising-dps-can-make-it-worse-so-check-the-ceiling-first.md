---
$schema: folio-memory/v1
id: raising-dps-can-make-it-worse-so-check-the-ceiling-first
label: trap
summary: "raising dps can make it WORSE, so check the ceiling first"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`rho_f_volume_binding_gap.py` divides by a SnapPy volume that
`experimental_constants` stores as a **float64 literal quoted ±1e-12**
(`VOL_FIGURE_EIGHT`, `VOL_THREE_TWIST`; `VOL_BORROMEAN_50DPS_STR` is the one
exact one). At `dps=15` the quotient prints 15 digits; at `dps=70` it prints
the volume's **binary tail** out to 60. Calling `set_compute_dps()` there
would have manufactured ~48 fake digits per field while looking like the
textbook fix.

When the ceiling cannot be raised, **record it in the witness as data** rather
than let the serialization imply one (`data.precision_ceiling_note`). The
raw-float64 audit's own header names this pattern, citing
`jpsi_boundstate_mass_probe.py`: "a library (SnapPy) has its own precision
ceiling that must be recorded rather than assumed".

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/draining-raw-float64.md` (owner card "Traps and stable facts only")._
