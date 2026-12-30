import QOU.Transcendental.Representations.SU2Irreducibles.IntertwinersSpan

/-!
# The irreducible representations of `SU(2)` are the `V(n)`: `exists_intertwiner`

Part of `QOU.Transcendental.Representations.SU2Irreducibles`.

Archimedean step: T3 `exists_intertwiner`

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

section Main

variable [IsTopologicalGroup G] [CompactSpace G]
  {W : Type*} [AddCommGroup W] [Module ℂ W] [FiniteDimensional ℂ W] (π : Representation ℂ G W)

/-- If the only map of representations `V(n) → W` is `0`, for every `n`, then
`W = 0`. -/
theorem exists_intertwiner [Nontrivial W]
    (hπ : ∀ (φ : Module.Dual ℂ W) (w : W), Continuous fun x => φ (π x w)) :
    ∃ n, ∃ T : (Fin (n + 1) → ℂ) →ₗ[ℂ] W, T ≠ 0 ∧ ∀ x v, T (repV n (q x) v) = π x (T v) := by
  by_contra hno
  push_neg at hno
  obtain ⟨w, hw⟩ := exists_ne (0 : W)
  refine hw ((Module.forall_dual_apply_eq_zero_iff ℂ w).1 fun φ => ?_)
  rw [h.intertwiners_span π hπ φ fun n T hT => ?_, LinearMap.zero_apply]
  by_cases h0 : T = 0
  · rw [h0, LinearMap.comp_zero]
  · obtain ⟨x, v, hxv⟩ := hno n T h0
    exact absurd (hT x v) hxv

end Main

end IsSU2

end QOU.SU2
