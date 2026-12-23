import QOU.Transcendental.MathlibExt.PoincareLemma.IntegrandIdentity

/-!
# The Poincaré lemma on an open star-shaped set, step 13 of 18: `contDiffOn_extDeriv`

The overview is in `QOU.Transcendental.MathlibExt.PoincareLemma`.

Archimedean step: T3 `Poincare.contDiffOn_extDeriv`
-/

namespace MathlibExt.Poincare

open ContinuousAlternatingMap MeasureTheory Set
open scoped Topology ContDiff

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {n : ℕ}

variable {U : Set E} {p : E}

/-- The exterior derivative of a form of class `Cᵐ` is of class `Cᵐ⁻¹`. -/
theorem contDiffOn_extDeriv (hU : IsOpen U) {m m' : WithTop ℕ∞} {k : ℕ}
    {η : E → E [⋀^Fin k]→L[ℝ] F} (hη : ContDiffOn ℝ m η U) (h : m' + 1 ≤ m) :
    ContDiffOn ℝ m' (extDeriv η) U := by
  change ContDiffOn ℝ m' (fun x => alternatizeUncurryFinCLM ℝ E F (fderiv ℝ η x)) U
  exact (alternatizeUncurryFinCLM ℝ E F).contDiff.comp_contDiffOn (hη.fderiv_of_isOpen hU h)

end MathlibExt.Poincare
