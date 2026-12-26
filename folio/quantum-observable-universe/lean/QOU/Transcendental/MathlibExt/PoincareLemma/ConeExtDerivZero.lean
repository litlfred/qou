import QOU.Transcendental.MathlibExt.PoincareLemma.ExtDerivConeAdd

/-!
# The Poincaré lemma on an open star-shaped set, step 16 of 18: `cone_extDeriv_zero`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.cone_extDeriv_zero`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

variable [CompleteSpace F]

/-- The homotopy formula in degree zero: `P(d f) = f - f(p)`. -/
theorem cone_extDeriv_zero (hU : IsOpen U) (hp : StarConvex ℝ p U)
    {η : E → E [⋀^Fin 0]→L[ℝ] F} (hη : ContDiffOn ℝ 1 η U) {x : E} (hx : x ∈ U) :
    cone p (extDeriv η) x = η x - η p := by
  have hxW (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) := ray_mem hp hx ht
  have hd : ContDiffOn ℝ 0 (extDeriv η) U :=
    contDiffOn_extDeriv hU hη (by simp)
  have hi := intervalIntegrable_slice (contDiffOn_coneIntegrand (p := p) hd).continuousOn hxW
  have hG (t : ℝ) (ht : t ∈ uIcc (0 : ℝ) 1) :
      HasDerivAt (fun s => η (ray p (x, s))) (coneIntegrand p (extDeriv η) (x, t)) t := by
    rw [uIcc_of_le zero_le_one] at ht
    have h₁ : HasFDerivAt η (fderiv ℝ η (ray p (x, t))) (ray p (x, t)) :=
      ((hη.differentiableOn one_ne_zero).differentiableAt (hU.mem_nhds (hxW t ht))).hasFDerivAt
    refine (h₁.comp_hasDerivAt t (hasDerivAt_ray p x t)).congr_deriv ?_
    ext v
    have hv (e : E) : Fin.tail (Matrix.vecCons e v) = v := rfl
    simp [coneIntegrand, extDeriv, alternatizeUncurryFin_apply, hv]
  refine (intervalIntegral.integral_eq_sub_of_hasDerivAt hG hi).trans ?_
  simp [ray]

end MathlibExt.Poincare
