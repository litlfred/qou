/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspNearVertex
import QOU.Core.PoincareHeight
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetStar
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetConnected

/-!
# A developed tetrahedron with its four cusps cut off is compact

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem and `j` a
developed tetrahedron. For each vertex `v` of `j` choose a frame `G v` that puts `v` at `∞`.
Then for any heights `T v`, the part of the tetrahedron where every height
`(G v · y)₂` is at most `T v` is compact. This is the thick part of the global step: the rest
of the tetrahedron lies high in one of its cusps, where `placed_cusp_section` gives sections.

Proof, in the frame `G 0` (vertex `0` at `∞`): the tetrahedron is the chimney over its link
triangle `a b c`, cut off below by the hemisphere through `a, b, c`.

* Horizontally, the chimney lies over the triangle, which is bounded
  (`QOU.Core.CuspNearVertex.tri_coord_bound`); its height is at most `T 0`.
* The frame `M_v = G v · (G 0)⁻¹` sends the vertex `x_v ∈ {a, b, c}` to `∞`, so
  `M_v 1 0 · x_v + M_v 1 1 = 0`, and the height formula
  (`QOU.Core.PoincareHeight.poincareExt_height`) turns `(M_v q)₂ ≤ T v` into
  `t ≤ κ (|z − x_v|² + t²)`: the point is outside a horoball at `x_v`.
* Then `QOU.Core.CuspNearVertex.chimney_low_near_vertex` gives a positive lower bound `δ` on
  the height `t`.

So in the frame `G 0` the thick part lies in a closed box inside `ℍ³`; moved back by `(G 0)⁻¹`
it lies in a compact set, and it is closed.

Archimedean step: T3 placed_thick_compact

-- Ref: [thurston1978] Ch. 4 (an ideal tetrahedron minus horoball neighbourhoods of its
-- vertices is compact); [ratcliffe] §10.4, §11.2
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup QOU.Core.CuspWalk
open QOU.Core.CuspLinkShadow QOU.Core.CuspLinkTriangle QOU.Core.DevelopedTets
open QOU.Core.CuspChimney QOU.Core.CuspFrame QOU.Core.IdealTetSideForms
open QOU.Core.CuspNearVertex QOU.Core.PoincareHeight
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Archimedean.IdealPoincareFaceStep

