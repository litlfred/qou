import QOU.Core.CuspLinkTriangle
import QOU.Core.CuspLinkCuspGroup
import QOU.Transcendental.HyperbolicVolume.Angled.VertexBracket
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkData

/-!
# The sides of a tile of a cusp link are in the ratio of the shape parameters

Let `z` be the shape parameter at the corner `k''` of a tile, and let `k, k', k''` be its corners in the order of `rotFace`. As
vectors around the tile, the sides opposite `k` and `k'` have the ratio `-z`.

Archimedean step: T3 tile_side_ratio
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.AngledGluing
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTiles QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkTriangle QOU.Core.CuspLinkShadow
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The ratio of two sides of a tile.** -/
theorem tile_side_ratio {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.Conditions) {c₀ : Fin n × Fin 4} {g₀ : SL2C}
    {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0) (hg₀ : linSL g₀ (D.vtx c₀) = (μ₀, 0)) (j : LinkIdx D.toGluing D.pair c₀) (k : Fin 4)
    (hk : k ≠ j.1.1.2) :
    shape D.angleOf (j.1.1.1, edgeLabel j.1.1.2 (rotFace j.1.1.2 (rotFace j.1.1.2 k))) *
        (linkVertex D.vtx g₀ j (linkEdge j.1.1.2 k).2 - linkVertex D.vtx g₀ j (linkEdge j.1.1.2 k).1) =
      -(linkVertex D.vtx g₀ j (linkEdge j.1.1.2 (rotFace j.1.1.2 k)).2 -
        linkVertex D.vtx g₀ j (linkEdge j.1.1.2 (rotFace j.1.1.2 k)).1) := by
  obtain ⟨⟨ψ, -, hpv⟩, -, hdet⟩ := D.placed_link_data hC
  obtain ⟨μ, -, hμ⟩ := link_cusp_inf D.vtx g₀ (fun i k x hx => by
    obtain ⟨d, hd, h1, -⟩ := hpv i k x hx; exact ⟨d, hd, h1⟩) hμ₀ hg₀ j
  have hc : ∀ v k : Fin 4, k ≠ v → linkEdge v k = (rotFace v (rotFace v k), rotFace v k) ∧
      linkEdge v (rotFace v k) = (k, rotFace v (rotFace v k)) ∧ v ≠ rotFace v k ∧ v ≠ rotFace v (rotFace v k) := by decide
  obtain ⟨e1, e2, n1, n2⟩ := hc _ _ hk
  rw [e1, e2]
  have hs := (shape_bracket (p := D.angleOf) (i := j.1.1.1) (fun c => by
    fin_cases c
    · exact hC.α_pos _
    · exact hC.β_pos _
    · exact hC.γ_pos _) (hC.angle_sum _) (D.g j.1.1.1) (D.t j.1.1.1)).2 _ _ hk.symm
  have hV := fun m => hC.vertex_spec j.1.1.1 m
  choose κ κ0 hκ using hV
  have hW : ∀ a b, vdet (D.vtx (j.1.1.1, a)) (D.vtx (j.1.1.1, b)) =
      κ a * κ b * bracket (D.stdVertex j.1.1.1 a) (D.stdVertex j.1.1.1 b) := fun a b => by
    simp only [vdet, PlacedIdealGluing.vtx, hκ, bracket, Pi.smul_apply, smul_eq_mul]
    ring
  change _ * (bracket (D.stdVertex j.1.1.1 _) (D.stdVertex j.1.1.1 _) * bracket (D.stdVertex j.1.1.1 _)
    (D.stdVertex j.1.1.1 _)) = -(bracket (D.stdVertex j.1.1.1 _) (D.stdVertex j.1.1.1 _) *
      bracket (D.stdVertex j.1.1.1 _) (D.stdVertex j.1.1.1 _)) at hs
  have d0 := hdet j.1.1.1 _ _ hk.symm
  have d1 := hdet j.1.1.1 _ _ n1
  have d2 := hdet j.1.1.1 _ _ n2
  have s1 := shadow_sub_mul hμ d2 d1
  have s2 := shadow_sub_mul hμ d0 d2
  simp only [linkVertex]
  refine mul_right_cancel₀ (mul_ne_zero (mul_ne_zero d2 d1) d0) ?_
  generalize shape D.angleOf _ = z at *
  rw [hW, hW, hW] at *
  generalize j.1.1.2 = v at *
  generalize rotFace v (rotFace v k) = r' at *
  generalize rotFace v k = r at *
  generalize bracket (D.stdVertex j.1.1.1 v) (D.stdVertex j.1.1.1 k) = b₀ at *
  generalize bracket (D.stdVertex j.1.1.1 v) (D.stdVertex j.1.1.1 r) = b₁ at *
  linear_combination z * (κ v * κ k * b₀) * s1 + κ v * κ r * b₁ * s2 + μ ^ 2 * κ r * κ r' * κ v * κ k * hs

end QOU.HyperbolicVolume.Angled
