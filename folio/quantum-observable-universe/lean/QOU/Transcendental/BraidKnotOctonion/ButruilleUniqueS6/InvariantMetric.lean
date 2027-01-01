import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6.DotEExt

/-!
# The invariant structure of `S⁶` is unique, step 7 of 9: `invariant_metric`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.invariant_metric`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped Manifold ContDiff Topology

open MathlibExt.CrossSeven

variable {S : NKStructure charted.Space}
  (hS : ∀ h : G2, IsNKMap S S fun y : charted.Space => h • y)

include hS in
/-- An invariant metric is a multiple of the round metric. -/
theorem invariant_metric : ∃ c : ℝ, 0 < c ∧ ∀ x v w, S.g x v w = c * dotE v w := by
  obtain ⟨a, b, h⟩ := bilin_stabiliser (B := S.g charted.base) fun g hg v w => by
    have h1 := (hS (charted.sec charted.base * g * (charted.sec charted.base)⁻¹)).2.1
      charted.base v w
    rw [(charted.mfderiv_stabiliser hg).2] at h1
    beta_reduce at h1
    rw [(charted.mfderiv_stabiliser hg).1] at h1
    exact h1
  have h1 (v w : E6) : S.g charted.base v w = a * dotE v w := by
    have h2 := h v w
    have h3 := h w v
    rw [S.g_symm, dotE_symm w v, dotE_J₀ w v, dotE_symm w] at h3
    linear_combination (h2 + h3) / 2
  let v₀ : E6 := tl (Pi.single 1 1)
  have hv : v₀ ≠ 0 := fun h0 => by
    have := congrFun (congrArg WithLp.ofLp h0) 0
    simp [v₀, tl] at this
  refine ⟨a, ?_, fun x v w => (invariant_g hS x v w).trans (h1 v w)⟩
  have h2 := S.g_pos charted.base v₀ hv
  rw [h1] at h2
  exact (mul_pos_iff_of_pos_right (dotE_pos hv)).mp h2

end QOU.Eightfold.ButruilleNK.S6
