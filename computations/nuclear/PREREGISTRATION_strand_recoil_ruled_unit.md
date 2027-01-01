# Preregistration: the recoil mode on the ruled energy unit, combined with the light cells (target 5, step 9)

Written and pushed before `strand_recoil_ruled_unit_probe.py` is run on any data.

Owner choice, 2026-12-29 23:47Z, verbatim: "Derive the unit, then combine".

## What the unit derivation found (corpus check; no data)

- **The ruled energy unit is U-1**, `m_e/f · 1/(1 − ħ_q²)` with `f = q²(q²−1)/(q⁴+1)`.
  - At the proton pin it is 4.545032 MeV (`computations/qbeta/qbeta_e0.py::canonical`).
  - Owner rulings 2026-12-04: "Adopt m_e/f as U-1"; `docs/coordination/owner-rulings.md`.
- **Step 8's U3, `E_osc = m_e/(q−1)²` (42.25 MeV), is not a ruled binding unit.**
  - `docs/audits/2026-11-25-binding-error-budget.md` row 5: "E_osc chart not ruled for binding".
  - Its one earlier use in the binding headline was recorded as a selected cell: owner card 2026-11-25, PR #9436.
  - So step 8's best arm used an unruled unit, and that arm is not used here.
- **From an energy unit to a frequency.**
  - The strand form is dimensionless. With site inertia M, length ℓ and convention c, the frequency unit satisfies `E_ω² M ℓ² = c E (ħc)²`.
  - The recoil is then `R = (3/2) m E_ω`, with `4R²(qMℓ²) = 9c(q−1)²E(ħc)²`.
  - Lean: `QOU.Nuclear.StrandHarmonic.recoil_sq_of_units`, sorry-free.
- **Routes reported (named premises, none chosen against data).** All use E = U-1 and M = 938.918 MeV.
  - **D0, direct:** `E_ω = E` (the unit is itself the harmonic quantum).
  - **Dd1, Dd2:** ℓ = d = (3/2) λ̄_π, with c = 1 and c = 2.
  - **Dl1, Dl2:** ℓ = λ̄_π, with c = 1 and c = 2.

Computed before any data is read (R_full = (3/2) m E_ω, R_kin = half of that):

| route | E_ω (MeV) | R_full | R_kin |
|---|---|---|---|
| D0 | 4.545 | 0.712 | 0.356 |
| Dd1 | 6.474 | 1.014 | 0.507 |
| Dd2 | 9.155 | 1.434 | 0.717 |
| Dl1 | 9.711 | 1.521 | 0.760 |
| Dl2 | 13.733 | 2.150 | 1.075 |

The largest derived recoil, 2.15 MeV, is about a third of the heavy over-binding (+5.4 to 6.1 MeV,
step 4).

## Arms

- **Bases:**
  - L1, the recoil-free wave-2 model;
  - L3, the three-term projection over all closures with no recoil. L3 is step 1's light-cell repair: 6.02 % light, 0.209 % heavy.
- **Combinations:** each base × 5 routes × {R_full, R_kin}, with the recoil subtracted at every A ≥ 2. That makes 20 arms.
- **Target 5 criterion (step 1's P4):** light ≤ 10 %, heavy ≤ 0.12 % and all-2542 ≤ 0.20 %, at once.

## Predictions

- **C1** Every recoil arm on L1 lowers the A 151–270 median below 0.390.
- **C2** Every recoil arm on L3 raises the A 2–16 median above L3's own.
- **C3** No arm meets P4.
- **C4** The best heavy median among the 20 arms stays above 0.12.

A failed prediction is reported as failed. Nothing is wired.
