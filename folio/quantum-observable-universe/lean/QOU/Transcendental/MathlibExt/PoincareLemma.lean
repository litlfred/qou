import QOU.Transcendental.MathlibExt.PoincareLemma.ExistsExtDerivEq

/-!
# The Poincaré lemma on an open star-shaped set

Let `U` be an open subset of a real normed space `E`, star-shaped about `p`, and let `ω` be a
differential form on `U` with values in a Banach space.  The cone operator is

`(P ω)(x) = ∫₀¹ tⁿ ω(p + t(x - p))(x - p, ·) dt`,

for `ω` of degree `n + 1`.  This file proves the homotopy formula `d(P ω) + P(d ω) = ω` on `U`
for forms of class `C¹`, and that `P` preserves smoothness.  So a closed form of positive degree
on `U` is exact, and a closed form of degree zero is constant.  No bound on the dimension of `E`
is used.

* `Poincare.contraction_alternatize`: contraction of an alternatisation.
* `Poincare.cone`: the cone operator.
* `Poincare.extDeriv_cone_add`: the homotopy formula.
* `Poincare.exists_extDeriv_eq`: the Poincaré lemma.

Archimedean step: T3 `Poincare.eq_of_extDeriv_eq_zero`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

variable [CompleteSpace F]

/-- On an open star-shaped set, a closed form of degree zero is constant. -/
theorem eq_of_extDeriv_eq_zero (hU : IsOpen U) (hp : StarConvex ℝ p U)
    {η : E → E [⋀^Fin 0]→L[ℝ] F} (hη : ContDiffOn ℝ 1 η U) (hd : ∀ x ∈ U, extDeriv η x = 0)
    {x : E} (hx : x ∈ U) : η x = η p := by
  rw [← sub_eq_zero, ← cone_extDeriv_zero hU hp hη hx]
  refine (intervalIntegral.integral_congr (g := fun _ => 0) fun t ht => ?_).trans
    intervalIntegral.integral_zero
  rw [uIcc_of_le zero_le_one] at ht
  simp only [coneIntegrand]
  rw [hd _ (ray_mem hp hx ht)]
  simp

end MathlibExt.Poincare
