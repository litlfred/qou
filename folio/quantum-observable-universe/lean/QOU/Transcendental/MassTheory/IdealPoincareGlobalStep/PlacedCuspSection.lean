/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.CuspBottomBound
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetStar
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedTetConnected
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkTiling
import Mathlib.Topology.CompactOpen

/-!
# Sections of the developing map high in a cusp

Let `D` be a placed ideal gluing satisfying the hypotheses of Poincaré's theorem, `j` a
developed tetrahedron and `m` one of its vertices, put at `∞` by `G₀`. High enough in that
cusp, the developed tetrahedra are the chimneys over the developed cusp-link triangles, and
the developing map has a continuous section there:

* the bottom hemisphere of every tile round the cusp lies below the sum of the squared sides of
  its link triangle (`QOU.Core.CuspBottomBound.eval_emb_ge_of_mem_tri`). The closed walks round
  the cusp translate the link triangles (`linkVertex_smul_add`), and there are finitely many
  triangles up to translation, so one height `H₀` lies above every bottom hemisphere;
* above `H₀` a point `z + t j` is in the tile over the link triangle `k` exactly when `z` is
  in `k`, and two such tiles are glued there exactly when the link triangles are glued at `z`;
* the developed cusp link is homeomorphic to the plane (`placed_link_tiling`, with the local
  stars of `placed_link_star`), with inverse `σ`. The section is
  `s(y) = [(tile over σ(z), y)]` for `G₀ y = z + t j`. It is continuous because the quotient
  map of the developed link times a locally compact factor is a quotient map
  (`IsQuotientMap.continuous_lift_prod_left`).

Archimedean step: T3 placed_cusp_section

-- Ref: [thurston1978] Ch. 4 (near a cusp the developed tetrahedra are chimneys over the
-- developed cusp link; completeness at a cusp); [ratcliffe] §10.4, §11.2
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Complex Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles
open QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.EdgeCycleDevelop QOU.Core.PlaneTriangle
open QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient QOU.Core.CuspLinkCuspGroup QOU.Core.CuspWalk
open QOU.Core.CuspLinkShadow QOU.Core.CuspLinkTriangle QOU.Core.DevelopedTets
open QOU.Core.CuspChimney QOU.Core.CuspFrame QOU.Core.IdealTetSideForms QOU.Core.CuspBottomBound
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing
open QOU.Archimedean.IdealPoincareFaceStep

