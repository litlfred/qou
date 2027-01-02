import QOU.Transcendental.MathlibExt.PoincareLemma.FderivFstConeIntegrand

/-!
# The Poincaré lemma on an open star-shaped set, step 11 of 18: `hasDerivAt_pow_smul`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.hasDerivAt_pow_smul`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

/-- The derivative in `t` of `tⁿ⁺¹ η(p + t(x - p))`. -/
theorem hasDerivAt_pow_smul (hU : IsOpen U) {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F}
    (hη : ContDiffOn ℝ 1 η U) {x : E} {t : ℝ} (h : ray p (x, t) ∈ U) :
    HasDerivAt (fun s => s ^ (n + 1) • η (ray p (x, s)))
      (t ^ (n + 1) • fderiv ℝ η (ray p (x, t)) (x - p) +
        (((n + 1 : ℕ) : ℝ) * t ^ n) • η (ray p (x, t))) t := by
  have hd : HasFDerivAt η (fderiv ℝ η (ray p (x, t))) (ray p (x, t)) :=
    ((hη.differentiableOn one_ne_zero).differentiableAt (hU.mem_nhds h)).hasFDerivAt
  exact (hasDerivAt_pow (n + 1) t).smul (hd.comp_hasDerivAt t (hasDerivAt_ray p x t))

end MathlibExt.Poincare
