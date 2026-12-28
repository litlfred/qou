import QOU.Transcendental.MassTheory.IdealTetSimplex.IsHyperbolicCoverOfHomeomorph

/-!
# Ideal tetrahedra as simplices: `IsHyperbolicOfFiniteVolume.of_homeomorph`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `IsHyperbolicOfFiniteVolume.of_homeomorph`
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume

/-- **A homeomorphism carries a complete hyperbolic structure of finite volume.** -/
theorem IsHyperbolicOfFiniteVolume.of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y)
    (h : IsHyperbolicOfFiniteVolume X) : IsHyperbolicOfFiniteVolume Y := by
  obtain ⟨q, hq, F, hF, hFX, hv⟩ := h
  refine ⟨e ∘ q, hq.of_homeomorph e, F, hF, ?_, hv⟩
  rw [Set.image_comp, hFX, Set.image_univ, e.surjective.range_eq]

end QOU.HyperbolicVolume
