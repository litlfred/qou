import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import QOU.Transcendental.MathlibExt.LocalActionJet

/-!
# The orbit map of a local group action has constant rank, step 1 of 4: `finrank_range_eq_of_comp`

The overview is in `QOU.Transcendental.MathlibExt.LocalActionRank`.

Archimedean step: T3 `MathlibExt.LocalAction.finrank_range_eq_of_comp`
-/

namespace MathlibExt.LocalAction

open Filter Topology Module

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E]
  [NormedSpace ℝ E] {A : V × E → E} {m : V × V → V} {o : E}

/-- If `T ∘ w = u ∘ S` with `u`, `w` invertible, then `T` and `S` have the same rank. -/
theorem finrank_range_eq_of_comp {T S : V →L[ℝ] E} (u : E ≃L[ℝ] E) (w : V ≃L[ℝ] V)
    (h : T.comp (w : V →L[ℝ] V) = (u : E →L[ℝ] E).comp S) :
    finrank ℝ (LinearMap.range T.toLinearMap) = finrank ℝ (LinearMap.range S.toLinearMap) := by
  have h1 : LinearMap.range T.toLinearMap =
      (LinearMap.range S.toLinearMap).map u.toLinearEquiv.toLinearMap := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      refine ⟨S (w.symm x), ⟨_, rfl⟩, ?_⟩
      have := DFunLike.congr_fun h (w.symm x)
      change T (w (w.symm x)) = u (S (w.symm x)) at this
      rw [w.apply_symm_apply] at this
      exact this.symm
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨w x, DFunLike.congr_fun h x⟩
  rw [h1]
  exact LinearEquiv.finrank_map_eq u.toLinearEquiv _

end MathlibExt.LocalAction
