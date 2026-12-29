import QOU.Core.CuspLinkAround
import QOU.Core.CuspLinkLabelAction
import QOU.Transcendental.HyperbolicVolume.Angled.RelOfDevMap
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PlacedLinkTiling

/-!
# The label of a walk around a cusp depends only on its holonomy

Let the ideal tetrahedra be placed as in Poincaré's theorem. Let `a` be a function on the sides of the link triangles with
values in an additive commutative group that has opposite values on the two copies of a side and sum zero around each vertex. Two
walks around a cusp with the same end and the same holonomy have the same sum of `a`.

## Why

The developed link is a plane, and a plane has no holes. In detail: the tiles with labels are glued to a surface
over the plane. It is a covering, by the same theorem as for the tiles without labels
(`devMap_bijective_of_cocompact`): around a point the labels do not change (`eq_of_labelRel`), so the stars are the same. The
surface is connected, hence it is the plane, and a tile has only one label.

Archimedean step: T3 label_eq

-- Ref: [thurston1978] Ch. 4 (the developing map of the cusp link is a covering of the Euclidean plane)
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.PlacedTetSides QOU.Core.CuspWalk QOU.Core.AngledGluing
open QOU.Core.QuaternionPoincare QOU.Core.EdgeCycleDevelop QOU.Core.CuspLinkTiles QOU.Core.CuspLinkOrient
open QOU.Core QOU.Core.CuspLinkCuspGroup QOU.Core.CuspLinkAction QOU.Core.CuspLinkTriangle QOU.Core.CuspLinkLabel
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing QOU.Archimedean.IdealPoincareGlobalStep

