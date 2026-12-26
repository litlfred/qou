import QOU.Transcendental.InformationTheory.BraidDensity.SpecialUnitary.ClLeSU

/-!
# mem tangent of trace

With all off-diagonal units, a skew operator with trace zero in each block is a tangent direction,
and it is a complex combination of brackets.

One step of `SpecialUnitary.lean`.

Archimedean step: T3 `mem_tangent_of_trace`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory

universe u

variable {V : Type u} [Fintype V] [DecidableEq V] (B : Braiding V)

variable {B}

/-- With all off-diagonal units, a skew operator with trace zero in each block is a tangent
direction, and it is a complex combination of brackets. -/
theorem mem_tangent_of_trace {n : ℕ} (hU : ∀ c, OffDiag (tanSpan B) n c) {Y : Lev B.toData n}
    (hs : star Y = -Y) (ht : ∀ c, LinearMap.trace ℂ _ (toAlg B.toData n Y c) = 0) :
    Y ∈ tangentSpace (Cl B n) ∧ Y ∈ bspan (Cl B n) := by
  have ht' : ∀ c, ∑ x, toAlg B.toData n Y c (sg x) x = 0 := fun c => by rw [← trace_eq]; exact ht c
  have h1 : toAlg B.toData n Y ∈ tanSpan B n :=
    mem_of_trace (fun c x y h => ⟨hU c x y h, diff_mem (closed_tower B) (hU c) h⟩) ht'
  rw [mem_tanSpan, AlgEquiv.symm_apply_apply] at h1
  refine ⟨mem_tangentSpace_of_mem_span h1 hs, ?_⟩
  have hbr : ∀ X ∈ tanSpan B n, ∀ X' ∈ tanSpan B n,
      X * X' - X' * X ∈ (bspan (Cl B n)).map (toAlg B.toData n).toLinearMap := by
    rintro _ ⟨X, hX, rfl⟩ _ ⟨X', hX', rfl⟩
    refine ⟨X * X' - X' * X, Submodule.subset_span ⟨X, hX, X', hX', rfl⟩, ?_⟩
    have e : toAlg B.toData n (X * X' - X' * X) =
        toAlg B.toData n X * toAlg B.toData n X' - toAlg B.toData n X' * toAlg B.toData n X := by
      rw [map_sub, map_mul, map_mul]
    exact e
  have h2 : toAlg B.toData n Y ∈ (bspan (Cl B n)).map (toAlg B.toData n).toLinearMap := by
    refine mem_of_trace (fun c x y h => ⟨?_, ?_⟩) ht'
    · have h3 := hbr _ (diff_mem (closed_tower B) (hU c) h) _ (hU c x y h)
      rw [sub_mul, mul_sub, E_mul_E, E_mul_E, E_mul_E, E_mul_E, if_pos rfl, if_neg (Ne.symm h),
        if_neg (Ne.symm h), if_pos rfl, sub_zero, zero_sub, sub_neg_eq_add, ← two_smul ℂ] at h3
      exact (Submodule.smul_mem_iff _ two_ne_zero).1 h3
    · have h3 := hbr _ (hU c x y h) _ (hU c y x (Ne.symm h))
      rwa [E_mul_E, E_mul_E, if_pos rfl, if_pos rfl] at h3
  obtain ⟨Y', h3, h4⟩ := h2
  exact (toAlg B.toData n).injective h4 ▸ h3

end QOU.PathTower
