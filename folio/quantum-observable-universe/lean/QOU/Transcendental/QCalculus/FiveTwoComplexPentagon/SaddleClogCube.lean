import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtPentagonSumSndOfRegion

/-!
# `FiveTwoComplexPentagon`, step 28 of 45: `saddle_clog_cube`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 saddle_clog_cube
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Unconditional

end Unconditional
section SaddleStructure

/-! The saddle cubic's algebra (`saddle_to_plastic`, `plastic_of_saddle`,
`saddle_of_plastic`, `pentagon_arg_reciprocal`, `saddle_arg_cube`, `saddle_arg_cube'`,
`saddle_pair_rel`, `one_sub_mul_third`, `saddle_argThree_add_eq_one`,
`saddle_sq_eq_one_sub_cube`) is proved over a commutative ring in
`QOU.Core.FiveTwoSaddleCubic`, with explicit inverses in place of division, and re-exported
here under the same names. The `ℂ` field forms read off with `div_eq_mul_inv` and
`mul_inv_cancel₀`. -/

export QOU.Core.FiveTwoSaddleCubic (cubic_of_vieta saddle_to_plastic plastic_of_saddle
  saddle_of_plastic pentagon_arg_reciprocal saddle_arg_cube saddle_arg_cube' saddle_pair_rel
  one_sub_mul_third saddle_argThree_cleared saddle_argThree_add_eq_one
  saddle_sq_eq_one_sub_cube)

/-! ### What the theorem says at the 5₂ pair it reaches

At `(y₃, y₁)` — the saddle cubic's real root against a complex one, the one pair
`pentagonSum_eq_pi_sq_div_two` covers — the five arguments are not generic. Every
statement below is an **exact** algebraic identity, verified symbolically before
being written down and recorded numerically to 60 dps in
`computations/probes/qbeta_5two_route55_saddle_is_plastic_probe.py`.

The first is the one that matters, and it is not about the pentagon at all:

    ((y−1)/y)³ − (y−1)/y + 1 = (y³ − 2y² + 3y − 1) / y³

an identity of *rational functions*, no reduction modulo anything. So the
anharmonic map `y ↦ 1 − 1/y` carries the 5₂ saddle cubic **onto** `X³ − X + 1`,
whose roots are the negatives of the plastic numbers. The saddle orbit and the
plastic orbit are one orbit of the anharmonic group `⟨z ↦ 1−z, z ↦ 1/z⟩`.

⚠ **That is a negative for the rank programme**, and it should be read as one.
Routes 41, 47 and 48 closed their alphabets under exactly `1−z` and `1/z`, so
every relation the pentagon produces at `(y₃, y₁)` was already inside those
alphabets — and their rank gap was exactly 1 every time. The new theorem does not
add rank. What it does is *explain* why the plastic tower kept surfacing in
Routes 40–48: it was never a coincidence, it is the same orbit.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/

/-- **Link G3's branch pinning, assembled.** `saddle_arg_cube'` gives
`a₃³·y₁ = −y₃`; `MathlibExt.clog_cube_mul` turns that into

    3·log a₃ + log y₁ = log y₃ + iπ

with **no** branch correction, given only three crude sign conditions on the
arguments. Those three are what remains of Route 58's link G3 — facts about the
specific algebraic numbers (`Re a₃ = 1/2 > 0`, `Im a₃ > 0`, `Im y₁ > 0`), not
about dilogarithms.

⚠ Stated with the sign conditions as hypotheses. They are **not** discharged
here. -/
theorem saddle_clog_cube {a : ℂ} {t : ℝ} (ht : 0 < t)
    (hR : a ^ 2 * (t : ℂ) + a * (t : ℂ) ^ 2 - 2 * (a * (t : ℂ)) + 1 = 0)
    (hC : (t : ℂ) ^ 3 - 2 * (t : ℂ) ^ 2 + 3 * (t : ℂ) - 1 = 0)
    (hne : (1 : ℂ) - (t : ℂ) * a ≠ 0) (ha : a ≠ 0)
    (ha0 : (1 - (t : ℂ)) / (1 - (t : ℂ) * a) ≠ 0)
    (harg1 : 0 ≤ ((1 - (t : ℂ)) / (1 - (t : ℂ) * a)).arg)
    (harg2 : ((1 - (t : ℂ)) / (1 - (t : ℂ) * a)).arg ≤ Real.pi / 2)
    (hbarg : 0 ≤ a.arg) :
    3 * Complex.log ((1 - (t : ℂ)) / (1 - (t : ℂ) * a)) + Complex.log a
      = ((Real.log t : ℝ) : ℂ) + (Real.pi : ℂ) * Complex.I := by
  refine clog_cube_mul ha0 ha ht ?_ harg1 harg2 hbarg
  rw [show ((1 - (t : ℂ)) / (1 - (t : ℂ) * a)) ^ 3 * a = -(t : ℂ) by
    simpa only [div_eq_mul_inv] using saddle_arg_cube' hR hC (mul_inv_cancel₀ hne)]
  push_cast
  ring

end SaddleStructure
end QOU.QBeta.FiveTwoComplexPentagon