/-- **The label of a walk depends only on its holonomy.** -/
theorem label_eq {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.Conditions) {A : Type*} [AddCommGroup A]
    {a : Side n → A} (ha : ∀ d : Side n, d.2.1 ≠ d.2.2 → a (AngledGluing.cross D.toGluing d) = -a d)
    (hv : ∀ (d : Side n) (p : ℕ), d.2.1 ≠ d.2.2 → (step D.toGluing true)^[p] d = d →
      ∑ i ∈ Finset.range p, a (exitSide true ((step D.toGluing true)^[i] d)) = 0)
    {c₀ c : Fin n × Fin 4} {g₀ : SL2C} {μ₀ : ℂ} (hμ₀ : μ₀ ≠ 0) (hg₀ : linSL g₀ (D.vtx c₀) = (μ₀, 0))
    (ho : ∀ j : LinkIdx D.toGluing D.pair c₀, LinkOriented D.vtx g₀ j)
    {h : SL2C} {b b' : A} (r : LabelReach D.toGluing D.pair a c₀ c h b) (r' : LabelReach D.toGluing D.pair a c₀ c h b') :
    b = b' := by
  have hwf := hC.wellFormed
  have hpp := hC.pair_partner
  obtain ⟨⟨ψ, hψ0, hpvψ⟩, -, hdet⟩ := D.placed_link_data hC
  have hpv : ∀ i k x, x ≠ k → ∃ d : ℂ, d ≠ 0 ∧ linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) := fun i k x hx => by
    obtain ⟨d, hd, h1, -⟩ := hpvψ i k x hx; exact ⟨d, hd, h1⟩
  have hpv' : ∀ i k x, x ≠ k → ∃ d : ℂ, linSL (D.pair i k) (D.vtx (i, x)) =
      d • D.vtx ((D.partner i k).1, D.perm i k x) ∧
        d ^ 2 * ψ ((D.partner i k).1, D.perm i k x) = ψ (i, x) := fun i k x hx => by
    obtain ⟨d, -, h1, h2⟩ := hpvψ i k x hx; exact ⟨d, h1, h2⟩
  have hinj : ∀ (z : ℂ) (j j' : LinkIdx D.toGluing D.pair c₀), z ∈ linkTile D.vtx g₀ j → z ∈ linkTile D.vtx g₀ j' →
      linkRel D.vtx g₀ z j j' := fun z j j' h1 h2 =>
    rel_of_devMap (R := linkRel D.vtx g₀) (fun y => Relation.EqvGen.is_equivalence _)
      (placed_link_tiling D hC g₀ hμ₀ hg₀).1.1 h1 h2
  have hun : ∀ {y : ℂ} {u u' : LabelIdx D.toGluing D.pair a c₀}, y ∈ linkTile D.vtx g₀ u.1.1 →
      labelRel D.vtx g₀ y u u' → u'.1.1 = u.1.1 → u' = u := fun hy r h =>
    eq_of_labelRel D.vtx g₀ hwf hpp ha hv hpv ho hinj
      (fun j t ht => ⟨_, linkVertex_smul_add D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ hdet ht j⟩) hy r h
  -- closed triangles are convex
  have hconvex : ∀ a b c : ℂ, Convex ℝ (PlaneTriangle.tri a b c) := by
    intro a b c z₁ h₁ z₂ h₂ s t hs ht hst
    obtain ⟨h11, h12, h13⟩ := h₁
    obtain ⟨h21, h22, h23⟩ := h₂
    have lin : ∀ p q : ℂ, PlaneTriangle.cross (p - q) (s • z₁ + t • z₂ - q) =
        s * PlaneTriangle.cross (p - q) (z₁ - q) + t * PlaneTriangle.cross (p - q) (z₂ - q) := by
      intro p q
      have ht' : t = 1 - s := by linarith
      subst ht'
      simp only [PlaneTriangle.cross, Complex.real_smul, Complex.add_re, Complex.add_im, Complex.sub_re,
        Complex.sub_im, Complex.mul_re, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im]
      ring
    refine ⟨?_, ?_, ?_⟩ <;> rw [lin]
    · exact add_nonneg (mul_nonneg hs h11) (mul_nonneg ht h21)
    · exact add_nonneg (mul_nonneg hs h12) (mul_nonneg ht h22)
    · exact add_nonneg (mul_nonneg hs h13) (mul_nonneg ht h23)
  set J := LabelIdx D.toGluing D.pair a c₀
  letI : TopologicalSpace J := ⊥
  haveI : DiscreteTopology J := ⟨rfl⟩
  let τ : J → Set ℂ := fun j => linkTile D.vtx g₀ j.1.1
  let R : ℂ → J → J → Prop := labelRel D.vtx g₀
  -- the stars
  have hstar : ∀ j x, x ∈ τ j → ∃ St : Finset J, ∃ U : Set ℂ, IsOpen U ∧ x ∈ U ∧
      (∀ k ∈ St, x ∈ τ k) ∧ (U ⊆ ⋃ k ∈ St, τ k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ y ∈ U, y ∈ τ k → y ∈ τ k' → R y k k') ∧
      (∀ k ∈ St, ∀ y ∈ U, y ∈ τ k → ∀ k', R y k k' → k' ∈ St) ∧
      (∀ k ∈ St, R x j k) := by
    intro u y hy
    obtain ⟨St, U, hU, hyU, h1, h2, h3, h4, h5⟩ := placed_link_star D hC.toEdgeConditions g₀ hμ₀ hg₀ u.1.1 y hy
    have hf : ∀ k : LinkIdx D.toGluing D.pair c₀, k ∈ St → ∃ v : J, labelRel D.vtx g₀ y u v ∧ v.1.1 = k := fun k hk =>
      (exists_labelRel D.vtx g₀ hwf hpp (a := a) (h5 k hk)).1 u rfl
    choose f hf1 hf2 using hf
    have hfin := Set.finite_range fun k : St => f k.1 k.2
    have hm : ∀ v : J, v ∈ hfin.toFinset ↔ v.1.1 ∈ St ∧ labelRel D.vtx g₀ y u v := fun v => by
      rw [Set.Finite.mem_toFinset]
      refine ⟨?_, fun hh => ⟨⟨v.1.1, hh.1⟩, ?_⟩⟩
      · rintro ⟨k, rfl⟩
        exact ⟨by rw [hf2]; exact k.2, hf1 _ _⟩
      · exact hun (h1 _ hh.1) (.trans _ _ _ (.symm _ _ hh.2) (hf1 _ _)) (hf2 _ _)
    have near : ∀ z ∈ U, ∀ v v' : J, v.1.1 ∈ St → labelRel D.vtx g₀ z v v' → labelRel D.vtx g₀ y v v' :=
      fun z hz v v' hv r => labelRel_near D.vtx g₀ hwf hpp ha (S := St) h1 (fun k hk => h4 k hk z hz) r hv
    refine ⟨hfin.toFinset, U, hU, hyU, fun k hk => h1 _ ((hm k).1 hk).1, fun z hz => ?_, fun k hk k' hk' z hz i1 i2 => ?_,
      fun k hk z hz i1 k' r => ?_, fun k hk => ((hm k).1 hk).2⟩
    · obtain ⟨k, hk, hzk⟩ := Set.mem_iUnion₂.1 (h2 hz)
      refine Set.mem_iUnion₂.2 ⟨f k hk, (hm _).2 ⟨by rw [hf2]; exact hk, hf1 _ _⟩, ?_⟩
      change z ∈ linkTile D.vtx g₀ (f k hk).1.1
      rw [hf2]
      exact hzk
    · obtain ⟨j1, j2⟩ := (hm k).1 hk
      obtain ⟨j3, j4⟩ := (hm k').1 hk'
      obtain ⟨v, r, hv⟩ := (exists_labelRel D.vtx g₀ hwf hpp (a := a) (h3 _ j1 _ j3 z hz i1 i2)).1 k rfl
      have e : k' = v := hun (hv ▸ h1 _ j3)
        (.trans _ _ _ (.symm _ _ (near z hz _ _ j1 r)) (.trans _ _ _ (.symm _ _ j2) j4)) hv.symm
      rw [e]
      exact r
    · obtain ⟨j1, j2⟩ := (hm k).1 hk
      exact (hm k').2 ⟨h4 _ j1 z hz i1 _ (r.toLinkRel D.vtx g₀), .trans _ _ _ j2 (near z hz _ _ j1 r)⟩
  -- the closed walks with their labels act on the labelled tiles and, by translations, on the plane
  let Γ := labelGroup a c₀ hwf hpp ha
  have hΓ : ∀ t : Γ, LabelReach D.toGluing D.pair a c₀ c₀ t.1.1 t.1.2.toAdd := fun t => t.2
  have hupper : ∀ t : Γ, g₀ * t.1.1 * g₀⁻¹ ∈ upperSL := fun t => by
    obtain ⟨ε, -, h10, -⟩ := cusp_conj D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ (hΓ t).toCuspReach
    exact h10
  let φ : Γ →* upperSL :=
    { toFun := fun t => ⟨g₀ * t.1.1 * g₀⁻¹, hupper t⟩
      map_one' := by apply Subtype.ext; simp
      map_mul' := fun s t => by apply Subtype.ext; simp only [Subgroup.coe_mul, Prod.fst_mul]; group }
  letI : MulAction Γ ℂ := MulAction.compHom ℂ φ
  letI : MulAction Γ J :=
    { smul := fun t j => labelIdxSMul (hΓ t) j
      one_smul := fun j => Subtype.ext (Prod.ext (linkIdx_one_smul j.1.1) (zero_add _))
      mul_smul := fun s t j => Subtype.ext (Prod.ext
        (linkIdx_mul_smul (hΓ s).toCuspReach (hΓ t).toCuspReach j.1.1) (add_assoc _ _ _)) }
  have hsm : ∀ (t : Γ) (z : ℂ), t • z = z + cuspShift g₀ t.1.1 := fun t z =>
    conj_smul_eq D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ (hΓ t).toCuspReach (hupper t) z
  have hiso : ∀ (t : Γ) (x y : ℂ), dist (t • x) (t • y) = dist x y := by
    intro t x y; rw [hsm, hsm, dist_add_right]
  have hτ : ∀ (t : Γ) j y, t • y ∈ τ (t • j) ↔ y ∈ τ j := by
    intro t j y
    rw [hsm]
    exact mem_linkTile_smul D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ hdet (hΓ t).toCuspReach j.1.1 y
  have hR1 : ∀ (t : Γ) y j k, R y j k → R (t • y) (t • j) (t • k) := by
    intro t y j k h
    rw [hsm]
    exact labelRel_smul D.vtx g₀ ψ hψ0 hpv' hμ₀ hg₀ hdet (hΓ t) h
  have hR : ∀ (t : Γ) y j k, R (t • y) (t • j) (t • k) ↔ R y j k := by
    intro t y j k
    refine ⟨fun h => ?_, hR1 t y j k⟩
    have h2 := hR1 t⁻¹ _ _ _ h
    simp only [inv_smul_smul] at h2
    exact h2
  -- one labelled tile for each corner that a walk reaches
  have hrep : ∀ c : {c : Fin n × Fin 4 // ∃ p : SL2C × A, LabelReach D.toGluing D.pair a c₀ c p.1 p.2},
      ∃ p : SL2C × A, LabelReach D.toGluing D.pair a c₀ c.1 p.1 p.2 := fun c => c.2
  choose rep hrep using hrep
  have hfin := Set.finite_range fun c : {c : Fin n × Fin 4 // ∃ p : SL2C × A,
      LabelReach D.toGluing D.pair a c₀ c p.1 p.2} =>
    (⟨(⟨(c.1, (rep c).1), (hrep c).toCuspReach⟩, (rep c).2), hrep c⟩ : J)
  have hA : ∀ a ∈ hfin.toFinset, IsCompact (τ a) := fun a _ => tri_isCompact _ _ _ (ho a.1.1)
  have hcover : ∀ j : J, ∃ t : Γ, t • j ∈ hfin.toFinset := by
    intro j
    let c : {c : Fin n × Fin 4 // ∃ p : SL2C × A, LabelReach D.toGluing D.pair a c₀ c p.1 p.2} :=
      ⟨j.1.1.1.1, (j.1.1.1.2, j.1.2), j.2⟩
    refine ⟨⟨((rep c).1 * j.1.1.1.2⁻¹, .ofAdd ((rep c).2 + -j.1.2)), (hrep c).trans (j.2.symm hwf hpp ha)⟩, ?_⟩
    rw [Set.Finite.mem_toFinset]
    refine ⟨c, Subtype.ext (Prod.ext (Subtype.ext ?_) ?_)⟩
    · change (j.1.1.1.1, (rep c).1) = (j.1.1.1.1, (rep c).1 * j.1.1.1.2⁻¹ * j.1.1.1.2)
      rw [inv_mul_cancel_right]
    · exact (neg_add_cancel_right (rep c).2 j.1.2).symm
  let j₀ : J := ⟨(⟨(c₀, 1), CuspReach.base⟩, 0), .base⟩
  have hP₀ : _ ∈ τ j₀ := linkVertex_mem_linkTile D.vtx g₀ (ho j₀.1.1) _ (linkCorners_ne c₀.2).1
  haveI : Nonempty (Developed τ R) := ⟨Quotient.mk _ ⟨(j₀, _), hP₀⟩⟩
  -- the surface is connected
  haveI : PreconnectedSpace (Developed τ R) := by
    letI : Setoid (TilePt τ) := devSetoid τ R
    let mk : TilePt τ → Developed τ R := Quotient.mk _
    have hmk : Continuous mk := continuous_quotient_mk'
    let S : J → Set (Developed τ R) := fun j => Set.range fun y : τ j => mk ⟨(j, y.1), y.2⟩
    have hS : ∀ j, IsPreconnected (S j) := by
      intro j
      have hc : Continuous fun y : τ j => mk ⟨(j, y.1), y.2⟩ :=
        hmk.comp (Continuous.subtype_mk (continuous_const.prodMk continuous_subtype_val) _)
      have hcj : IsPreconnected (τ j) := (hconvex _ _ _).isPreconnected
      haveI := isPreconnected_iff_preconnectedSpace.mp hcj
      exact isPreconnected_range hc
    set x₀ := mk ⟨(j₀, _), hP₀⟩
    have key : ∀ c h b (hr : LabelReach D.toGluing D.pair a c₀ c h b),
        S ⟨(⟨(c, h), hr.toCuspReach⟩, b), hr⟩ ⊆ connectedComponent x₀ := by
      intro c h b hr
      induction hr with
      | base => exact (hS j₀).subset_connectedComponent ⟨⟨_, hP₀⟩, rfl⟩
      | @step c h b k hk hr ih =>
        set j : J := ⟨(⟨(c, h), hr.toCuspReach⟩, b), hr⟩
        change S (labelCross j k hk) ⊆ _
        obtain ⟨hxm, -, hxk, -, -⟩ := linkEdge_ne j.1.1.1.1.2 k hk.symm
        set x := (linkEdge j.1.1.1.1.2 k).1
        have hPj : _ ∈ τ j := linkVertex_mem_linkTile D.vtx g₀ (ho j.1.1) x hxm
        obtain ⟨d, hd, hp⟩ := hpv j.1.1.1.1.1 k x hxk
        have hPj' := linkVertex_cross D.vtx g₀ j.1.1 k hk x hd hp
        have hxm' : D.perm j.1.1.1.1.1 k x ≠ (linkCross j.1.1 k hk).1.1.2 := fun e =>
          hxm (perm_injective hwf _ _ e)
        have hmem' : _ ∈ τ (labelCross j k hk) := linkVertex_mem_linkTile D.vtx g₀ (ho (linkCross j.1.1 k hk)) _ hxm'
        rw [hPj'] at hmem'
        have heq : mk ⟨(labelCross j k hk, linkVertex D.vtx g₀ j.1.1 x), hmem'⟩ =
            mk ⟨(j, linkVertex D.vtx g₀ j.1.1 x), hPj⟩ :=
          Quotient.sound (Relation.EqvGen.rel _ _ ⟨rfl, Relation.EqvGen.symm _ _
            (Relation.EqvGen.rel _ _ ⟨hPj, hmem', k, hk, rfl⟩)⟩)
        have hin : mk ⟨(labelCross j k hk, linkVertex D.vtx g₀ j.1.1 x), hmem'⟩ ∈
            connectedComponent x₀ := by
          rw [heq]; exact ih ⟨⟨_, hPj⟩, rfl⟩
        rw [connectedComponent_eq hin]
        exact (hS _).subset_connectedComponent ⟨⟨_, hmem'⟩, rfl⟩
    have hU : Set.univ ⊆ connectedComponent x₀ := by
      intro q _
      induction q using Quotient.inductionOn with
      | h q =>
        obtain ⟨⟨⟨⟨⟨⟨c, h⟩, h'⟩, b⟩, hr⟩, y⟩, hy⟩ := q
        exact key c h b hr ⟨⟨y, hy⟩, rfl⟩
    exact ⟨by rw [← Set.univ_subset_iff.mp hU]; exact isPreconnected_connectedComponent⟩
  have hbij := devMap_bijective_of_cocompact τ R (fun y k k' h => .symm _ _ h)
    hstar hiso hτ hR hfin.toFinset hA hcover
  -- a tile has only one label
  let u : J := ⟨(⟨(c, h), r.toCuspReach⟩, b), r⟩
  let u' : J := ⟨(⟨(c, h), r'.toCuspReach⟩, b'), r'⟩
  have hy : _ ∈ τ u := linkVertex_mem_linkTile D.vtx g₀ (ho u.1.1) _ (linkCorners_ne c.2).1
  have h1 : R _ u u' := rel_of_devMap (R := R) (fun y => Relation.EqvGen.is_equivalence _)
    hbij.1 hy hy
  exact (congrArg (fun j : J => j.1.2) (hun hy h1 rfl)).symm

end QOU.HyperbolicVolume.Angled
