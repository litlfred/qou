import QOU.Transcendental.MathlibExt.IndiscreteSeparation
import Mathlib.Topology.Covering
import Mathlib.CategoryTheory.Endomorphism

/-!
# Coverings from free actions

* `IsCoveringMap.of_mulAction`: let `G` act on `E` by homeomorphisms, such that every point has a
  neighbourhood that all `g ≠ 1` move off itself. A quotient map `p : E → B` whose fibres are the
  orbits is a covering map.
* `SSet.isCoveringMap_toTop`: let `G` act on a simplicial set `E` whose vertices are labelled, such that
  the action on the labels is free. If the fibres of `p : E ⟶ K` are the orbits, then the realization
  of `p` is a covering map.
-/

open CategoryTheory Opposite Simplicial Topology

universe u v

section Topological

variable {G : Type v} {E B : Type*} [Group G] [TopologicalSpace E] [TopologicalSpace B]
  [MulAction G E] [ContinuousConstSMul G E] {p : E → B}

/-- The image of an open set under the quotient by a group action is open. -/
theorem isOpen_image_of_mulAction (hp : IsQuotientMap p)
    (orb : ∀ x y, p x = p y ↔ ∃ g : G, g • x = y) {V : Set E} (hV : IsOpen V) :
    IsOpen (p '' V) := by
  rw [← hp.isOpen_preimage]
  have : p ⁻¹' (p '' V) = ⋃ g : G, (fun x => g • x) ⁻¹' V := by
    ext x
    simp only [Set.mem_preimage, Set.mem_image, Set.mem_iUnion]
    constructor
    · rintro ⟨y, hy, e⟩
      obtain ⟨g, rfl⟩ := (orb _ _).mp e.symm
      exact ⟨g, hy⟩
    · rintro ⟨g, hg⟩
      exact ⟨_, hg, ((orb _ _).mpr ⟨g, rfl⟩).symm⟩
  rw [this]
  exact isOpen_iUnion fun g => hV.preimage (continuous_const_smul g)

/-- The quotient by a group action is an open map. -/
theorem isOpenMap_of_mulAction (hp : IsQuotientMap p)
    (orb : ∀ x y, p x = p y ↔ ∃ g : G, g • x = y) : IsOpenMap p := fun _ =>
  isOpen_image_of_mulAction hp orb

