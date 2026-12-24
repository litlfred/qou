# Preregistration: FCC site-sum Coulomb on every measured mirror pair, A ≥ 5

**Issue:** #12608 · **Date:** 2026-12-07 · Committed before any probe code exists.
**Follows:** PR #11819 (`docs/audits/2026-12-05-coulomb-site-sum-heavy-drift.md`), which tested 8 pairs (A = 3..39).
**Lean:** `QOU.Nuclear.CoulombSiteSum.SitePackedCharge` (class, no instance), `mirror_disp`, `pairProb_mul` (proved).

## Question

Is the isospin-averaged site sum over the packed FCC cluster a better zero-fit Coulomb shape than production for **all** mirror pairs with A ≥ 5, not only the 8 pairs PR #11819 used?

## Data (comparison boundary only)

AME2020 T = 1/2 mirror pairs (Z, Z+1) at A = 2Z+1, A ≥ 5, keeping only pairs where **neither** binding energy is flagged estimated (`binding_energy_per_A_estimated` false). Split = B(Z) − B(Z+1), as in `mirror_nuclei_coulomb_systematics.split_ame`. AME never enters a model number.

## Arms (all fixed now; no arm is added or retuned after the run)

| arm | model |
|---|---|
| P | production `mirror_displacement_mev(Z+1, Z, A)` (shape "derived", cell c = q₀²) |
| S½ (**main**) | site sum, first A sites of the site-centred FCC ball (same ordering as PR #11819), spacing d = (3/2)λ̄_π, Yukawa charge range a = λ̄_π/2: ΔE_C = 2Z·S(A)/(A(A−1)) |
| S0 | same, point charges (a = 0) |
| B_fcc | production shape, cell c = c_FCC = (3/(4π√2))^{1/3}·(3/2) (the FCC Wigner-Seitz radius of the same lattice), i.e. P × q₀²/c_FCC |

Same constants as PR #11819: λ̄_π = ħc/m_π±, α from Form B at the proton pin, mpmath ≥ 50 dps (no float64).

## Predictions (written before the run)

* **H1.** Median |error| over pairs with A ≥ 7: S½ < P.
* **H2.** Spearman ρ of signed error against A over A ≥ 11: |ρ(S½)| < 0.4 and ρ(P) < −0.6 (production drifts, the site sum does not).
* **H3.** Every S½ pair with A ≥ 23 lies within ±10 %.
* **H4.** Median |error| over A ≥ 7: S0 ≤ S½ (point charges sit closer, as in PR #11819). Reported, but the main arm stays S½: choosing the closer arm after seeing it would be selection.
* **H5.** B_fcc overshoots: median signed error over A ≥ 11 between +5 % and +40 % (a ball at the FCC density keeps the self-term).
* **H6.** A = 5 (⁵He/⁵Li, both unbound) is reported separately and excluded from H1–H5.

## Reading rules

* H1 and H2 both hold: the site sum is the better zero-fit Coulomb shape for A ≥ 5 over the measured range (scope a), and a Conditional comparison column behind `SitePackedCharge` is proposed (owner card before any wiring).
* H1 or H2 fails: recorded as a negative; nothing is proposed.
* No arm, spacing or range is tuned against AME. A spacing "d needed" per pair is reported as a measured inverse for comparison only.
