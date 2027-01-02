import QOU.Transcendental.MathlibExt.PoincareLemma.HasDerivAtRay

/-!
# The Poincaré lemma on an open star-shaped set, step 10 of 18: `fderivFst_coneIntegrand`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.fderivFst_coneIntegrand`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

/-- The derivative of the integrand of the cone operator in the variable `x`. -/
theorem fderivFst_coneIntegrand (hU : IsOpen U) {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F}
    (hη : ContDiffOn ℝ 1 η U) {x : E} {t : ℝ} (h : ray p (x, t) ∈ U) :
    fderivFst (coneIntegrand p η) (x, t) =
      t ^ n • ((η (ray p (x, t))).curryLeft +
        t • (contract (x - p)).comp (fderiv ℝ η (ray p (x, t)))) := by
  have hd : HasFDerivAt η (fderiv ℝ η (ray p (x, t))) (ray p (x, t)) :=
    ((hη.differentiableOn one_ne_zero).differentiableAt (hU.mem_nhds h)).hasFDerivAt
  have h₁ := hasFDerivAt_slice (hU.preimage (continuous_ray p))
    (contDiffOn_coneIntegrand (p := p) hη) h
  have h₀ : HasFDerivAt (fun y => η (ray p (y, t))) ((fderiv ℝ η (ray p (x, t))).comp
      (t • ContinuousLinearMap.id ℝ E)) x :=
    HasFDerivAt.comp (g := η) (f := fun y => ray p (y, t)) x hd (hasFDerivAt_ray p x t)
  have h₄ : HasFDerivAt (fun y : E => y - p) (ContinuousLinearMap.id ℝ E) x :=
    (hasFDerivAt_id x).sub_const p
  have h₂ := ((isBoundedBilinearMap_curryLeft.hasFDerivAt (η (ray p (x, t)), x - p)).comp x
    (h₀.prodMk h₄)).const_smul (t ^ n)
  refine h₁.unique (h₂.congr_fderiv (congrArg (t ^ n • ·) ?_))
  refine ContinuousLinearMap.ext fun v => ?_
  change (η (ray p (x, t))).curryLeft v +
    (fderiv ℝ η (ray p (x, t)) (t • v)).curryLeft (x - p) = _
  rw [map_smul, curryLeft_smul]
  rfl

end MathlibExt.Poincare