/-- **High in a cusp, the developing map has a continuous section.** -/
theorem placed_cusp_section {n : ℕ} [NeZero n] (D : PlacedIdealGluing n) (hC : D.Conditions)
    [TopologicalSpace (TetIdx D.toGluing D.pair 0)]
    (j : TetIdx D.toGluing D.pair 0) (m : Fin 4) (G₀ : SL2C) {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0)
    (hG₀ : linSL (G₀ * j.1.2) (D.vtx (j.1.1, m)) = (μ₀, 0)) :
    ∃ H₀ : ℝ, ∃ s : ↥(upperHalf : Set (Fin 3 → ℝ)) → Developed D.devTile D.devRel,
      Continuous s ∧ ∀ y : ↥(upperHalf : Set (Fin 3 → ℝ)),
        H₀ < poincareExt (G₀ : SL2C) y.1 2 → devMap D.devTile D.devRel (s y) = y ∧
          ∀ hy : y ∈ D.devTile j, s y = Quotient.mk (devSetoid D.devTile D.devRel) ⟨(j, y), hy⟩ := by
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
  obtain ⟨⟨i, h⟩, hr⟩ := j
  set g₀ : SL2C := G₀ * h with hg₀def
  have hg₀ : linSL g₀ (D.vtx (i, m)) = (μ₀, 0) := hG₀
  set c₀ : Fin n × Fin 4 := (i, m) with hc₀
  have hr' : Reach D.toGluing D.pair 0 c₀.1 h := hr
  set ι : LinkIdx D.toGluing D.pair c₀ → TetIdx D.toGluing D.pair 0 := cuspTet hr' with hι
  have hinf : ∀ k : LinkIdx D.toGluing D.pair c₀, ∃ μ : ℂ, μ ≠ 0 ∧
      linSL (g₀ * k.1.2) (D.vtx (k.1.1.1, k.1.1.2)) = (μ, 0) :=
    fun k => link_cusp_inf D.vtx g₀ hpv hμ₀ hg₀ k
  have hframe : ∀ k : LinkIdx D.toGluing D.pair c₀,
      G₀ * (ι k).1.2 * D.g (ι k).1.1 = g₀ * k.1.2 * D.g k.1.1.1 := by
    intro k; simp [hι, cuspTet, hg₀def, mul_assoc]
  have hor : ∀ k : LinkIdx D.toGluing D.pair c₀, LinkOriented D.vtx g₀ k := by
    intro k
    obtain ⟨μ, hμ, hμk⟩ := hinf k
    exact (frame _ _ _ μ hμ hμk).1
  -- the bottom faces
  set B : LinkIdx D.toGluing D.pair c₀ → HermForm ℝ :=
    fun k => pullSL (D.stdForms k.1.1.1 k.1.1.2) (g₀ * k.1.2 * D.g k.1.1.1)⁻¹ with hB
  have hbot : ∀ k, Horiz (B k).β ∧ 0 < (B k).A ∧
      ∀ a, a ≠ k.1.1.2 → qb (B k) (linkVertex D.vtx g₀ k a, 1) = 0 := by
    intro k
    obtain ⟨μ, hμ, hμk⟩ := hinf k
    exact placed_bottom_face D hC.toEdgeConditions k.1.1.1 (g₀ * k.1.2) hμk (B k) rfl
  -- **the chimney picture** of the tiles round the cusp
  have chim : ∀ k p, p ∈ upperHalf →
      (p ∈ tetTile D.stdForms D.g G₀ (ι k) ↔
        (⟨p 0, p 1⟩ : ℂ) ∈ linkTile D.vtx g₀ k ∧ 0 ≤ (B k).eval (emb p)) := by
    intro k p hp
    obtain ⟨μ, hμ, hμk⟩ := hinf k
    have hc := ((frame _ _ _ μ hμ hμk).2 p).1
    simp only [tetTile, Set.mem_setOf_eq, hframe k]
    constructor
    · rintro ⟨-, hall⟩
      exact ⟨hc.1 fun f _ => hall f, hall _⟩
    · rintro ⟨hz, hb⟩
      refine ⟨hp, fun f => ?_⟩
      by_cases hf : f = k.1.1.2
      · subst hf; exact hb
      · exact hc.2 hz f hf
  set base : LinkIdx D.toGluing D.pair c₀ := ⟨(c₀, 1), CuspReach.base⟩ with hbase_def
  have hbase : ι base = ⟨(i, h), hr⟩ := by apply Subtype.ext; simp [hι, hbase_def, cuspTet, hc₀]
  have memT : ∀ (t : TetIdx D.toGluing D.pair 0) p, p ∈ upperHalf → (p ∈ tetTile D.stdForms D.g 1 t ↔
      poincareExt (G₀ : SL2C) p ∈ tetTile D.stdForms D.g G₀ t) := by
    intro t p hp; rw [mem_tetTile_poincareExt hβ G₀ 1 t hp, mul_one]
  have relT : ∀ p, p ∈ upperHalf → ∀ t t' : TetIdx D.toGluing D.pair 0, tetRel D.stdForms D.g 1 p t t' ↔
      Relation.EqvGen (tetStep D.stdForms D.g G₀ (poincareExt (G₀ : SL2C) p)) t t' := by
    intro p hp t t'; rw [tetRel_poincareExt hβ G₀ 1 hp, mul_one]; rfl
  -- **the developed cusp link is the plane**
  letI : TopologicalSpace (LinkIdx D.toGluing D.pair c₀) := ⊥
  haveI : DiscreteTopology (LinkIdx D.toGluing D.pair c₀) := ⟨rfl⟩
  set τL := linkTile (G := D.toGluing) (pair := D.pair) (c₀ := c₀) D.vtx g₀ with hτL
  set RL := linkRel (G := D.toGluing) (pair := D.pair) (c₀ := c₀) D.vtx g₀ with hRL
  obtain ⟨hbij, -⟩ := placed_link_tiling D hC g₀ hμ₀ hg₀
  obtain ⟨hloc, -⟩ := devMap_isLocalHomeomorph_isSeparatedMap τL RL
    (fun y k k' h => linkRel_symm D.vtx g₀ y k k' h) (placed_link_star D hC.toEdgeConditions g₀ hμ₀ hg₀)
  set eL := Equiv.ofBijective _ hbij with heL
  have hσ : Continuous eL.symm :=
    (eL.toHomeomorphOfContinuousOpen hloc.continuous hloc.isOpenMap).symm.continuous
  -- **one height above every bottom hemisphere round the cusp**
  set S : (LinkIdx D.toGluing D.pair c₀) → ℝ := fun k =>
    Complex.normSq (linkVertex D.vtx g₀ k (linkCorners k.1.1.2).2.1 -
        linkVertex D.vtx g₀ k (linkCorners k.1.1.2).1) +
      Complex.normSq (linkVertex D.vtx g₀ k (linkCorners k.1.1.2).2.2 -
        linkVertex D.vtx g₀ k (linkCorners k.1.1.2).2.1) +
      Complex.normSq (linkVertex D.vtx g₀ k (linkCorners k.1.1.2).1 -
        linkVertex D.vtx g₀ k (linkCorners k.1.1.2).2.2) with hSdef
  have hS0 : ∀ k, 0 ≤ S k := fun k => by
    simp only [hSdef]
    exact add_nonneg (add_nonneg (Complex.normSq_nonneg _) (Complex.normSq_nonneg _))
      (Complex.normSq_nonneg _)
  have hSsmul : ∀ {t : SL2C} (ht : CuspReach D.toGluing D.pair c₀ c₀ t) (k : (LinkIdx D.toGluing D.pair c₀)),
      S (linkIdxSMul ht k) = S k := by
    intro t ht k
    obtain ⟨h1, h2, h3⟩ := linkCorners_ne k.1.1.2
    have e := fun a (ha : a ≠ k.1.1.2) =>
      linkVertex_smul_add D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ hdet ht k a ha
    simp only [hSdef]
    change Complex.normSq (linkVertex D.vtx g₀ (linkIdxSMul ht k) (linkCorners k.1.1.2).2.1 -
        linkVertex D.vtx g₀ (linkIdxSMul ht k) (linkCorners k.1.1.2).1) +
      Complex.normSq (linkVertex D.vtx g₀ (linkIdxSMul ht k) (linkCorners k.1.1.2).2.2 -
        linkVertex D.vtx g₀ (linkIdxSMul ht k) (linkCorners k.1.1.2).2.1) +
      Complex.normSq (linkVertex D.vtx g₀ (linkIdxSMul ht k) (linkCorners k.1.1.2).1 -
        linkVertex D.vtx g₀ (linkIdxSMul ht k) (linkCorners k.1.1.2).2.2) = _
    rw [e _ h1, e _ h2, e _ h3, add_sub_add_right_eq_sub, add_sub_add_right_eq_sub,
      add_sub_add_right_eq_sub]
  have hrep : ∀ c : {c : Fin n × Fin 4 // ∃ h, CuspReach D.toGluing D.pair c₀ c h},
      ∃ h, CuspReach D.toGluing D.pair c₀ c.1 h := fun c => c.2
  choose rep hrep using hrep
  have hfin := Set.finite_range fun c : {c : Fin n × Fin 4 // ∃ h, CuspReach D.toGluing D.pair c₀ c h} =>
    (⟨(c.1, rep c), hrep c⟩ : (LinkIdx D.toGluing D.pair c₀))
  set H₀ : ℝ := 1 + ∑ a ∈ hfin.toFinset, S a with hH₀
  have hSle : ∀ k : LinkIdx D.toGluing D.pair c₀, S k ≤ H₀ - 1 := by
    intro k
    let c : {c : Fin n × Fin 4 // ∃ h, CuspReach D.toGluing D.pair c₀ c h} := ⟨k.1.1, k.1.2, k.2⟩
    have ht := CuspReach.closed_of_two hwf hpp k.2 (hrep c)
    have hmem : linkIdxSMul ht k ∈ hfin.toFinset := by
      rw [Set.Finite.mem_toFinset]
      refine ⟨c, ?_⟩
      apply Subtype.ext
      change (k.1.1, rep c) = (k.1.1, rep c * k.1.2⁻¹ * k.1.2)
      rw [inv_mul_cancel_right]
    rw [← hSsmul ht k, hH₀, add_sub_cancel_left]
    exact Finset.single_le_sum (fun a _ => hS0 a) hmem
  have hbelow : ∀ (k : (LinkIdx D.toGluing D.pair c₀)) (p : Fin 3 → ℝ), H₀ < p 2 → (⟨p 0, p 1⟩ : ℂ) ∈ linkTile D.vtx g₀ k →
      0 < (B k).eval (emb p) := by
    intro k p hp hz
    obtain ⟨hβB, hAB, hqB⟩ := hbot k
    obtain ⟨h1, h2, h3⟩ := linkCorners_ne k.1.1.2
    have hge := eval_emb_ge_of_mem_tri (B k) hβB hAB.le (hqB _ h1) (hqB _ h2) (hqB _ h3)
      (hor k) p hz
    have hSk := hSle k
    have h1H : 1 ≤ H₀ := by
      have := hS0 k; linarith
    have hp2 : H₀ < p 2 ^ 2 := by nlinarith
    have : 0 < (B k).A * (p 2 ^ 2 - S k) := mul_pos hAB (by simp only [hSdef] at hSk ⊢; linarith)
    simp only [hSdef] at this
    linarith
  -- **above `H₁`, the tiles round the cusp are the chimneys over the link triangles**
  set H₁ : ℝ := H₀ + 1 with hH₁
  have hH₀1 : 1 ≤ H₀ := by
    have : 0 ≤ ∑ a ∈ hfin.toFinset, S a := Finset.sum_nonneg fun a _ => hS0 a
    rw [hH₀]; linarith
  have hH₁pos : 0 < H₁ := by rw [hH₁]; linarith
  let P : ℂ → ℝ → Fin 3 → ℝ := fun z t => ![z.re, z.im, max t H₁]
  have hP2 : ∀ z t, P z t 2 = max t H₁ := fun z t => rfl
  have hPu : ∀ z t, P z t ∈ upperHalf := fun z t =>
    show 0 < P z t 2 from lt_of_lt_of_le hH₁pos (le_max_right _ _)
  have hPsh : ∀ z t, (⟨P z t 0, P z t 1⟩ : ℂ) = z := fun z t => Complex.eta z
  have hPt : ∀ (k : LinkIdx D.toGluing D.pair c₀) z t, z ∈ linkTile D.vtx g₀ k →
      P z t ∈ tetTile D.stdForms D.g G₀ (ι k) := by
    intro k z t hz
    refine (chim k _ (hPu z t)).2 ⟨by rw [hPsh]; exact hz, (hbelow k _ ?_ (by rw [hPsh]; exact hz)).le⟩
    rw [hP2]; linarith [le_max_right t H₁]
  have hA'u : ∀ q ∈ upperHalf, poincareExt (G₀⁻¹ : SL2C) q ∈ upperHalf :=
    fun q hq => poincareExt_mapsTo (G₀⁻¹).2 hq
  have hAA' : ∀ q ∈ upperHalf, poincareExt (G₀ : SL2C) (poincareExt (G₀⁻¹ : SL2C) q) = q := by
    intro q hq
    have := poincareExt_inv_apply (G₀⁻¹) hq
    rwa [inv_inv] at this
  let pt : ℂ → ℝ → ↥(upperHalf : Set (Fin 3 → ℝ)) := fun z t =>
    ⟨poincareExt (G₀⁻¹ : SL2C) (P z t), hA'u _ (hPu z t)⟩
  have hmem3 : ∀ (k : LinkIdx D.toGluing D.pair c₀) z t, z ∈ linkTile D.vtx g₀ k →
      pt z t ∈ D.devTile (ι k) := by
    intro k z t hz
    show poincareExt (G₀⁻¹ : SL2C) (P z t) ∈ tetTile D.stdForms D.g 1 (ι k)
    rw [memT _ _ (hA'u _ (hPu z t)), hAA' _ (hPu z t)]
    exact hPt k z t hz
  -- link gluings lift to gluings of tiles
  have hlift : ∀ z t (k k' : LinkIdx D.toGluing D.pair c₀), RL z k k' →
      D.devRel (pt z t) (ι k) (ι k') := by
    intro z t k k' hkk
    show tetRel D.stdForms D.g 1 (poincareExt (G₀⁻¹ : SL2C) (P z t)) (ι k) (ι k')
    rw [relT _ (hA'u _ (hPu z t)), hAA' _ (hPu z t)]
    induction hkk with
    | rel a b hab =>
      obtain ⟨ha, hb, f, hf, e⟩ := hab
      exact Relation.EqvGen.rel _ _ ⟨hPt a z t ha, hPt b z t hb, f, by rw [e, hι, cuspTet_linkCross]⟩
    | refl => exact Relation.EqvGen.refl _
    | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
    | trans _ _ _ _ _ ih₁ ih₂ => exact Relation.EqvGen.trans _ _ _ ih₁ ih₂
  -- **the map from (developed link) × heights**
  let F : TilePt τL × ℝ → Developed D.devTile D.devRel := fun x =>
    Quotient.mk (devSetoid D.devTile D.devRel)
      ⟨(ι x.1.1.1, pt x.1.1.2 x.2), hmem3 x.1.1.1 x.1.1.2 x.2 x.1.2⟩
  have resp : ∀ (t : ℝ) (a b : TilePt τL), Relation.EqvGen (tileRel τL RL) a b →
      F (a, t) = F (b, t) := by
    intro t a b hab
    induction hab with
    | rel a b h =>
      obtain ⟨h1, h2⟩ := h
      refine Quotient.sound (Relation.EqvGen.rel _ _ ⟨?_, ?_⟩)
      · show pt a.1.2 t = pt b.1.2 t
        rw [h1]
      · exact hlift a.1.2 t a.1.1 b.1.1 h2
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  let g : Developed τL RL × ℝ → Developed D.devTile D.devRel := fun x =>
    Quotient.lift (fun a => F (a, x.2)) (fun a b h => resp x.2 a b h) x.1
  have hPc : Continuous fun x : ℂ × ℝ => P x.1 x.2 := by
    refine continuous_pi fun r => ?_
    fin_cases r
    · exact Complex.continuous_re.comp continuous_fst
    · exact Complex.continuous_im.comp continuous_fst
    · exact continuous_snd.max continuous_const
  have hFc : Continuous F := by
    refine continuous_quotient_mk'.comp (Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _)
    · have hιc : Continuous ι := continuous_of_discreteTopology
      exact hιc.comp (continuous_fst.comp (continuous_subtype_val.comp continuous_fst))
    · refine Continuous.subtype_mk ((continuousOn_poincareExt (G₀⁻¹)).comp_continuous
        (hPc.comp (Continuous.prodMk ((continuous_snd.comp continuous_subtype_val).comp
          continuous_fst) continuous_snd)) fun x => hPu _ _) _
  have hgc : Continuous g := isQuotientMap_quotient_mk'.continuous_lift_prod_left hFc
  have hdev : ∀ L t, devMap D.devTile D.devRel (g (L, t)) = pt (devMap τL RL L) t := by
    intro L t
    induction L using Quotient.ind with
    | _ a => rfl
  -- **the section**
  have hshc : Continuous fun p : Fin 3 → ℝ => (⟨p 0, p 1⟩ : ℂ) := by
    have e : (fun p : Fin 3 → ℝ => (⟨p 0, p 1⟩ : ℂ)) =
        fun p => (p 0 : ℂ) + (p 1 : ℂ) * Complex.I :=
      funext fun p => Complex.mk_eq_add_mul_I _ _
    rw [e]; fun_prop
  have hAc : Continuous fun y : ↥(upperHalf : Set (Fin 3 → ℝ)) => poincareExt (G₀ : SL2C) y.1 :=
    (continuousOn_poincareExt G₀).comp_continuous continuous_subtype_val fun y => y.2
  refine ⟨H₁, fun y => g (eL.symm ⟨poincareExt (G₀ : SL2C) y.1 0, poincareExt (G₀ : SL2C) y.1 1⟩,
    poincareExt (G₀ : SL2C) y.1 2), ?_, fun y hy => ?_⟩
  · exact hgc.comp (Continuous.prodMk (hσ.comp (hshc.comp hAc)) ((continuous_apply 2).comp hAc))
  set q := poincareExt (G₀ : SL2C) y.1 with hq
  have hqu : q ∈ upperHalf := poincareExt_mapsTo G₀.2 y.2
  have hPq : P ⟨q 0, q 1⟩ (q 2) = q := by
    funext r
    fin_cases r
    · rfl
    · rfl
    · exact max_eq_left hy.le
  have hpt : pt ⟨q 0, q 1⟩ (q 2) = y := by
    apply Subtype.ext
    show poincareExt (G₀⁻¹ : SL2C) (P ⟨q 0, q 1⟩ (q 2)) = y.1
    rw [hPq, hq]
    exact poincareExt_inv_apply G₀ y.2
  refine ⟨?_, fun hy3 => ?_⟩
  · rw [hdev]
    have : devMap τL RL (eL.symm ⟨q 0, q 1⟩) = ⟨q 0, q 1⟩ := eL.apply_symm_apply _
    rw [this, hpt]
  · have hyG : q ∈ tetTile D.stdForms D.g G₀ (ι base) := by
      rw [hbase]; exact (memT _ _ y.2).1 hy3
    have hz : (⟨q 0, q 1⟩ : ℂ) ∈ τL base := ((chim base _ hqu).1 hyG).1
    have hσz : eL.symm ⟨q 0, q 1⟩ = Quotient.mk (devSetoid τL RL) ⟨(base, ⟨q 0, q 1⟩), hz⟩ :=
      eL.symm_apply_eq.2 rfl
    show g (eL.symm ⟨q 0, q 1⟩, q 2) = _
    rw [hσz]
    exact congrArg (Quotient.mk _) (Subtype.ext (Prod.ext hbase hpt))

end QOU.Archimedean.IdealPoincareGlobalStep
