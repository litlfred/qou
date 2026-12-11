# Second-order isospin mixing in the Coulomb channel (2026-12-05)

Issue litlfred/qou#12125 (item 3), PR 12131. Preregistration (pushed first, 3 trials): `computations/probes/coulomb_isospin_mixing/PREREGISTRATION.md`.
Probe `isospin_mixing_probe.py`, witness `isospin-mixing.witness.json` (mpmath, proton pin). Nothing wired. AME2020 comparison only.
Lean (core, exit 0 with `lean -DautoImplicit=false -s 65536`): `QOU/Nuclear/StrandChargeTwoBlock.lean` — the strand charge vector is trivial + 2-dim block, `v` averages to zero over the odd-strand choice, second moment is the 2-block projector.

## Literature first
Bohr-Mottelson vol. 1, Auerbach (RMP 55, 1983; Phys. Rep. 98), Towner-Hardy: isovector Coulomb mixes T, shift `-<O²>/Δ`, `O` the part of the isovector field that varies across the nucleus.

## Model and results
`O = Σ_i δU_i t3_i`, `U_i = ½ Σ_{j≠i} V_ij` on the FCC ball (d = 3/2 λ̄_π, point charges). With proton fraction `p`, `<O²> = p(1−p) Σ δU_i²`.

| pair | Σ δU² (MeV²) | <O²> (MeV²) | <O²>/Δ², Δ = 0.018985 MeV | E₂ (MeV) | mirror E₂ / split |
|---|---|---|---|---|---|
| ³H/³He | 0 | 0 | 0 | 0 | 0 |
| ⁷Li/⁷Be | 0.141 | 0.035 | 96 | −1.8 | 0 |
| ¹¹B/¹¹C | 0.619 | 0.154 | 426 | −8.1 | 0 |
| ¹⁵N/¹⁵O | 1.448 | 0.360 | 1000 | −19 | 0 |
| ³⁹K/³⁹Ca | 26.9 | 6.73 | 1.9e4 | −354 | 0 |

## Reading
1. **A = 3: exactly zero.** Three sites form an equilateral triangle, every site sees the same field, `δU_i = 0`. Second-order mixing cannot touch the ³H/³He outlier (a symmetry statement, exact on this model). Preregistered E1 therefore fails at A = 3 (ratio 0, not ≫ 1) and holds for A ≥ 7.
2. **Mirror difference is zero identically.** `p(1−p)` is symmetric under `Z ↔ A−Z`, so with one Δ the second-order term is the same in both mirror members and cancels in the displacement. It can only enter through a T-dependent denominator or correlated isospin states, neither of which the corpus supplies.
3. **Δ is the open scale.** With the only corpus T-gap (0.019 MeV, 122× short of the physical gap) `<O²>/Δ² ≫ 1` for A ≥ 7, so perturbation theory is invalid and `E₂` (−2 to −354 MeV) is meaningless. The mixing cannot be evaluated on corpus dynamics without the open scale `g`. Preregistered E2 holds in the sense that no Δ is derived; no Δ is chosen here.

Scope (a). Open: T-dependent gaps (needs the SU(4) two-coupling instance, which does not exist) and the isotensor `t3 t3` piece, not included.
Not claimed: that mixing is small in nature; it is not computed on physical dynamics.
