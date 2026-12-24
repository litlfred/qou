import QOU.MathlibExt.CoveringAction.IsOpenMapOfMulAction

/-!
# CoveringAction: `IsCoveringMap.of_mulAction`

* `IsCoveringMap.of_mulAction`: a quotient by an action that moves small open sets off themselves
  is a covering map.

Archimedean step: T3 `IsCoveringMap.of_mulAction`
-/

open CategoryTheory Opposite Simplicial Topology

universe u v

section Topological

variable {G : Type v} {E B : Type*} [Group G] [TopologicalSpace E] [TopologicalSpace B]
  [MulAction G E] [ContinuousConstSMul G E] {p : E → B}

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
