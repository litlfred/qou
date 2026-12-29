/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingHasValueQuot

set_option autoImplicit false

/-!
# Values of meromorphic functions: `IsEmbedding.exists_coordinate`

Archimedean step: T3 `IsEmbedding.exists_coordinate`
-/

open Filter Topology

open scoped Manifold

namespace RiemannSurfaceField

section maps

variable {X Y : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]
  [TopologicalSpace Y] [ChartedSpace ℂ Y] [T1Space Y] [ConnectedSpace Y] [CompactSpace Y]
  {n : ℕ} {G : Y → Y → Fin n → ℂ} (hG : IsEmbedding G) {φ : X → Y} {e : MeroFun Y →ₐ[ℂ] MeroFun X}
  (he : ∀ p f, MeroFun.ordAt p (e f) = MeroFun.ordAt (φ p) f)

include hG

omit [CompactSpace Y] in
omit [T1Space Y] [ConnectedSpace Y] in
/-- At each point some quotient of two coordinates is a local coordinate. -/
theorem IsEmbedding.exists_coordinate (p : Y) : ∃ i j, G p p j ≠ 0 ∧ ∃ d : ℂ, d ≠ 0 ∧
    HasStrictDerivAt (coordFun p fun x => G p x i / G p x j) d (chartAt ℂ p p) := by
  obtain ⟨i, j, hj, hd⟩ := hG.immersion p
  have hB : coordFun p (fun x => G p x j) (chartAt ℂ p p) = G p p j := congrArg (G p · j) ((chartAt ℂ p).left_inv (mem_chart_source ℂ p))
  have hA : coordFun p (fun x => G p x i) (chartAt ℂ p p) = G p p i := congrArg (G p · i) ((chartAt ℂ p).left_inv (mem_chart_source ℂ p))
  have hB0 : coordFun p (fun x => G p x j) (chartAt ℂ p p) ≠ 0 := by rwa [hB]
  rw [← hA, ← hB] at hd
  exact ⟨i, j, hj, _, div_ne_zero hd (pow_ne_zero 2 hB0),
    ((hG.holo p i).contDiffAt.hasStrictDerivAt one_ne_zero).div ((hG.holo p j).contDiffAt.hasStrictDerivAt one_ne_zero) hB0⟩

end maps

end RiemannSurfaceField
