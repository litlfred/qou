import QOU.Transcendental.Representations.SU2Irreducibles.GeneratorsMem

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `dense_coeffs`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `dense_coeffs`

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. V
-/

set_option autoImplicit false

open TensorProduct Sl2Mod MeasureTheory SL2

namespace QOU.SU2

variable {G : Type*} [Group G] [TopologicalSpace G] (q : G →* SL2 ℂ)
variable {q}

namespace IsSU2

variable (h : IsSU2 q)
include h

/-- **The matrix coefficients of the `V(n)` are dense in `C(G)`** (Stone–Weierstrass). -/
theorem dense_coeffs [CompactSpace G] : Dense (h.coeffs : Set C(G, ℂ)) := by
  set A : StarSubalgebra ℂ C(G, ℂ) := StarAlgebra.adjoin ℂ {h.fa, h.fb} with hA
  have hle : (A : Set C(G, ℂ)) ⊆ h.coeffs := by
    have : A.toSubalgebra ≤ h.alg := by
      rw [hA, StarAlgebra.adjoin_toSubalgebra, Algebra.adjoin_le_iff]
      obtain ⟨ma, mb, md, mc⟩ := h.generators_mem
      rintro F (hF | hF)
      · rcases hF with rfl | rfl
        exacts [ma, mb]
      · rcases hF with hF | hF
        · rw [← star_star F, hF]; exact md
        · rw [← star_star F, Set.mem_singleton_iff.1 hF]; exact mc
    exact this
  refine Dense.mono hle ?_
  have hsep : A.SeparatesPoints := by
    intro x y hxy
    by_contra hne
    push_neg at hne
    have ea : (q x).a = (q y).a :=
      hne _ ⟨h.fa, StarAlgebra.subset_adjoin ℂ _ (Set.mem_insert _ _), rfl⟩
    have eb : (q x).b = (q y).b :=
      hne _ ⟨h.fb, StarAlgebra.subset_adjoin ℂ _ (Set.mem_insert_of_mem _ rfl), rfl⟩
    refine hxy (h.inj (SL2.ext ea eb ?_ ?_))
    · rw [(h.mem x).2, (h.mem y).2, eb]
    · rw [(h.mem x).1, (h.mem y).1, ea]
  have := ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints A hsep
  rw [dense_iff_closure_eq, ← StarSubalgebra.topologicalClosure_coe, this]
  rfl

end IsSU2

end QOU.SU2
