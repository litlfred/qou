/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Triangulation
import Mathlib.Analysis.Convex.Star

/-!
# A face of a triangulation with its corners removed: `simplex_subset_coords`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `simplex_subset_coords`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

theorem simplex_subset_coords (s : Finset V) :
    simplex s ⊆ {x | (∀ w, 0 ≤ x w) ∧ ∀ w ∉ s, x w = 0} := by
  refine convexHull_min ?_ ?_
  · rintro _ ⟨v, hv, rfl⟩
    refine ⟨fun w => ?_, fun w hw => ?_⟩
    · simp only [vertexVec, Pi.single_apply]; split_ifs <;> norm_num
    · have : w ≠ v := fun h => hw (h ▸ hv)
      simp [vertexVec, this]
  · intro x hx y hy a b ha hb _
    refine ⟨fun w => ?_, fun w hw => ?_⟩
    · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      exact add_nonneg (mul_nonneg ha (hx.1 w)) (mul_nonneg hb (hy.1 w))
    · simp [hx.2 w hw, hy.2 w hw]

end MathlibExt.Rado
