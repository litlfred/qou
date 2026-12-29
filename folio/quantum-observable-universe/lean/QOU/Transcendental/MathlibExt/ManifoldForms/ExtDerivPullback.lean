import QOU.Transcendental.MathlibExt.ManifoldForms.DifferentiableAtPullback
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import QOU.Core.AlternationSymmetricVanish

/-!
# `ManifoldForms`, step 6 of 22: `extDeriv_pullback`

Split from `QOU.Transcendental.MathlibExt.ManifoldForms` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 extDeriv_pullback
-/


open Filter ContinuousAlternatingMap Set
open scoped Topology Manifold

namespace ManifoldForms

variable {𝕜 E E' F : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {n : ℕ} {φ : E → E'} {ω : E' → E' [⋀^Fin n]→L[𝕜] F} {x : E}


/-- **Naturality of the exterior derivative** (normed-space version): for `φ` of class `C²`
at `x` (in the sense of `minSmoothness 𝕜 2`) and `ω` differentiable at `φ x`,
`d (φ^* ω) = φ^* (d ω)` at `x`. -/
theorem extDeriv_pullback {r : WithTop ℕ∞} (hφ : ContDiffAt 𝕜 r φ x)
    (hr : minSmoothness 𝕜 2 ≤ r) (hω : DifferentiableAt 𝕜 ω (φ x)) :
    extDeriv (pullback φ ω) x = pullback φ (extDeriv ω) x := by
  have h2r : (2 : WithTop ℕ∞) ≤ r := le_minSmoothness.trans hr
  have h1 : DifferentiableAt 𝕜 φ x :=
    hφ.differentiableAt (ne_of_gt (lt_of_lt_of_le (by norm_num) h2r))
  have h2 : DifferentiableAt 𝕜 (fderiv 𝕜 φ) x :=
    (hφ.fderiv_right (m := 1) (by rw [one_add_one_eq_two]; exact h2r)).differentiableAt (by simp)
  have hsym := hφ.isSymmSndFDerivAt hr
  ext v
  rw [extDeriv_apply (differentiableAt_pullback h1 h2 hω), pullback_apply,
    extDeriv_apply hω]
  simp only [fderiv_pullback_apply_apply h1 h2 hω,
    fderiv_continuousAlternatingMap_apply_const_apply hω, smul_add, Finset.sum_add_distrib]
  rw [sum_symm_vanish (ω (φ x)) (fderiv 𝕜 φ x) (fderiv 𝕜 (fderiv 𝕜 φ) x) hsym v, add_zero]
  rfl


end ManifoldForms
