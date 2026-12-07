# Preregistration: one density, one length — B on the C* strong part with all three terms on one density

Bean qou-djv9 (milestone qou-mfx1). Written and committed **before any number of this probe is computed**.
Scope (a), comparison only. Nothing wired; no production number, block or scorecard row changes. AME2020 is the
comparison side only.

**Not blind.** Known before writing this: production row V0 (mean 6.11 %, median 5.43 %) and V5 (production
strong part, one density with site-sum Coulomb: 16.16 / 16.55 %) from `one_density_three_radii` on main; the C*
arm of PR #13141 (branch `claude/project-thread-f2d3zf`, commit `fc2d364905`), mean 3.94 % / median 3.67 %, and
C* + K2 (1.85 / 0.90 %). What is new here is the **three-density counterfactual on the C* strong part** and the
single-term attributions, which nobody has scored.

## Inputs (fixed now)
* Per-nuclide raw counts: PR #13141 `computations/probes/strong_fixes_isoscalar/raw-counts.json` at `fc2d364905`
  (sha256 `2b890347e4ea29cfa049507e536f386be79897e5dbf2e6564f8c3cc4de0389d2`), 2,542 nuclides, read with
  `git show`, not copied into this branch. Slot-1 ratios from that commit's `slot1_variants.py` (F1 + F2 ratio
  `R_F12_markov_appended`). C* = B0 + F1 + F2, bulk edge share 1/2 (TF edges), as in PR #13141.
* Production rows: `computations/mass-table-comprehensive.witness.json` (B_pred, E_C_corpus at c = q₀², B_shell at c = 1).
* Lengths: ℓ = λ̄_π (CAL-3), d = (3/2)ℓ, c_fcc = (3/2)(3/(4π√2))^{1/3}; q₀ from `q_at`. mpmath 50 dps; the shell term
  is float64-intentional as in production.

## The one density (forced by the premises; audit §2)
Site density √2/d³ of the FCC lattice of spacing d = (3/2)ℓ (premises `SitePackedCharge.spacing` and the ladder's
FCC Fermi density), smeared at the strand-pair range ℓ/2. Each term reads it once:
Coulomb = site sum at spacing d (`one_density_probe.coulomb_site_sum`); shell term at c = c_fcc
(`ShellAtCell(c_fcc)`); ladder = ε_F(c_fcc)·g_Y(A)·coefficient (PR #13141 `lad`).

## Arms (every arm scored on the same 2,542 nuclides)
| arm | strong part | Coulomb | shell | ladder |
|---|---|---|---|---|
| A1 production (reference) | production | q₀² ball | c = 1 | none (production row) |
| A2 production strong, one density | production | site sum | c_fcc | none |
| **A3 C\*, one density (primary)** | C\* | site sum | c_fcc | ε_F(c_fcc)·g_Y |
| **A4 C\*, three densities (counterfactual)** | C\* | q₀² ball | c = 1 | ε_F(c_fcc), no g_Y (production ladder convention) |
| D1 C\*, only Coulomb → q₀² ball | C\* | q₀² ball | c_fcc | ε_F(c_fcc)·g_Y |
| D2 C\*, only shell → c = 1 | C\* | site sum | c = 1 | ε_F(c_fcc)·g_Y |
| D3 C\*, only ladder → no g_Y | C\* | site sum | c_fcc | ε_F(c_fcc) |
| D4 C\*, one c = 1 (ball) | C\* | ball at c = 1 | c = 1 | ε_F(1) |
| D5 C\*, one c = q₀² (ball) | C\* | q₀² ball | c = q₀² | ε_F(q₀²) |
| D6 C\* + K2, one density | C\* + K2 (PR #13141) | site sum | c_fcc | ε_F(c_fcc)·g_Y |

D1–D6 are diagnostics. D6 inherits PR #13141's edge-share tension (F3) and is reported only for completeness.

Statistics per arm: mean and median |ΔB|/B, signed mean by band (A 2–16, 17–56, 57–150, ≥ 151), as in PR #13141.
Also, as a diagnostic: the effective Coulomb coefficient of the site sum, c_eff(A) = q₀²·E_C(q₀²)/E_C(site), at
A = 16, 40, 56, 120, 208.

## Predictions (made now)
* P1 (sanity): A2 mean within 0.05 points of 16.16 %; A3 mean within 0.02 of 3.94 %.
* P2: A4 mean is at least 3 points above A3 (the three-density convention costs accuracy on C*).
* P3: A4 signed heavy band (A ≥ 151) is above +5 % (overbinding: the q₀² Coulomb is too small for C*).
* P4: D1 alone carries at least 70 % of the A3 → A4 change in mean.
* P5: D4 and D5 are both worse than A3 on the mean.
* P6: A3 mean is below A1 mean (on the C* strong part, one density does not cost accuracy against production).

**Bar for "accuracy falls under one density":** A3 mean > A4 mean, or A3 mean > A1 mean. Either one means it falls.
No arm is chosen by score; the one density is fixed by the premises above before any number.
