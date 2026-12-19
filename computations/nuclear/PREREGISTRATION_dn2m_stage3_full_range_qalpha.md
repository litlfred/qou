# Preregistration: dn2m stage 3, the stage-2 arm over the full emitter range (`qou-dn2m`)

- **Date (UTC):** 2026-12-11
- **Branch:** `claude/dn2m-deformed-oscillator-2026-12-11` (draft PR #13543).
- **Owner card:** *"Promote the dn2m c1a arm toward production, or run a full-range arm first?"*. Option taken: *"Full-range arm first"* (recommended). Closed under the owner's standing rule "take the recommended option" (relayed by the coordinator, 2026-12-11 18:14Z). It is not a personal tap. Promotion needs the owner's own tap on a fresh card.
- **Built on:** stage 2 (`PREREGISTRATION_dn2m_stage2_qalpha_converged_shell.md`), **unchanged** except for the scope. Unchanged items:
  - C1's `E_def`, 174-point grid and tie rule;
  - arms c1a (primary) and c1b (diagnostic);
  - the stage-1′ shell correction: κ = 1, `P₂(ρ²Y₄₀)`, `N_max = 24`, Strutinsky order 6 at width 1.2.
- **Anti-fit:** `NO FITTING, EXCEPT CAL-1/2/3`. `fitted_parameters = 0`, `selected = "none"`. AME2020 enters only in the comparison.

## 1. Scope (fixed)

`S_full` = every emitter of the 1,051 whose parent **and** α-daughter are both in arm_4's `bulkFccHoneycomb` phase (`classify_nuclear_phase`), together with those daughters. These are the nuclides for which arm_4 records the shell, deformation, Pauli and pairing parts that the arms replace. Every other nuclide keeps its arm_4 value, which includes the light simplicial regimes. The particle numbers are those of `S_full`.

## 2. Outcome (written before any run)

- **Refuted (reported, not tuned) if:**
  - (i) c1a's `Q_α` median over all 1,051 is not below arm_4's 18.436 %;
  - (ii) more than half of the deformed `S_full` nuclides sit on a grid boundary;
  - (iii) the convergence certificate `max |δe(24) − δe(23)|` over the grid and `S_full`'s particle numbers, in keV at `ħω₀(A_min(S_full))`, is ≥ 1 keV. Stage 1′ certified only `M = 70..127`;
  - (iv) c1a's binding median over 2,548 is above arm_4's. Binding now changes for every `S_full` nuclide, so this is the no-hidden-regression check.
- **Reported in any case:**
  - `Q_α` medians on all 1,051, `A < 150`, `A ≥ 150`, 150–209 and 180–209;
  - signed medians;
  - the binding median over 2,548 and over `S_full`;
  - the number of nuclides deformed and on the boundary, split into `A < 150` and `A ≥ 150`;
  - `Q_β⁻`, unchanged by construction (arm_4's isobaric operator does not read the binding map).
- **Expected (estimate only).** Light and mid-mass deformed regions (sd-shell, A ≈ 20–30; rare earths, A ≈ 150–180) have larger β₂. The grid stops at 0.35, so the boundary count rises in those regions. Whether that fires (ii) is not known. The 180–209 band gives the stage-2 numbers if the scope there is unchanged.

## 3. Run

Stage-2 producer with only the scope changed (`dn2m_stage3_full_range_qalpha_probe.py`). δe rows are checkpointed. Witness: `dn2m-stage3-full-range-qalpha.witness.json`.
