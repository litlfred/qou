# Alpha: arm spread and recoil arbitration (results)

Preregistration: [`2026-12-26-alpha-arm-spread-vs-recoil-preregistration.md`](2026-12-26-alpha-arm-spread-vs-recoil-preregistration.md)
(committed `e5288b465f` before the first run).
Probe: [`computations/probes/alpha_arm_spread_vs_recoil/alpha_arm_spread_vs_recoil_probe.py`](../../computations/probes/alpha_arm_spread_vs_recoil/alpha_arm_spread_vs_recoil_probe.py),
witness `alpha-arm-spread-vs-recoil.witness.json` beside it. 60 dps, mpmath, inputs read from the
three committed witnesses named in the preregistration. Comparison only: no arm is selected, nothing
is fitted, nothing on the scorecard changes.

## What was asked

1. How far apart are the four two-loop slots on record (Form C, Form B with slot 0, backups B1
   planar Chern-Simons and B2 Zagier L3), measured against the experimental σ and against the
   recorded σ_pred of the α row?
2. Does the preference between the Rb (Morel 2020) and Cs (Parker 2018) recoil values depend on
   which slot is used?

## Results

| arm | 1/α | CODATA 2022 | Fan 2023 | Morel 2020 (Rb) | Parker 2018 (Cs) | Δχ² = z_Cs² − z_Rb² |
|---|---|---:|---:|---:|---:|---:|
| C (canonical, Conditional) | 137.035999173696 | −0.16σ | +0.51σ | −2.94σ | +4.73σ | **+13.74** |
| B (slot 0) | 137.035999126951 | −2.38σ | −2.60σ | −7.19σ | +3.00σ | **−42.65** |
| B1 planar CS | 137.035999115631 | −2.92σ | −3.36σ | −8.22σ | +2.58σ | **−60.84** |
| B2 Zagier L3 | 137.035999130726 | −2.20σ | −2.35σ | −6.84σ | +3.14σ | **−36.98** |

Pull z = (model − experiment)/σ_exp.

- **Arm spread:** 5.806e−8 in 1/α, **0.424 ppb**, which is **2.77 σ_exp(CODATA)** and
  **74.7× the recorded σ_pred** (7.77e−10, which covers the q₀ pin only).
- **Rb − Cs experimental gap:** 1.168 ppb, **762×** the L2 100× bar (0.001532 ppb).

All four preregistered checks PASS (prediction was spread ≈ 0.45 ppb ≈ 3 σ_exp ≈ 80× σ_pred;
measured 0.42 ppb, 2.8 σ_exp, 75×; Δχ² changes sign: it does).

## What this means

1. **The canonical α row is already inside 1σ of CODATA** (−0.16σ). The largest discrepancies in
   the α rows are the retired or unclassified backups (Seifert κ −160σ, legacy Witten CS −3052σ)
   and Form B (−2.38σ); none of those is the canonical row.
2. **The remaining "15.73× miss" against the L2 100× target is not closable by compute.** The bar
   sits 762× below the disagreement between the two best recoil measurements, so a model that met
   it would be choosing between experiments, i.e. fitting.
3. **The model's real structural uncertainty is the two-loop slot, not q₀.** Moving between the
   slots on record moves 1/α by 2.8 σ_exp, 75× the σ_pred the scorecard carries. Until the slot
   premises close (bean `qou-l4t2`: slot identification and Fock space = q-symmetric algebra), the
   α row's honest uncertainty is the slot spread.
4. **The wave9 claim that Form C "decisively excludes Cs-2018 at 4.73σ" (Δχ² = +13.74) is
   conditional on the Form C slot.** With any other slot on record, the same comparison prefers Cs
   over Rb (Δχ² from −37 to −61). The audit
   [`2026-12-24-wave9-quantum-metrology-and-alpha-recoil.md`](2026-12-24-wave9-quantum-metrology-and-alpha-recoil.md)
   should say so; this note does not edit it (owner decision).

## Not changed

No content block, no scorecard row, no Lean. Proposed follow-ups are put to the owner in the thread:
relabel the wave9 Cs claim as slot-conditional; carry the slot spread as a structural σ on the α
row; move the Form-B-"presumed" dependent rows (τ_n outer, ³H, ¹³⁷Cs, ⁸Be width, m_K/m_π) to
Form C (numerically negligible, e.g. m_K/m_π moves −3.5e−5 ppb); move the Seifert and CS rows out
of the main table.
