import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace.PoleSpaceZero

/-!
# Functions with a bounded pole at one point: `poleSpace_succ`

One step towards `exists_clear`; see `PoleSpace.lean`.

Archimedean step: T3 poleSpace_succ
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

theorem poleSpace_succ (P : X) (m : ℕ) :
    ∃ G : Mero X, poleSpace P (m + 1) ≤ poleSpace P m ⊔ Submodule.span ℂ {G} := by
  by_cases h : ∃ G ∈ poleSpace P (m + 1), G ≠ 0 ∧ ord P G = -((m : ℤ) + 1)
  · obtain ⟨G, hG, hG0, hGo⟩ := h
    refine ⟨G, fun F hF => ?_⟩
    have h1 : Near (ord P) 0 (F * G⁻¹) := by
      have := Near.mul (val P) hF.2 (g := G⁻¹) (m := m + 1)
        (.inr (by rw [(val P).inv hG0, hGo, neg_neg]))
      exact this.mono (by push_cast; omega)
    obtain ⟨c, hc⟩ := hasValues P _ h1
    have h2 : F - algebraMap ℂ _ c * G ∈ poleSpace P m := by
      constructor
      · have h3 := (poleSpace P (m + 1)).sub_mem hF ((poleSpace P (m + 1)).smul_mem c hG)
        rw [Algebra.smul_def] at h3
        exact h3.1
      · have h3 := Near.mul (val P) hc (.inr hGo.ge : Near (ord P) (-((m : ℤ) + 1)) G)
        rw [sub_mul, inv_mul_cancel_right₀ hG0] at h3
        exact h3.mono (by omega)
    refine Submodule.mem_sup.2 ⟨_, h2, algebraMap ℂ _ c * G, ?_, sub_add_cancel _ _⟩
    rw [← Algebra.smul_def]
    exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
  · push_neg at h
    refine ⟨0, fun F hF => Submodule.mem_sup_left ⟨hF.1, ?_⟩⟩
    by_cases hF0 : F = 0
    · exact .inl hF0
    · have h1 := hF.2.resolve_left hF0
      have h2 := h F hF hF0
      push_cast at h1
      exact .inr (by omega)

end CompactSurface
