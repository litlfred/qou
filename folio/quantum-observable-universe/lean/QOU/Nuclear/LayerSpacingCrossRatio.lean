import Mathlib.Tactic

/-!
# QOU.Nuclear.LayerSpacingCrossRatio — the cross-ratio `-[3]_q` of the Hecke eigenlines

Bean `qou-8d6i`, coordinated with the hidden U(1) audit (sections 21 and 28 of
`docs/audits/2026-12-06-bring-su2-hidden-u1-search.md`, which state the identity as an exact probe
result). Here it is proved over any commutative ring, with no division: `qi` is a given inverse of `q`,
`c` a given inverse of `[2]_q = q + qi`.

In the 2-dimensional block of `H_3(q)` the generators are `σ₁ = diag(q, -qi)` and
`σ₂ = q P - qi (1 - P)`, with `P` the rank-one projector on the line `(c, s)`. The braid relation
`σ₁σ₂σ₁ = σ₂σ₁σ₂` holds exactly when `c = 1/[2]_q` (here: `c [2] = 1`, `c² + s² = 1`).
The four eigenlines have slopes `0, ∞, t, u` with `t = s/c` and `t u = -1`; their cross-ratio is `t/u`.

* `braid_relation`: the braid relation holds.
* `eigenline_cross_ratio`: `t = -[3]_q · u` — the cross-ratio is `-[3]_q`.

What this does **not** do: it fixes no energy scale and no layer dependence. The angle is forced by the
braid relation for any two adjacent generators in any representation of `H_N(q)`, so the same
`-[3]_q` arises in every layer. A Conditional reading of `ω = E₀ [3]_q`, not a derivation.
-/

namespace QOU.Nuclear.LayerSpacingCrossRatio

variable {R : Type*} [CommRing R]

/-- `σ₁` in the 2-dimensional block. -/
def sigma1 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, -qi]

/-- `σ₂ = q P - qi (1 - P)`, `P` the projector on `(c, s)`, written out with `c [2] = 1` and
`c² + s² = 1` substituted (`σ₂ = [[c - qi, s], [s, q - c]]`). -/
def sigma2 (q qi c s : R) : Matrix (Fin 2) (Fin 2) R := !![c - qi, s; s, q - c]

/-- The braid relation in the 2-dimensional block. -/
theorem braid_relation {q qi c s : R} (hq : q * qi = 1) (hc : c * (q + qi) = 1) (hs : c * c + s * s = 1) :
    sigma1 q qi * sigma2 q qi c s * sigma1 q qi = sigma2 q qi c s * sigma1 q qi * sigma2 q qi c s := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sigma1, sigma2, Matrix.mul_apply, Fin.sum_univ_two] <;>
    grind

/-- Cross-ratio of the four eigenlines: slopes `0, ∞, t, u` with `t u = -1` and `t² = [2]² - 1`
give `t = -[3]_q · u`, i.e. the cross-ratio `t / u` is `-[3]_q = -(q² + 1 + qi²)`. -/
theorem eigenline_cross_ratio {q qi t u : R} (hq : q * qi = 1) (htu : t * u = -1)
    (ht : t * t = (q + qi) * (q + qi) - 1) : t = -(q ^ 2 + 1 + qi ^ 2) * u := by
  have h3 : (q + qi) * (q + qi) - 1 = q ^ 2 + 1 + qi ^ 2 := by linear_combination 2 * hq
  rw [h3] at ht
  linear_combination t * htu - u * ht

end QOU.Nuclear.LayerSpacingCrossRatio
