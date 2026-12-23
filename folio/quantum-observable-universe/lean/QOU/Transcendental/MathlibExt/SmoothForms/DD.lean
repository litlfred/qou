import QOU.Transcendental.MathlibExt.SmoothForms.DApply

/-!
# Smooth forms on an open set of a normed space, step 8 of 17: `d_d`

The overview is in `QOU.Transcendental.MathlibExt.SmoothForms`.

Archimedean step: T3 `SmoothForms.d_d`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

variable {E E' E'' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [NormedAddCommGroup E''] [NormedSpace ℝ E'']
  (F : Type*) [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {F} {U : Opens E} {V : Opens E'} {W : Opens E''} {n : ℕ}

theorem d_d (η : smoothForms F U n) : d (d η) = 0 := by
  ext1 x hx
  rw [d_apply _ hx, (Filter.eventuallyEq_of_mem (U.isOpen.mem_nhds hx) fun _ hy =>
    d_apply η hy).extDeriv_eq]
  exact extDeriv_extDeriv_apply (contDiffAt η hx) (minSmoothness_of_isRCLikeNormedField.trans_le
      (WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)))

end MathlibExt.SmoothForms
