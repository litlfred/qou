/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Punctured.SumEqOneOfMemSimplex

/-!
# A face of a triangulation with its corners removed: `eq_vertexVec_of_one_le`

One step of `QOU.Transcendental.MathlibExt.Rado.Punctured`.

Archimedean step: T3 `eq_vertexVec_of_one_le`
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

variable {V : Type*} [DecidableEq V]

/-- A point of a simplex with coordinate one at `v` is the corner `e_v`. -/
theorem eq_vertexVec_of_one_le [Fintype V] {s : Finset V} {x : V → ℝ} (hx : x ∈ simplex s)
    {v : V} (hv : 1 ≤ x v) : x = vertexVec v := by
  have hnn := (simplex_subset_coords s hx).1
  have hsum := sum_eq_one_of_mem_simplex hx
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ v)] at hsum
  have hrest : ∑ w ∈ Finset.univ.erase v, x w = 0 := by
    have := Finset.sum_nonneg (fun w (_ : w ∈ Finset.univ.erase v) => hnn w); linarith
  have hzero := (Finset.sum_eq_zero_iff_of_nonneg (fun w _ => hnn w)).1 hrest
  funext w
  by_cases hw : w = v
  · subst hw; simp [vertexVec]; linarith
  · simp [vertexVec, Pi.single_apply, hw, hzero w (Finset.mem_erase.2 ⟨hw, Finset.mem_univ _⟩)]

end MathlibExt.Rado
