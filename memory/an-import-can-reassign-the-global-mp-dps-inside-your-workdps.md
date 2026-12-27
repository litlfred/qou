---
$schema: folio-memory/v1
id: an-import-can-reassign-the-global-mp-dps-inside-your-workdps
label: trap
summary: "an IMPORT can reassign the global `mp.dps` inside your `workdps`"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
`y_lambda_su_n` calls `set_compute_dps(50)` at module scope, which ASSIGNS
`mp.dps = 50`. A lazy `from y_lambda_su_n import …` inside a
`with mp.workdps(70):` block drops the rest of that block to 50 digits, and
there is no signal. Measured 2026-10-13 (PR #7785, `aK_v2`): a_K moved at the
51st digit; contributions summed outside the block disagreed with the total
computed inside it by 1.2e-51. Import such modules at module scope, and
assert `mp.mp.dps == dps` before the final reduction. Same mechanism makes the
six-term isotope sweep run at 50 dps from its first `aK_v2` call onward.

**Root cause FIXED 2026-10-13 (branch `claude/sweep-global-dps-2026-10-13`):**
`y_lambda_su_n` now builds its constants in a local `mp.workdps(COMPUTE_DPS)`
and leaves the global alone (the import-time-dps and module-const audits both
accept `workdps` at module scope). Sweep re-run: 440 fields moved, max rel
8.78e-49; baseline arm reproduced the committed witness with 0 moved. The
GENERAL trap stands: any module-scope `set_compute_dps(N)` in a LIBRARY
module is this bug — grep for it before trusting a caller's declared dps.
Second live instance, measured 2026-11-15: `chi_free_via_lr` calls
`set_compute_dps()` (-> 70) at module scope and is imported lazily inside
`tr_m_atom_zn`, so `binding_canonical` printed its 50-digit traces at 70 via
`nstr(x, mp.mp.dps)`. **Serialize at the value's own width, never at ambient dps.**
The `qou-mass/_internal/` mirror still carries the old line until a
`sync-qou-mass-vendor.py --apply` (12 modules already drifted on main).

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
