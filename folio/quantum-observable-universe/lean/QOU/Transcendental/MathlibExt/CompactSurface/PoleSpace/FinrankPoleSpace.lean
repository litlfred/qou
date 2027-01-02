import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace.PoleSpaceSucc

/-!
# Functions with a bounded pole at one point: `finrank_poleSpace`

One step towards `exists_clear`; see `PoleSpace.lean`.

Archimedean step: T3 finrank_poleSpace
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch Polynomial
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

-- the module structure on `Mero X` is only found up to unfolding of its field structure
set_option backward.isDefEq.respectTransparency false in
/-- **The space of functions with one pole of order at most `m` has dimension at most `m + 1`.** -/
theorem finrank_poleSpace (P : X) (m : ℕ) :
    FiniteDimensional ℂ (poleSpace P m) ∧ Module.finrank ℂ (poleSpace P m) ≤ m + 1 := by
  induction m with
  | zero =>
    haveI := Submodule.finiteDimensional_of_le (poleSpace_zero P)
    exact ⟨inferInstance, (Submodule.finrank_mono (poleSpace_zero P)).trans
      (finrank_span_singleton one_ne_zero).le⟩
  | succ m ih =>
    obtain ⟨h1, h2⟩ := ih
    obtain ⟨G, hG⟩ := poleSpace_succ P m
    refine ⟨Submodule.finiteDimensional_of_le hG, (Submodule.finrank_mono hG).trans ?_⟩
    refine (Submodule.finrank_add_le_finrank_add_finrank _ _).trans (add_le_add h2 ?_)
    refine (finrank_span_le_card _).trans ?_
    simp

end CompactSurface
