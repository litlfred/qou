/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Triangulation
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.Normed.Group.AddCircle

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `mem_simplex_iff`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `mem_simplex_iff`
-/

namespace MathlibExt.Rado

open Set Finset

section SimplexMembership

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- A point lies in the closed simplex on `t` exactly when its coordinates are nonnegative, vanish
outside `t`, and sum to one. -/
theorem mem_simplex_iff (t : Finset V) (x : V → ℝ) :
    x ∈ simplex t ↔ (∀ v, 0 ≤ x v) ∧ (∀ v ∉ t, x v = 0) ∧ ∑ v, x v = 1 := by
  constructor
  · intro hx
    have hsub : simplex t ⊆
        {y : V → ℝ | (∀ v, 0 ≤ y v) ∧ (∀ v ∉ t, y v = 0) ∧ ∑ v, y v = 1} := by
      refine convexHull_min ?_ ?_
      · rintro _ ⟨v, hv, rfl⟩
        refine ⟨fun w => ?_, fun w hw => ?_, ?_⟩
        · simp only [vertexVec, Pi.single_apply]; split_ifs <;> norm_num
        · have : w ≠ v := fun h => hw (h ▸ hv)
          simp [vertexVec, Pi.single_apply, this]
        · simp [vertexVec]
      · intro y hy z hz a b ha hb hab
        refine ⟨fun w => ?_, fun w hw => ?_, ?_⟩
        · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
          exact add_nonneg (mul_nonneg ha (hy.1 w)) (mul_nonneg hb (hz.1 w))
        · simp [hy.2.1 w hw, hz.2.1 w hw]
        · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
            ← Finset.mul_sum, hy.2.2, hz.2.2, mul_one, hab]
    exact hsub hx
  · rintro ⟨h0, hout, h1⟩
    have hsum : ∑ v ∈ t, x v = 1 := by
      rw [← h1, ← Finset.sum_subset (Finset.subset_univ t) (fun v _ hv => hout v hv)]
    have hx : x = ∑ v ∈ t, x v • vertexVec v := by
      funext w
      simp only [Finset.sum_apply, Pi.smul_apply, vertexVec, Pi.single_apply, smul_eq_mul,
        mul_ite, mul_one, mul_zero]
      rw [Finset.sum_ite_eq]
      split_ifs with hw
      · rfl
      · exact hout w hw
    rw [hx]
    exact (convex_convexHull ℝ _).sum_mem (fun v _ => h0 v) hsum
      (fun v hv => subset_convexHull ℝ _ ⟨v, hv, rfl⟩)

end SimplexMembership

end MathlibExt.Rado
