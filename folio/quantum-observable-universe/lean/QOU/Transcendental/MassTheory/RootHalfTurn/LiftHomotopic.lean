import QOU.Transcendental.MassTheory.RootHalfTurn.RootLift

/-!
# `lift_homotopic`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Representation`,
where the overview is.

Archimedean step: T3 lift_homotopic
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Mass.ColourCubicRoots QOU.Brings.ColourCubicMorse Topology Set _root_.KZHolonomy

/-- **Homotopic paths of the parameter move the roots along homotopic paths.** -/
theorem lift_homotopic {z z' : Base} {γ γ' : Path z z'} (h : γ.Homotopic γ') {x y y' : confSet 3}
    (Γ : Path x y) (Γ' : Path x y') (hΓ : ∀ t, IsRoots (Γ t) (γ t))
    (hΓ' : ∀ t, IsRoots (Γ' t) (γ' t)) :
    ∃ e : y = y', Γ.Homotopic (Γ'.cast rfl e) := by
  have cov := isCoveringMapOn_root.isCoveringMap_restrictPreimage
  obtain ⟨F⟩ := h
  -- the three roots as paths in the covering
  let G : Fin 3 → C(unitInterval, rootProj ⁻¹' {z : ℂ | Δ z ≠ 0}) := fun i =>
    ⟨fun t => pt (hΓ t) i, by
      refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
      exact ((continuous_apply i).comp (continuous_subtype_val.comp Γ.continuous)).prodMk
        (continuous_subtype_val.comp γ.continuous)⟩
  let G' : Fin 3 → C(unitInterval, rootProj ⁻¹' {z : ℂ | Δ z ≠ 0}) := fun i =>
    ⟨fun t => pt (hΓ' t) i, by
      refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
      exact ((continuous_apply i).comp (continuous_subtype_val.comp Γ'.continuous)).prodMk
        (continuous_subtype_val.comp γ'.continuous)⟩
  have h0 : ∀ i, G i 0 = G' i 0 := fun i => Subtype.ext (Subtype.ext (Prod.ext
    (by change (Γ 0).1 i = (Γ' 0).1 i; rw [Γ.source, Γ'.source])
    (by change (γ 0).1 = (γ' 0).1; rw [γ.source, γ'.source])))
  let H := fun i => cov.liftHomotopyRel F (f₀' := G i) (f₁' := G' i) ⟨0, Or.inl rfl, h0 i⟩
    (funext fun t => rfl) (funext fun t => rfl)
  have hH : ∀ i s, {z : ℂ | Δ z ≠ 0}.restrictPreimage rootProj (H i s) = F s :=
    fun i s => congrFun (cov.liftHomotopy_lifts F.toContinuousMap (G i)
      fun t => F.apply_zero t) s
  have hz : ∀ i s, (H i s).1.1.2 = (F s).1 := fun i s => congrArg Subtype.val (hH i s)
  have hinj : ∀ s, Function.Injective fun i => (H i s).1.1.1 := fun s i j e => by
    have h1 : H i s = H j s :=
      Subtype.ext (Subtype.ext (Prod.ext e ((hz i s).trans (hz j s).symm)))
    have h2 := cov.eq_of_comp_eq (H i).continuous (H j).continuous
      (funext fun s => (hH i s).trans (hH j s).symm) s h1
    have h3 := congrFun h2 (0, 0)
    have h4 : ∀ i, H i (0, 0) = G i 0 := fun i => (H i).apply_zero 0
    rw [h4, h4] at h3
    exact (Γ 0).2 (congrArg (fun e => e.1.1.1) h3)
  let K : unitInterval × unitInterval → confSet 3 := fun s => ⟨_, hinj s⟩
  have hK : Continuous K := by
    refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
    exact continuous_fst.comp (continuous_subtype_val.comp
      (continuous_subtype_val.comp (H i).continuous))
  have k0 : ∀ t, K (0, t) = Γ t := fun t => Subtype.ext (funext fun i =>
    congrArg (fun e => e.1.1.1) ((H i).apply_zero t))
  have k1 : ∀ t, K (1, t) = Γ' t := fun t => Subtype.ext (funext fun i =>
    congrArg (fun e => e.1.1.1) ((H i).apply_one t))
  have kr : ∀ s, ∀ t ∈ ({0, 1} : Set unitInterval), K (s, t) = Γ t := fun s t ht =>
    Subtype.ext (funext fun i => congrArg (fun e => e.1.1.1) ((H i).eq_fst s ht))
  have e : y = y' := by
    have := (kr 1 1 (Or.inr rfl)).symm.trans (k1 1)
    rwa [Γ.target, Γ'.target] at this
  subst e
  exact ⟨rfl, ⟨{ toFun := K, continuous_toFun := hK, map_zero_left := k0, map_one_left := k1,
                 prop' := kr }⟩⟩

end QOU.Mass.RootHalfTurn
