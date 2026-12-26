import QOU.Transcendental.MathlibExt.SmoothForms.PullApply

/-!
# Smooth forms on an open set of a normed space, step 11 of 17: `d_pull`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.d_pull`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

theorem d_pull {φ : E → E'} (hφ : ContDiffOn ℝ ∞ φ U) (h : MapsTo φ U V)
    (η : smoothForms F V n) : d (pull φ hφ h η) = pull φ hφ h (d η) := by
  ext1 x hx
  rw [d_apply _ hx, pull_apply _ _ _ hx, d_apply _ (h hx),
    show extDeriv (pull φ hφ h η).1 x = _ from
      (ofFun_eventuallyEq (contDiffOn_pull hφ h η) hx).extDeriv_eq]
  exact extDeriv_pullback (hφ.contDiffAt (U.isOpen.mem_nhds hx)) (minSmoothness_of_isRCLikeNormedField.trans_le
      (WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)))
    (differentiableAt η (h hx))

end MathlibExt.SmoothForms
