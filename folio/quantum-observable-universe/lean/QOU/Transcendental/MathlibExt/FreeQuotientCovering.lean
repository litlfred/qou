import Mathlib.Topology.Covering
import Mathlib.Topology.Algebra.ConstMulAction

/-!
# The quotient by a free action of a finite group is a covering

Let a finite group `G` act freely and continuously on a Hausdorff space `E`. Then the orbit map
`E → E / G` is a covering map (`isCoveringMap_quotient_of_free`).

Given `e`, the points `g • e` for `g ≠ 1` differ from `e`, so a Hausdorff separation of `e` from
each of them, intersected over the finitely many `g`, gives an open `U ∋ e` with `g • U` disjoint
from `U` for every `g ≠ 1`. The orbit map is injective on `U`, continuous and open, so it maps `U`
homeomorphically onto the open set `π(U)`, and `π⁻¹(π(U))` is the disjoint union of the
translates `g • U`. Sending `z` to `(π z, g)`, where `g` is the one element with `g⁻¹ • z ∈ U`,
is then a homeomorphism `π⁻¹(π(U)) ≃ π(U) × G` over `π(U)`.

Archimedean step: T3 isCoveringMap_quotient_of_free
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FreeQuotientCovering

open Set

universe u v

/-- **The orbit map of a free action of a finite group on a Hausdorff space is a covering.** -/
theorem isCoveringMap_quotient_of_free {G : Type v} {E : Type u} [Group G] [Finite G]
    [TopologicalSpace E] [T2Space E] [MulAction G E] [ContinuousConstSMul G E]
    (hfree : ∀ (g : G) (x : E), g • x = x → g = 1) :
    IsCoveringMap (Quotient.mk (MulAction.orbitRel G E)) := by
  letI : TopologicalSpace G := ⊥
  haveI : DiscreteTopology G := ⟨rfl⟩
  set π := Quotient.mk (MulAction.orbitRel G E) with hπ
  have hopen : IsOpenMap π := isOpenMap_quotient_mk'_mul
  have hcont : Continuous π := continuous_quot_mk
  have hπeq : ∀ a b : E, π a = π b ↔ ∃ g : G, g • b = a := fun a b =>
    Quotient.eq.trans (MulAction.orbitRel_apply.trans MulAction.mem_orbit_iff)
  intro x
  obtain ⟨e, rfl⟩ := Quotient.mk_surjective x
  -- an open `U ∋ e` disjoint from its nontrivial translates
  have sep : ∀ g : G, ∃ V W : Set E, IsOpen V ∧ IsOpen W ∧ e ∈ V ∧ g • e ∈ W ∧
      (g ≠ 1 → Disjoint V W) := by
    intro g
    by_cases hg : g = 1
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial, fun h => (h hg).elim⟩
    · have hne : e ≠ g • e := fun h => hg (hfree g e h.symm)
      obtain ⟨V, W, hV, hW, heV, hgW, hd⟩ := t2_separation hne
      exact ⟨V, W, hV, hW, heV, hgW, fun _ => hd⟩
  choose V W hV hW heV hgW hd using sep
  set U : Set E := ⋂ g, V g ∩ (fun y => g • y) ⁻¹' W g with hUdef
  have hU : IsOpen U :=
    isOpen_iInter_of_finite fun g => (hV g).inter ((hW g).preimage (continuous_const_smul g))
  have heU : e ∈ U := mem_iInter.2 fun g => ⟨heV g, hgW g⟩
  have hdisj : ∀ (g : G) (u : E), u ∈ U → g • u ∈ U → g = 1 := by
    intro g u hu hgu
    by_contra hg
    exact Set.disjoint_left.1 (hd g hg) (mem_iInter.1 hgu g).1 (mem_iInter.1 hu g).2
  -- the orbit map is a homeomorphism from `U` onto `π '' U`
  have hinj : ∀ u ∈ U, ∀ u' ∈ U, π u = π u' → u = u' := by
    intro u hu u' hu' h
    obtain ⟨g, hg⟩ := (hπeq u u').1 h
    have h1 := hdisj g u' hu' (hg ▸ hu)
    rw [← hg, h1, one_smul]
  let Ψe : U ≃ π '' U := Equiv.ofBijective (fun u => ⟨π u, u, u.2, rfl⟩)
    ⟨fun a b h => Subtype.ext (hinj a a.2 b b.2 (congrArg Subtype.val h)),
      fun ⟨_, u, hu, h⟩ => ⟨⟨u, hu⟩, Subtype.ext h⟩⟩
  have hΨc : Continuous Ψe := (hcont.comp continuous_subtype_val).subtype_mk _
  have hΨo : IsOpenMap Ψe := by
    intro s hs
    obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.1 hs
    have h : Ψe '' (Subtype.val ⁻¹' t) = Subtype.val ⁻¹' (π '' (t ∩ U)) := by
      ext ⟨y, hy⟩
      constructor
      · rintro ⟨u, hut, hu⟩
        exact ⟨u.1, ⟨hut, u.2⟩, congrArg Subtype.val hu⟩
      · rintro ⟨u, ⟨hut, huU⟩, hu⟩
        exact ⟨⟨u, huU⟩, hut, Subtype.ext hu⟩
    rw [h]
    exact (hopen _ (ht.inter hU)).preimage continuous_subtype_val
  let Ψ : U ≃ₜ π '' U := Ψe.toHomeomorphOfContinuousOpen hΨc hΨo
  have hΨ : ∀ u : U, (Ψ u).1 = π u := fun _ => rfl
  -- the sheet of a point over `π '' U`
  have hex : ∀ z : π ⁻¹' (π '' U), ∃ g : G, g⁻¹ • z.1 ∈ U := by
    rintro ⟨z, u, hu, huz⟩
    obtain ⟨g, hg⟩ := (hπeq u z).1 huz
    exact ⟨g⁻¹, by rwa [inv_inv, hg]⟩
  choose σ hσ using hex
  have huniq : ∀ (z : π ⁻¹' (π '' U)) (g : G), g⁻¹ • z.1 ∈ U → g = σ z := by
    intro z g hg
    have h1 : ((σ z)⁻¹ * g) • (g⁻¹ • z.1) ∈ U := by
      rw [smul_smul, mul_assoc, mul_inv_cancel, mul_one]; exact hσ z
    exact (inv_mul_eq_one.1 (hdisj ((σ z)⁻¹ * g) _ hg h1)).symm
  have hmem : ∀ (g : G) (u : U), π (g • u.1) ∈ π '' U :=
    fun g u => ⟨u.1, u.2, ((hπeq _ _).2 ⟨g, rfl⟩).symm⟩
  let H : π ⁻¹' (π '' U) ≃ₜ π '' U × G :=
    { toFun := fun z => (⟨π z.1, z.2⟩, σ z)
      invFun := fun bg => ⟨bg.2 • (Ψ.symm bg.1).1, by
        show π _ ∈ π '' U
        exact hmem _ _⟩
      left_inv := fun z => by
        have h : Ψ.symm ⟨π z.1, z.2⟩ = ⟨(σ z)⁻¹ • z.1, hσ z⟩ := by
          apply Ψ.injective
          rw [Homeomorph.apply_symm_apply]
          exact Subtype.ext ((hπeq _ _).2 ⟨(σ z)⁻¹, rfl⟩).symm
        apply Subtype.ext
        simp only
        rw [h, smul_inv_smul]
      right_inv := fun bg => by
        obtain ⟨b, g⟩ := bg
        have hb : π (Ψ.symm b).1 = b.1 := by rw [← hΨ, Homeomorph.apply_symm_apply]
        refine Prod.ext (Subtype.ext ?_) ?_
        · show π (g • (Ψ.symm b).1) = b.1
          rw [← hb]; exact (hπeq _ _).2 ⟨g, rfl⟩
        · show σ _ = g
          refine (huniq _ g ?_).symm
          show g⁻¹ • g • (Ψ.symm b).1 ∈ U
          rw [inv_smul_smul]; exact (Ψ.symm b).2
      continuous_toFun := by
        refine ((hcont.comp continuous_subtype_val).subtype_mk _).prodMk ?_
        refine continuous_discrete_rng.2 fun g => ?_
        have h : σ ⁻¹' {g} = Subtype.val ⁻¹' ((fun y => g⁻¹ • y) ⁻¹' U) := by
          ext z
          constructor
          · rintro rfl; exact hσ z
          · intro hz; exact (huniq z g hz).symm
        rw [h]
        exact (hU.preimage (continuous_const_smul _)).preimage continuous_subtype_val
      continuous_invFun := by
        refine Continuous.subtype_mk ?_ _
        refine continuous_prod_of_discrete_right.2 fun g => ?_
        exact (continuous_const_smul g).comp
          (continuous_subtype_val.comp (Ψ.symm.continuous.comp continuous_id)) }
  have hev : IsEvenlyCovered π (π e) G :=
    ⟨inferInstance, π '' U, ⟨e, heU, rfl⟩, hopen U hU, (hopen U hU).preimage hcont, H,
      fun _ => rfl⟩
  exact hev.to_isEvenlyCovered_preimage

end MathlibExt.FreeQuotientCovering
