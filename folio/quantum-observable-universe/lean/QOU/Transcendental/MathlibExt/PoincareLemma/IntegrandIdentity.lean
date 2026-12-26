import QOU.Transcendental.MathlibExt.PoincareLemma.HasDerivAtPowSmul

/-!
# The Poincaré lemma on an open star-shaped set, step 12 of 18: `integrand_identity`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.integrand_identity`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

/-- The pointwise identity behind the homotopy formula. -/
theorem integrand_identity (hU : IsOpen U) {η : E → E [⋀^Fin (n + 1)]→L[ℝ] F}
    (hη : ContDiffOn ℝ 1 η U) {x : E} {t : ℝ} (h : ray p (x, t) ∈ U) :
    alternatizeUncurryFinCLM ℝ E F (fderivFst (coneIntegrand p η) (x, t)) +
        coneIntegrand p (extDeriv η) (x, t) =
      t ^ (n + 1) • fderiv ℝ η (ray p (x, t)) (x - p) +
        (((n + 1 : ℕ) : ℝ) * t ^ n) • η (ray p (x, t)) := by
  rw [fderivFst_coneIntegrand hU hη h, map_smul, map_add, map_smul]
  simp only [alternatizeUncurryFinCLM_apply, coneIntegrand, extDeriv]
  rw [contraction_alternatize]
  have h' : alternatizeUncurryFin (η (ray p (x, t))).curryLeft =
      ((n + 1 : ℕ) : ℝ) • η (ray p (x, t)) := by
    rw [Nat.cast_smul_eq_nsmul]
    exact alternatizeUncurryFin_curryLeft _
  rw [h']
  module

end MathlibExt.Poincare
