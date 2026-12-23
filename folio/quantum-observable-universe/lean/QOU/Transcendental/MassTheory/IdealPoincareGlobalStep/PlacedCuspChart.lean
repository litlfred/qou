/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetStar

/-!
# The developed tetrahedra round a cusp, seen with the cusp at `∞`

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem, `j` a developed
tetrahedron and `m` one of its vertices. Some `G₀ ∈ SL(2, ℂ)` puts that vertex at `∞`. In this
frame every developed tetrahedron round the cusp is a **chimney**: the points of `ℍ³` over its
positively oriented link triangle and not below a hemisphere, whose form vanishes at the three
link vertices. A face of `j` other than `m` is strictly positive at a point exactly when the
shadow of the point is strictly inside the corresponding side of the link triangle; at every
point one of the three is (`QOU.Core.CuspFrame.exists_edge_pos`).

Archimedean step: T3 placed_cusp_chart

-- Ref: [thurston1978] Ch. 4 (near a cusp the developed tetrahedra are chimneys over the
-- developed cusp link)
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup QOU.Core.CuspWalk
open QOU.Core.CuspLinkShadow QOU.Core.CuspLinkTriangle QOU.Core.DevelopedTets
open QOU.Core.CuspChimney QOU.Core.CuspFrame QOU.Core.IdealTetSideForms
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **The developed tetrahedra round a cusp are chimneys over the developed cusp link.** -/
theorem placed_cusp_chart {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    (j : TetIdx D.toGluing D.pair 0) (m : Fin 4) :
    ∃ G₀ : SL2C, ∃ B : LinkIdx D.toGluing D.pair (j.1.1, m) → HermForm ℝ,
      (∀ k : LinkIdx D.toGluing D.pair (j.1.1, m), LinkOriented D.vtx (G₀ * j.1.2) k) ∧
      (∀ k, Horiz (B k).β ∧ 0 < (B k).A ∧
        ∀ a, a ≠ k.1.1.2 → qb (B k) (linkVertex D.vtx (G₀ * j.1.2) k a, 1) = 0) ∧
      (∀ (k : LinkIdx D.toGluing D.pair (j.1.1, m)) p, p ∈ upperHalf →
        (p ∈ tetTile D.stdForms D.g G₀ (cuspTet (c₀ := (j.1.1, m)) j.2 k) ↔
          (⟨p 0, p 1⟩ : ℂ) ∈ linkTile D.vtx (G₀ * j.1.2) k ∧ 0 ≤ (B k).eval (emb p))) ∧
      (∀ p, p ∈ upperHalf → (0 < (B ⟨((j.1.1, m), 1), CuspReach.base⟩).eval (emb p) ↔
        0 < (pullSL (D.stdForms j.1.1 m) (G₀ * j.1.2 * D.g j.1.1)⁻¹).eval (emb p))) ∧
      ∀ p, p ∈ upperHalf → ∃ f, f ≠ m ∧
        0 < (pullSL (D.stdForms j.1.1 f) (G₀ * j.1.2 * D.g j.1.1)⁻¹).eval (emb p) := by
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, hform, hdet⟩ := D.placed_link_data hC
  have hpv' : ∀ i k x, x ≠ k → ∃ d : ℂ, linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
        d ^ 2 * ψ ((D.partner i k).1, D.perm i k x) = ψ (i, x) := fun i k x hx => by
    obtain ⟨d, -, h1, h2⟩ := hpvψ i k x hx; exact ⟨d, h1, h2⟩
  have hor0 : ∀ (i : Fin n) (H : SL2C) (m : Fin 4) (μ : ℂ), μ ≠ 0 →
      linSL H (D.vtx (i, m)) = (μ, 0) →
      0 < cross (shadow (linSL H (D.vtx (i, (linkCorners m).2.1))) -
          shadow (linSL H (D.vtx (i, (linkCorners m).1))))
        (shadow (linSL H (D.vtx (i, (linkCorners m).2.2))) -
          shadow (linSL H (D.vtx (i, (linkCorners m).1)))) := by
    intro i H m μ hμ hm
    obtain ⟨κ, hκ, hvk⟩ := hform i
    simp only [hvk] at hm ⊢
    exact placed_link_tile_oriented (D.g _) H (D.t _) (D.α _) (D.β _) (D.γ _)
      (hC.α_pos _) (hC.β_pos _) (hC.γ_pos _) (hC.angle_sum _) κ hκ m μ hμ hm
  obtain ⟨⟨i, h⟩, hr⟩ := j
  have hlin0 : linSL h (D.vtx (i, m)) ≠ 0 := by
    intro h0
    obtain ⟨m', hm'⟩ : ∃ m', m' ≠ m := ⟨m + 1, by simp⟩
    apply hdet i m m' hm'.symm
    rw [← vdet_linSL h, h0]; simp [vdet]
  obtain ⟨G₀, μ₀, hμ₀, hG₀⟩ := exists_linSL_inf hlin0
  have hg₀ : linSL (G₀ * h) (D.vtx (i, m)) = (μ₀, 0) := by rw [linSL_mul, hG₀]
  have hinf : ∀ k : LinkIdx D.toGluing D.pair (i, m), ∃ μ : ℂ, μ ≠ 0 ∧
      linSL (G₀ * h * k.1.2) (D.vtx (k.1.1.1, k.1.1.2)) = (μ, 0) :=
    fun k => link_cusp_inf D.vtx (G₀ * h) ψ hψ0 hpv' hμ₀ hg₀ k
  refine ⟨G₀, fun k => pullSL (D.stdForms k.1.1.1 k.1.1.2) (G₀ * h * k.1.2 * D.g k.1.1.1)⁻¹,
    fun k => ?_, fun k => ?_, fun k p hp => ?_, fun p _ => ?_, fun p _ => ?_⟩
  · obtain ⟨μ, hμ, hμk⟩ := hinf k
    exact hor0 _ _ _ μ hμ hμk
  · obtain ⟨μ, hμ, hμk⟩ := hinf k
    exact placed_bottom_face D hC k.1.1.1 (G₀ * h * k.1.2) hμk _ rfl
  · obtain ⟨μ, hμ, hμk⟩ := hinf k
    have hc := (chimney_iff
      (fun f => pullSL (D.stdForms k.1.1.1 f) (G₀ * h * k.1.2 * D.g k.1.1.1)⁻¹)
      (fun x => shadow (linSL (G₀ * h * k.1.2) (D.vtx (k.1.1.1, x)))) k.1.1.2
      (hor0 _ _ _ μ hμ hμk) (fun f hf => placed_vertical_face D hC k.1.1.1 (G₀ * h * k.1.2)
        (Ne.symm hf) hμ hμk) p).1
    have hframe : G₀ * (cuspTet (c₀ := (i, m)) hr k).1.2 * D.g (cuspTet (c₀ := (i, m)) hr k).1.1 =
        G₀ * h * k.1.2 * D.g k.1.1.1 := by simp [cuspTet, mul_assoc]
    simp only [tetTile, Set.mem_setOf_eq, hframe]
    constructor
    · rintro ⟨-, hall⟩
      exact ⟨hc.1 fun f _ => hall f, hall _⟩
    · rintro ⟨hz, hb⟩
      refine ⟨hp, fun f => ?_⟩
      by_cases hf : f = k.1.1.2
      · subst hf; exact hb
      · exact hc.2 hz f hf
  · simp only [mul_one]
  · have hor₁ := hor0 i (G₀ * h) m μ₀ hμ₀ hg₀
    obtain ⟨k, hk, hkpos⟩ := exists_edge_pos (fun x => shadow (linSL (G₀ * h) (D.vtx (i, x)))) m
      hor₁ ⟨p 0, p 1⟩
    obtain ⟨c, N, hc, hN, hev⟩ := placed_vertical_face D hC i (G₀ * h) (Ne.symm hk) hμ₀ hg₀
    have hek := edge_cross_pos (fun x => shadow (linSL (G₀ * h) (D.vtx (i, x)))) m hor₁ k hk
    have h1 : 0 < c * (pullSL (D.stdForms i k) (G₀ * h * D.g i)⁻¹).eval (emb p) := by
      change 0 < c * (pullSL (tetForms _ _ _ k) (G₀ * h * D.g i)⁻¹).eval (emb p)
      rw [hev p, ← mul_assoc]
      exact mul_pos (mul_pos hN hek) hkpos
    exact ⟨k, hk, pos_of_mul_pos_right h1 hc.le⟩

end QOU.Archimedean.IdealPoincareGlobalStep
