import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.StdBasis

/-!
# Vectors in two blocks that do not span

If fewer vectors lie in a block than its rank, the vectors of all blocks together do not span, however
many vectors the other block has. This holds over every nonzero commutative ring.
-/

namespace MathlibExt.BlockSpan

open Submodule

/-- Vectors `(v i, 0)` and `(0, w j)` in `R^a × R^b`, with fewer than `b` vectors `w j`, do not span. -/
theorem span_blocks_ne_top {R : Type*} [CommRing R] [Nontrivial R] {a b k l : ℕ} (hl : l < b)
    (v : Fin k → Fin a → R) (w : Fin l → Fin b → R) :
    span R (Set.range (fun i => ((v i, 0) : (Fin a → R) × (Fin b → R))) ∪
      Set.range fun j => ((0, w j) : (Fin a → R) × (Fin b → R))) ≠ ⊤ := by
  intro h
  have h1 : (⊤ : Submodule R (Fin b → R)) ≤ span R (Set.range w) := by
    intro x _
    have hx : ((0, x) : (Fin a → R) × (Fin b → R)) ∈ (span R (Set.range w)).comap
        (LinearMap.snd R (Fin a → R) (Fin b → R)) := by
      refine (span_le.2 ?_ : span R _ ≤ _) (h ▸ mem_top)
      rintro _ (⟨i, rfl⟩ | ⟨j, rfl⟩)
      · exact zero_mem (span R (Set.range w))
      · exact subset_span ⟨j, rfl⟩
    exact hx
  have h2 : Function.Surjective (Fintype.linearCombination R w) := by
    rw [← LinearMap.range_eq_top, Fintype.range_linearCombination]
    exact top_le_iff.1 h1
  exact absurd (le_of_fin_surjective R _ h2) (not_le.2 hl)

/-- The span of those vectors is contained in the span of `a + l` vectors. -/
theorem span_blocks_le {R : Type*} [CommRing R] {a b k l : ℕ}
    (v : Fin k → Fin a → R) (w : Fin l → Fin b → R) :
    ∃ e : Fin (a + l) → (Fin a → R) × (Fin b → R),
      span R (Set.range (fun i => ((v i, 0) : (Fin a → R) × (Fin b → R))) ∪
        Set.range fun j => ((0, w j) : (Fin a → R) × (Fin b → R))) ≤ span R (Set.range e) := by
  refine ⟨Fin.append (fun i => (Pi.single i 1, 0)) fun j => (0, w j), span_le.2 ?_⟩
  rintro _ (⟨i, rfl⟩ | ⟨j, rfl⟩)
  · have : ((v i, 0) : (Fin a → R) × (Fin b → R))
        = ∑ s, v i s • ((Pi.single s 1, 0) : (Fin a → R) × (Fin b → R)) := by
      refine Prod.ext ?_ ?_
      · rw [Prod.fst_sum]
        exact pi_eq_sum_univ' (v i)
      · rw [Prod.snd_sum]
        simp
    rw [SetLike.mem_coe]
    show ((v i, 0) : (Fin a → R) × (Fin b → R)) ∈ _
    rw [this]
    exact sum_mem fun s _ => smul_mem _ _ (subset_span ⟨Fin.castAdd l s, Fin.append_left _ _ s⟩)
  · exact subset_span ⟨Fin.natAdd a j, Fin.append_right _ _ j⟩

end MathlibExt.BlockSpan