/-- **A developed tetrahedron with its four cusps cut off is compact.** -/
theorem placed_thick_compact {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    (j : TetIdx D.toGluing D.pair 0) (G : Fin 4 → SL2C)
    (hG : ∀ v, ∃ μ : ℂ, μ ≠ 0 ∧ linSL (G v * j.1.2) (D.vtx (j.1.1, v)) = (μ, 0))
    (T : Fin 4 → ℝ) :
    IsCompact {y : ↥(upperHalf : Set (Fin 3 → ℝ)) | y ∈ D.devTile j ∧
      ∀ v, poincareExt (G v : SL2C) y.1 2 ≤ T v} := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, hform, hdet⟩ := D.placed_link_data hC
  have hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) := fun i k x hx => by
    obtain ⟨d, hd, h1, -⟩ := hpvψ i k x hx; exact ⟨d, hd, h1⟩
  have hpv' : ∀ i k x, x ≠ k → ∃ d : ℂ, linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
        d ^ 2 * ψ ((D.partner i k).1, D.perm i k x) = ψ (i, x) := fun i k x hx => by
    obtain ⟨d, -, h1, h2⟩ := hpvψ i k x hx; exact ⟨d, h1, h2⟩
  have hβ : ∀ i k, Horiz (D.stdForms i k).β := fun i k => horiz_tetForms_β _ _ _ k
  have hfs : FaceStep D.toGluing D.pair D.stdForms D.g := fun i k p hp =>
    faceStep_of_conditions D hC.toEdgeConditions i k hp
  -- every vertex vector is nonzero
  have hv0 : ∀ i m, D.vtx (i, m) ≠ 0 := by
    intro i m h0
    obtain ⟨m', hm'⟩ : ∃ m', m' ≠ m := ⟨m + 1, by simp⟩
    apply hdet i m m' hm'.symm
    rw [h0]; simp [vdet]
  -- **the chimney picture** of a developed tetrahedron with its vertex `m` at `∞`
  have frame : ∀ (i : Fin n) (H : SL2C) (m : Fin 4) (μ : ℂ), μ ≠ 0 →
      linSL H (D.vtx (i, m)) = (μ, 0) →
      0 < cross (shadow (linSL H (D.vtx (i, (linkCorners m).2.1))) -
          shadow (linSL H (D.vtx (i, (linkCorners m).1))))
        (shadow (linSL H (D.vtx (i, (linkCorners m).2.2))) -
          shadow (linSL H (D.vtx (i, (linkCorners m).1)))) ∧
      ∀ p : Fin 3 → ℝ,
        ((∀ k, k ≠ m → 0 ≤ (pullSL (D.stdForms i k) (H * D.g i)⁻¹).eval (emb p)) ↔
          (⟨p 0, p 1⟩ : ℂ) ∈ tri (shadow (linSL H (D.vtx (i, (linkCorners m).1))))
            (shadow (linSL H (D.vtx (i, (linkCorners m).2.1))))
            (shadow (linSL H (D.vtx (i, (linkCorners m).2.2))))) ∧
        ((∀ k, k ≠ m → 0 < (pullSL (D.stdForms i k) (H * D.g i)⁻¹).eval (emb p)) ↔
          (⟨p 0, p 1⟩ : ℂ) ∈ triInt (shadow (linSL H (D.vtx (i, (linkCorners m).1))))
            (shadow (linSL H (D.vtx (i, (linkCorners m).2.1))))
            (shadow (linSL H (D.vtx (i, (linkCorners m).2.2))))) := by
    intro i H m μ hμ hm
    have hor : 0 < cross (shadow (linSL H (D.vtx (i, (linkCorners m).2.1))) -
          shadow (linSL H (D.vtx (i, (linkCorners m).1))))
        (shadow (linSL H (D.vtx (i, (linkCorners m).2.2))) -
          shadow (linSL H (D.vtx (i, (linkCorners m).1)))) := by
      obtain ⟨κ, hκ, hvk⟩ := hform i
      simp only [hvk] at hm ⊢
      exact placed_link_tile_oriented (D.g _) H (D.t _) (D.α _) (D.β _) (D.γ _)
        (hC.α_pos _) (hC.β_pos _) (hC.γ_pos _) (hC.angle_sum _) κ hκ m μ hμ hm
    refine ⟨hor, fun p => chimney_iff (fun k => pullSL (D.stdForms i k) (H * D.g i)⁻¹)
      (fun x => shadow (linSL H (D.vtx (i, x)))) m hor (fun k hk => ?_) p⟩
    exact placed_vertical_face D hC.toEdgeConditions i H (Ne.symm hk) hμ hm
  have hlin0 : ∀ (H : SL2C) i m, linSL H (D.vtx (i, m)) ≠ 0 := by
    intro H i m h0
    obtain ⟨m', hm'⟩ : ∃ m', m' ≠ m := ⟨m + 1, by simp⟩
    apply hdet i m m' hm'.symm
    rw [← vdet_linSL H, h0]; simp [vdet]
  obtain ⟨⟨i, h⟩, hr⟩ := j
  obtain ⟨μ₀, hμ₀, hG0⟩ := hG 0
  obtain ⟨hor, hchim⟩ := frame i (G 0 * h) 0 μ₀ hμ₀ hG0
  set a₁ := (linkCorners 0).1
  set a₂ := (linkCorners 0).2.1
  set a₃ := (linkCorners 0).2.2
  obtain ⟨hn₁, hn₂, hn₃⟩ := linkCorners_ne 0
  set s : Fin 4 → ℂ := fun x => shadow (linSL (G 0 * h) (D.vtx (i, x))) with hs
  set B := pullSL (D.stdForms i 0) (G 0 * h * D.g i)⁻¹ with hB
  obtain ⟨hβB, hAB, hqB⟩ := placed_bottom_face D hC.toEdgeConditions i (G 0 * h) hG0 B rfl
  -- the finite vertices
  have hfin : ∀ v, v ≠ 0 → (linSL (G 0 * h) (D.vtx (i, v))).2 ≠ 0 := by
    intro v hv h0
    apply hdet i 0 v (Ne.symm hv)
    rw [← vdet_linSL (G 0 * h), hG0]
    simp [vdet, h0]
  -- the frame `M v = G v (G 0)⁻¹` sends the vertex `v` to `∞`
  set M : Fin 4 → SL2C := fun v => G v * (G 0)⁻¹ with hM
  have hMs : ∀ v, v ≠ 0 → (M v : SL2C) 1 0 * s v + (M v : SL2C) 1 1 = 0 := by
    intro v hv
    obtain ⟨μ, -, hGv⟩ := hG v
    have e : linSL (G v * h) (D.vtx (i, v)) = linSL (M v) (linSL (G 0 * h) (D.vtx (i, v))) := by
      rw [← linSL_mul, hM]; congr 1; group
    rw [hGv] at e
    have e2 := congrArg Prod.snd e
    set u := linSL (G 0 * h) (D.vtx (i, v)) with hu
    have hu2 := hfin v hv
    simp only [linSL, QOU.Core.IdealFaceForm.lin] at e2
    have : ((M v : SL2C) 1 0 * s v + (M v : SL2C) 1 1) * u.2 = 0 := by
      simp only [hs, shadow, ← hu]
      rw [add_mul, mul_assoc, mul_assoc, inv_mul_cancel₀ hu2, mul_one]
      exact e2.symm
    exact (mul_eq_zero.mp this).resolve_right hu2
  -- one horoball constant for the three finite vertices
  set κ : ℝ := ∑ v, max (T v) 0 * Complex.normSq ((M v : SL2C) 1 0) with hκ
  have hκ0 : 0 ≤ κ := Finset.sum_nonneg fun v _ => mul_nonneg (le_max_right _ _)
    (Complex.normSq_nonneg _)
  have hhoro : ∀ v, v ≠ 0 → ∀ q ∈ upperHalf, poincareExt (M v : SL2C) q 2 ≤ T v →
      q 2 ≤ κ * (Complex.normSq (⟨q 0, q 1⟩ - s v) + q 2 ^ 2) := by
    intro v hv q hq hT
    have hH := poincareExt_height (M v) hq
    have hpos : 0 < poincareExt (M v : SL2C) q 2 := poincareExt_mapsTo (M v).2 hq
    have e : (M v : SL2C) 1 0 * ⟨q 0, q 1⟩ + (M v : SL2C) 1 1 =
        (M v : SL2C) 1 0 * (⟨q 0, q 1⟩ - s v) := by
      linear_combination hMs v hv
    rw [e, Complex.normSq_mul] at hH
    set N := Complex.normSq ((M v : SL2C) 1 0)
    set W := Complex.normSq (⟨q 0, q 1⟩ - s v) + q 2 ^ 2 with hW
    have hW0 : 0 ≤ W := by rw [hW]; exact add_nonneg (Complex.normSq_nonneg _) (sq_nonneg _)
    have hN0 : 0 ≤ N := Complex.normSq_nonneg _
    have h1 : q 2 = poincareExt (M v : SL2C) q 2 * N * W := by rw [← hH]; ring
    have h2 : poincareExt (M v : SL2C) q 2 * N * W ≤ max (T v) 0 * N * W := by
      apply mul_le_mul_of_nonneg_right _ hW0
      exact mul_le_mul_of_nonneg_right (hT.trans (le_max_left _ _)) hN0
    have h3 : max (T v) 0 * N ≤ κ := by
      rw [hκ]
      exact Finset.single_le_sum (f := fun v => max (T v) 0 * Complex.normSq ((M v : SL2C) 1 0))
        (fun v _ => mul_nonneg (le_max_right _ _) (Complex.normSq_nonneg _)) (Finset.mem_univ v)
    nlinarith [mul_le_mul_of_nonneg_right h3 hW0]
  -- a positive lower bound on the height
  set L := Complex.normSq (s a₂ - s a₁) * Complex.normSq (s a₃ - s a₂) *
    Complex.normSq (s a₁ - s a₃) with hL
  set S := Complex.normSq (s a₂ - s a₁) + Complex.normSq (s a₃ - s a₂) +
    Complex.normSq (s a₁ - s a₃) with hS
  have hne : ∀ u w : ℂ, 0 < cross u w → u ≠ 0 := fun u w h e => by
    rw [e] at h; simp [cross] at h
  have hor2 := cross_rotate_pos hor
  have hor3 := cross_rotate_pos hor2
  have hL0 : 0 < L := by
    rw [hL]
    exact mul_pos (mul_pos (Complex.normSq_pos.mpr (hne _ _ hor))
      (Complex.normSq_pos.mpr (hne _ _ hor2))) (Complex.normSq_pos.mpr (hne _ _ hor3))
  have hS0 : 0 ≤ S := by
    rw [hS]
    exact add_nonneg (add_nonneg (Complex.normSq_nonneg _) (Complex.normSq_nonneg _))
      (Complex.normSq_nonneg _)
  set δ := min 1 (L / ((κ + 1) * (18 * S ^ 2 + L))) with hδ
  have hden : 0 < (κ + 1) * (18 * S ^ 2 + L) := by positivity
  have hδ0 : 0 < δ := lt_min one_pos (div_pos hL0 hden)
  have hlow : ∀ q ∈ upperHalf, (⟨q 0, q 1⟩ : ℂ) ∈ tri (s a₁) (s a₂) (s a₃) →
      0 ≤ B.eval (emb q) → (∀ v, v ≠ 0 → poincareExt (M v : SL2C) q 2 ≤ T v) → δ ≤ q 2 := by
    intro q hq hz hBq hT
    rcases chimney_low_near_vertex B hβB hAB (hqB a₁ hn₁) (hqB a₂ hn₂) (hqB a₃ hn₃) hor q hz hq hBq
      κ hκ0 (hhoro a₁ hn₁ q hq (hT a₁ hn₁)) (hhoro a₂ hn₂ q hq (hT a₂ hn₂))
      (hhoro a₃ hn₃ q hq (hT a₃ hn₃)) with h1 | h1
    · exact (min_le_left _ _).trans h1
    · refine (min_le_right _ _).trans ?_
      rw [div_le_iff₀ hden]
      have hq2 : 0 < q 2 := hq
      have : κ * q 2 * (18 * S ^ 2 + L) ≤ (κ + 1) * q 2 * (18 * S ^ 2 + L) := by
        have : 0 ≤ q 2 * (18 * S ^ 2 + L) := by positivity
        nlinarith
      nlinarith
  -- **the box** in the frame `G 0`
  set R := (|(s a₁).re| + |(s a₂).re| + |(s a₃).re|) + (|(s a₁).im| + |(s a₂).im| + |(s a₃).im|)
    with hR
  set box : Set (Fin 3 → ℝ) := Set.Icc ![-R, -R, δ] ![R, R, max (T 0) δ] with hbox
  have hboxc : IsCompact box := isCompact_Icc
  have hboxU : box ⊆ upperHalf := fun q hq => lt_of_lt_of_le hδ0 (hq.1 2)
  haveI := isCompact_iff_compactSpace.mp hboxc
  let f : box → ↥(upperHalf : Set (Fin 3 → ℝ)) := fun q =>
    ⟨poincareExt ((G 0)⁻¹ : SL2C) q.1, poincareExt_mapsTo ((G 0)⁻¹).2 (hboxU q.2)⟩
  have hf : Continuous f := Continuous.subtype_mk ((continuousOn_poincareExt (G 0)⁻¹).comp_continuous
    continuous_subtype_val fun q => hboxU q.2) _
  have hAc : ∀ g : SL2C, Continuous fun y : ↥(upperHalf : Set (Fin 3 → ℝ)) => poincareExt g y.1 2 :=
    fun g => (continuous_apply 2).comp ((continuousOn_poincareExt g).comp_continuous
      continuous_subtype_val fun y => y.2)
  refine (isCompact_range hf).of_isClosed_subset ?_ ?_
  · have e : {y : ↥(upperHalf : Set (Fin 3 → ℝ)) | y ∈ D.devTile ⟨(i, h), hr⟩ ∧
        ∀ v, poincareExt (G v : SL2C) y.1 2 ≤ T v} =
        D.devTile ⟨(i, h), hr⟩ ∩ ⋂ v, {y | poincareExt (G v : SL2C) y.1 2 ≤ T v} := by
      ext y; simp
    rw [e]
    -- `placed_tet_connected` takes a topology on the index type; its first clause does not use it.
    letI : TopologicalSpace (TetIdx D.toGluing D.pair 0) := ⊥
    exact ((placed_tet_connected D hC.toEdgeConditions).1 ⟨(i, h), hr⟩).1.inter
      (isClosed_iInter fun v => isClosed_le (hAc (G v)) continuous_const)
  · rintro y ⟨hy, hT⟩
    have hyu : y.1 ∈ upperHalf := y.2
    set q := poincareExt (G 0 : SL2C) y.1 with hq
    have hqu : q ∈ upperHalf := poincareExt_mapsTo (G 0).2 hyu
    -- the tile in the frame `G 0`
    have htile : q ∈ tetTile D.stdForms D.g (G 0) ⟨(i, h), hr⟩ := by
      have := (mem_tetTile_poincareExt hβ (G 0) 1 ⟨(i, h), hr⟩ hyu).1 hy
      rwa [mul_one] at this
    have hall : ∀ k, 0 ≤ (pullSL (D.stdForms i k) (G 0 * h * D.g i)⁻¹).eval (emb q) := htile.2
    have hz : (⟨q 0, q 1⟩ : ℂ) ∈ tri (s a₁) (s a₂) (s a₃) :=
      ((hchim q).1).1 fun k _ => hall k
    -- the heights in the other frames
    have hTM : ∀ v, v ≠ 0 → poincareExt (M v : SL2C) q 2 ≤ T v := by
      intro v _
      have e : poincareExt (G v : SL2C) y.1 = poincareExt (M v : SL2C) q := by
        rw [hq, ← poincareExt_mul_SL _ _ hyu]
        simp only [hM, inv_mul_cancel_right]
      rw [← e]
      exact hT v
    have hδq := hlow q hqu hz (hall 0) hTM
    obtain ⟨hz1, hz2⟩ := tri_coord_bound hor hz
    refine ⟨⟨q, ?_⟩, ?_⟩
    · refine ⟨fun r => ?_, fun r => ?_⟩
      · fin_cases r
        · show -R ≤ q 0
          have := (abs_le.mp hz1).1
          have : 0 ≤ |(s a₁).im| + |(s a₂).im| + |(s a₃).im| := by positivity
          simp only at *
          linarith
        · show -R ≤ q 1
          have := (abs_le.mp hz2).1
          have : 0 ≤ |(s a₁).re| + |(s a₂).re| + |(s a₃).re| := by positivity
          simp only at *
          linarith
        · exact hδq
      · fin_cases r
        · show q 0 ≤ R
          have := (abs_le.mp hz1).2
          have : 0 ≤ |(s a₁).im| + |(s a₂).im| + |(s a₃).im| := by positivity
          simp only at *
          linarith
        · show q 1 ≤ R
          have := (abs_le.mp hz2).2
          have : 0 ≤ |(s a₁).re| + |(s a₂).re| + |(s a₃).re| := by positivity
          simp only at *
          linarith
        · show q 2 ≤ max (T 0) δ
          refine le_max_of_le_left ?_
          have := hT 0
          rwa [← hq] at this
    · apply Subtype.ext
      show poincareExt ((G 0)⁻¹ : SL2C) q = y.1
      exact poincareExt_inv_apply (G 0) hyu

end QOU.Archimedean.IdealPoincareGlobalStep