/-- A quotient by an action that moves small open sets off themselves is a covering map. -/
theorem IsCoveringMap.of_mulAction (hp : IsQuotientMap p)
    (orb : ∀ x y, p x = p y ↔ ∃ g : G, g • x = y)
    (sep : ∀ x : E, ∃ U : Set E, IsOpen U ∧ x ∈ U ∧ ∀ g : G, g ≠ 1 → ∀ y ∈ U, g • y ∉ U) :
    IsCoveringMap p := by
  letI : TopologicalSpace G := ⊥
  haveI : DiscreteTopology G := ⟨rfl⟩
  have op := isOpenMap_of_mulAction hp orb
  intro b
  obtain ⟨x, rfl⟩ := hp.surjective b
  obtain ⟨U, hU, hx, sep⟩ := sep x
  refine IsEvenlyCovered.to_isEvenlyCovered_preimage (I := G) ⟨inferInstance, p '' U, ⟨x, hx, rfl⟩,
    op U hU, (op U hU).preimage hp.continuous, ?_⟩
  -- the orbit map of `U`
  let ψ : U × G → p ⁻¹' (p '' U) := fun w =>
    ⟨w.2 • w.1.1, w.1.1, w.1.2, (orb _ _).mpr ⟨w.2, rfl⟩⟩
  have hψ : Function.Bijective ψ := by
    constructor
    · rintro ⟨⟨u, hu⟩, g⟩ ⟨⟨u', hu'⟩, g'⟩ e
      have e : g • u = g' • u' := congrArg Subtype.val e
      have h : (g'⁻¹ * g) • u = u' := by rw [mul_smul, e, inv_smul_smul]
      by_cases hg : g'⁻¹ * g = 1
      · rw [hg, one_smul] at h
        subst h
        rw [inv_mul_eq_one.mp hg]
      · exact absurd (h ▸ hu') (sep _ hg u hu)
    · rintro ⟨y, u, hu, e⟩
      obtain ⟨g, rfl⟩ := (orb _ _).mp e
      exact ⟨⟨⟨u, hu⟩, g⟩, rfl⟩
  have cψ : Continuous ψ := by
    refine Continuous.subtype_mk (continuous_prod_of_discrete_right.mpr fun g => ?_) _
    exact (continuous_const_smul g).comp continuous_subtype_val
  have oψ : IsOpenMap ψ := by
    refine isOpenMap_prod_of_discrete_right.mpr fun g => ?_
    intro V hV
    have h : IsOpen ((fun x => g • x) '' (Subtype.val '' V)) :=
      isOpenMap_smul g _ (hU.isOpenMap_subtype_val V hV)
    convert h.preimage (continuous_subtype_val (p := fun y => y ∈ p ⁻¹' (p '' U))) using 1
    ext y
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨u.1, ⟨u, hu, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨u, hu, rfl⟩, e⟩
      exact ⟨u, hu, Subtype.ext e⟩
  let H : U × G ≃ₜ p ⁻¹' (p '' U) :=
    (Equiv.ofBijective ψ hψ).toHomeomorphOfContinuousOpen cψ oψ
  -- `U` is homeomorphic to its image
  let φ : U → p '' U := fun u => ⟨p u, u, u.2, rfl⟩
  have hφ : Function.Bijective φ := by
    constructor
    · intro u u' e
      obtain ⟨g, hg⟩ := (orb _ _).mp (congrArg Subtype.val e)
      by_cases h : g = 1
      · rw [h, one_smul] at hg; exact Subtype.ext hg
      · exact absurd (hg ▸ u'.2) (sep g h u u.2)
    · rintro ⟨_, u, hu, rfl⟩
      exact ⟨⟨u, hu⟩, rfl⟩
  have oφ : IsOpenMap φ := by
    intro V hV
    convert (op _ (hU.isOpenMap_subtype_val V hV)).preimage
      (continuous_subtype_val (p := fun y => y ∈ p '' U)) using 1
    ext y
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨u.1, ⟨u, hu, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨u, hu, rfl⟩, e⟩
      exact ⟨u, hu, Subtype.ext e⟩
  let J : U ≃ₜ p '' U := (Equiv.ofBijective φ hφ).toHomeomorphOfContinuousOpen
    ((hp.continuous.comp continuous_subtype_val).subtype_mk _) oφ
  refine ⟨H.symm.trans (J.prodCongr (Homeomorph.refl G)), fun y => ?_⟩
  obtain ⟨⟨u, g⟩, rfl⟩ := H.surjective y
  rw [Homeomorph.trans_apply, H.symm_apply_apply]
  exact (orb _ _).mpr ⟨g, rfl⟩

end Topological

namespace SSet

open TopCat

variable {G : Type v} [Group G] {E K : SSet.{u}} {D : Type u} (ρ : G →* End E)

/-- The action on the realization. -/
@[reducible] noncomputable def realizationAction : MulAction G (toTop.obj E) where
  smul g x := toTop.map (ρ g) x
  one_smul x := by
    change toTop.map (ρ 1) x = x
    rw [map_one]
    exact ConcreteCategory.congr_hom (toTop.map_id E) x
  mul_smul g h x := by
    change toTop.map (ρ (g * h)) x = toTop.map (ρ g) (toTop.map (ρ h) x)
    rw [map_mul]
    exact ConcreteCategory.congr_hom (toTop.map_comp (ρ h) (ρ g)) x

variable {ρ} {p : E ⟶ K}

theorem surjective_toTop_map (h : ∀ n, Function.Surjective (p.app (op ⦋n⦌))) :
    Function.Surjective (toTop.map p) := fun b => by
  obtain ⟨n, x, t, rfl⟩ := exists_pointOf b
  obtain ⟨y, rfl⟩ := h n x
  exact ⟨pointOf y t, toTop_map_pointOf p y t⟩

theorem isQuotientMap_toTop_map (h : ∀ n, Function.Surjective (p.app (op ⦋n⦌))) :
    IsQuotientMap (toTop.map p) := by
  refine isQuotientMap_iff.mpr ⟨surjective_toTop_map h, fun U =>
    ⟨fun hU => hU.preimage (toTop.map p).hom.continuous, fun hU => ?_⟩⟩
  rw [isOpen_iff] at hU ⊢
  intro n x
  obtain ⟨y, rfl⟩ := h n x
  convert hU n y using 1
  ext t
  exact iff_of_eq (congrArg (· ∈ U) (toTop_map_pointOf p y t).symm)

section

variable (surj : ∀ n, Function.Surjective (p.app (op ⦋n⦌)))
  (orb : ∀ n (x y : E _⦋n⦌), p.app _ x = p.app _ y ↔ ∃ g, (ρ g).app _ x = y)

include surj orb

/-- A nondegenerate simplex has a nondegenerate image. -/
theorem nonDegenerate_of_orbits {n : ℕ} {y : E _⦋n⦌} (hy : y ∈ E.nonDegenerate n) :
    p.app _ y ∈ K.nonDegenerate n := by
  intro h
  refine hy ?_
  rw [mem_degenerate_iff] at h ⊢
  obtain ⟨m, hm, σ, hσ, z, hz⟩ := h
  obtain ⟨w, rfl⟩ := surj m z
  rw [← FunctorToTypes.naturality] at hz
  obtain ⟨g, hg⟩ := (orb n _ _).mp hz
  exact ⟨m, hm, σ, hσ, (ρ g).app _ w, (FunctorToTypes.naturality _ _ (ρ g) σ.op w).symm.trans hg⟩

/-- The fibres of the realization are the orbits. -/
theorem toTop_map_eq_iff (a b : toTop.obj E) :
    toTop.map p a = toTop.map p b ↔ ∃ g, toTop.map (ρ g) a = b := by
  constructor
  · intro h
    obtain ⟨n, y, s, hy, hs, rfl⟩ := exists_normalForm a
    obtain ⟨m, z, t, hz, ht, rfl⟩ := exists_normalForm b
    rw [toTop_map_pointOf, toTop_map_pointOf] at h
    have e := normalForm_unique (nonDegenerate_of_orbits surj orb hy) hs
      (nonDegenerate_of_orbits surj orb hz) ht h
    obtain rfl := congrArg Sigma.fst e
    have e' := eq_of_heq (Sigma.mk.inj e).2
    obtain rfl := congrArg Prod.snd e'
    obtain ⟨g, rfl⟩ := (orb n _ _).mp (congrArg Prod.fst e')
    exact ⟨g, toTop_map_pointOf _ _ _⟩
  · rintro ⟨g, rfl⟩
    obtain ⟨n, y, s, rfl⟩ := exists_pointOf a
    rw [toTop_map_pointOf, toTop_map_pointOf, toTop_map_pointOf, (orb n _ _).mpr ⟨g, rfl⟩]

end

/-- Every point has a neighbourhood that is moved off itself, if the action on the labels is free. -/
theorem exists_isOpen_label (l : E ⟶ indiscrete D) (σ : G → D → D)
    (hσ : ∀ g, g ≠ 1 → ∀ d, σ g d ≠ d) (hl : ∀ g, ρ g ≫ l = l ≫ indiscrete.map (σ g))
    (a : toTop.obj E) : ∃ U : Set (toTop.obj E), IsOpen U ∧ a ∈ U ∧
      ∀ g, g ≠ 1 → ∀ b ∈ U, toTop.map (ρ g) b ∉ U := by
  obtain ⟨U, hU, ha, h⟩ := exists_isOpen_disjoint (toTop.map l a)
  refine ⟨toTop.map l ⁻¹' U, hU.preimage (toTop.map l).hom.continuous, ha, fun g hg b hb hb' => ?_⟩
  refine h (σ g) (hσ g hg) _ hb ?_
  have e : toTop.map (ρ g) ≫ toTop.map l = toTop.map l ≫ toTop.map (indiscrete.map (σ g)) := by
    rw [← toTop.map_comp, ← toTop.map_comp]
    exact congrArg _ (hl g)
  exact (ConcreteCategory.congr_hom e b) ▸ hb'

variable (ρ) in
/-- The group acts on the realization by continuous maps. -/
theorem continuousConstSMul_realization :
    letI := realizationAction ρ; ContinuousConstSMul G (toTop.obj E) :=
  letI := realizationAction ρ
  ⟨fun g => (toTop.map (ρ g)).hom.continuous⟩

/-- **The realization of a simplicial covering is a covering map.** -/
theorem isCoveringMap_toTop (surj : ∀ n, Function.Surjective (p.app (op ⦋n⦌)))
    (orb : ∀ n (x y : E _⦋n⦌), p.app _ x = p.app _ y ↔ ∃ g, (ρ g).app _ x = y)
    (l : E ⟶ indiscrete D) (σ : G → D → D) (hσ : ∀ g, g ≠ 1 → ∀ d, σ g d ≠ d)
    (hl : ∀ g, ρ g ≫ l = l ≫ indiscrete.map (σ g)) : IsCoveringMap (toTop.map p) := by
  letI := realizationAction ρ
  haveI := continuousConstSMul_realization ρ
  exact IsCoveringMap.of_mulAction (G := G) (isQuotientMap_toTop_map surj)
    (toTop_map_eq_iff surj orb) (exists_isOpen_label l σ hσ hl)

end SSet
