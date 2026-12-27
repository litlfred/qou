import QOU.Core.TetTileGroup
import QOU.Transcendental.HyperbolicVolume.Neumann.Statement
import QOU.Transcendental.MassTheory.ThurstonVolumeAdditivity.OfGluing
import QOU.Transcendental.MassTheory.IdealGluingQuotient.PlacedFree

/-!
# A complete gluing of placed ideal tetrahedra as a surgery

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight`.

Archimedean step: T3 Surgery.exists_ofPlaced
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex Finset QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Archimedean.IdealPoincare QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.IdealGluingCycles QOU.Core.TetTileGroup QOU.Core.DevelopedTets QOU.Core.TetHolonomy QOU.Archimedean.ThurstonVolumeAdditivity QOU.Archimedean.IdealPoincareGlobalStep _root_.BlochWignerLobachevsky

/-- **Placed ideal tetrahedra that satisfy the conditions of Poincaré's theorem** are a complete hyperbolic manifold in Neumann's sense, if the logarithms of
the shapes satisfy the gluing equations and have sum `0` along the curves of the cusps. -/
theorem Surgery.exists_ofPlaced {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hD : D.Conditions) {ι : Type*} (B : Cusps hD.wellFormed ι) {z : Fin n → ℂ}
    (hz : ∀ i, 0 < (z i).im) (h1 : ∀ i, tetAngle₁ (z i) = D.α i) (h2 : ∀ i, tetAngle₂ (z i) = D.β i) (h3 : ∀ i, tetAngle₃ (z i) = D.γ i)
    (he : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum D.toGluing (logParam z) φ = 2 * (Real.pi * I)) (hl : ∀ j, (B.l j).eval (linkCochain (logParam z)) = 0)
    (hm : ∀ j, (B.m j).eval (linkCochain (logParam z)) = 0) : ∃ M : Surgery B, M.Γ = D.pairGroup ∧ M.tiling.shape = z ∧ ∀ j, M.lam j = 0 := by
  refine ⟨{
    Γ := D.pairGroup
    countable := by
      have hr : (D.pairGroup : Set SL2C) ⊆ Prod.snd '' {x : Fin n × SL2C | D.Reach 0 x.1 x.2} := fun g hg =>
        ⟨(0, g), (reach_iff_mem_closure hD.wellFormed hD.pair_partner hD.consistent hD.connected 0 g).2 hg, rfl⟩
      exact (((countable_reach 0).image Prod.snd).mono hr).to_subtype
    free := fun γ hγ p hp e => placed_free D hD hγ hp ((QOU.Core.QuaternionPoincare.mobiusSMul_of_mem hp).symm.trans e)
    tiling := IdealTiling.ofGluing D hD rfl z hz h1 h2 h3
    pair := fun i k => ⟨D.pair i k, Subgroup.subset_closure ⟨(i, k), rfl⟩, fun a ha => ?_⟩
    mem := ⟨hz, he⟩
    lam := fun _ => 0
    filling := fun j => ⟨Or.inl ⟨hm j, hl j, rfl⟩, Or.inl ⟨hm j, hl j, rfl⟩⟩ }, rfl, rfl, fun _ => rfl⟩
  have hv : ∀ i a, vertex (IdealTiling.ofGluing D hD rfl z hz h1 h2 h3) i a = D.stdVertex i a := fun i a => by
    show stdVertexOf (D.g i) (D.t i) (tetAngle₁ (z i)) (tetAngle₃ (z i)) a = _
    rw [h1, h3]; rfl
  obtain ⟨c, hc⟩ := hD.pair_vertex i k a ha
  obtain ⟨κ, hκ, e1⟩ := hD.vertex_spec i a
  obtain ⟨κ', -, e2⟩ := hD.vertex_spec (D.partner i k).1 (D.perm i k a)
  refine ⟨κ⁻¹ * (c * κ'), fun e => ?_⟩
  rw [hv, hv]
  rw [e1, e2, Matrix.mulVec_smul] at hc
  have := congrFun hc e
  simp only [Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct, Fin.sum_univ_two] at this
  rw [mul_assoc, inv_mul_eq_div, eq_div_iff hκ, mul_assoc c]
  linear_combination this

end QOU.HyperbolicVolume.Neumann
