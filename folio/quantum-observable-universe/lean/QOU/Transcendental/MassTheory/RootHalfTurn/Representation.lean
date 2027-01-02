import QOU.Transcendental.MassTheory.RootHalfTurn.RootLift

/-!
# The representation of the fundamental group by the KZ monodromy of the roots

Fix a parameter `z` with three different roots and an order `x` of them. A loop `γ` at `z` moves
the roots along a path `Γ` from `x` to `x ∘ π`. `exists_rep` gives the homomorphism `Θ` from the
fundamental group of the complement of the discriminant with `Θ(γ) = ρ(π) T(Γ)`: this is the
monodromy of the Knizhnik-Zamolodchikov connection on the unordered configurations, pulled back
along `z ↦ {X₀(z), X₁(z), X₂(z)}`.

Archimedean step: T3 lift_homotopic
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open QOU.Brings.ColourCubicMorse Topology Set _root_.KZHolonomy

/-- **Homotopic paths of the parameter move the roots along homotopic paths.** -/
theorem lift_homotopic {z z' : Base} {γ γ' : Path z z'} (h : γ.Homotopic γ') {x y y' : confSet 3}
    (Γ : Path x y) (Γ' : Path x y') (hΓ : ∀ t, IsRoots (Γ t) (γ t))
    (hΓ' : ∀ t, IsRoots (Γ' t) (γ' t)) :
    ∃ e : y = y', Γ.Homotopic (Γ'.cast rfl e) := by
  obtain ⟨F⟩ := h
  -- the three roots as paths in the covering
  let G : Fin 3 → C(unitInterval, (fun e : Curve => e.1.2) ⁻¹' {z : ℂ | Δ z ≠ 0}) := fun i =>
    ⟨fun t => pt (hΓ t) i, by
      refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
      exact ((continuous_apply i).comp (continuous_subtype_val.comp Γ.continuous)).prodMk
        (continuous_subtype_val.comp γ.continuous)⟩
  let G' : Fin 3 → C(unitInterval, (fun e : Curve => e.1.2) ⁻¹' {z : ℂ | Δ z ≠ 0}) := fun i =>
    ⟨fun t => pt (hΓ' t) i, by
      refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
      exact ((continuous_apply i).comp (continuous_subtype_val.comp Γ'.continuous)).prodMk
        (continuous_subtype_val.comp γ'.continuous)⟩
  have h0 : ∀ i, G i 0 = G' i 0 := fun i => Subtype.ext (Subtype.ext (Prod.ext
    (by change (Γ 0).1 i = (Γ' 0).1 i; rw [Γ.source, Γ'.source])
    (by change (γ 0).1 = (γ' 0).1; rw [γ.source, γ'.source])))
  let H := fun i => cov.liftHomotopyRel F (f₀' := G i) (f₁' := G' i) ⟨0, Or.inl rfl, h0 i⟩
    (funext fun t => rfl) (funext fun t => rfl)
  have hH : ∀ i s, {z : ℂ | Δ z ≠ 0}.restrictPreimage (fun e : Curve => e.1.2) (H i s) = F s :=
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

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- `u` is the monodromy of the loop `γ`. -/
def Val {z : Base} (x : confSet 3) (γ : Path z z) (u : Aˣ) : Prop :=
  ∃ (π : Equiv.Perm (Fin 3)) (Γ : Path x (permC π x)), (∀ t, IsRoots (Γ t) (γ t)) ∧
    u = permU ρ π * transp ρ κ c Γ

lemma permC_injective (x : confSet 3) {π τ : Equiv.Perm (Fin 3)} (h : permC π x = permC τ x) :
    π = τ := Equiv.ext fun i => x.2 (congrFun (congrArg Subtype.val h) i)

lemma exists_val {z : Base} {x : confSet 3} (hx : IsRoots x z) (γ : Path z z) :
    ∃ u, Val ρ κ c x γ u := by
  obtain ⟨y, Γ, h⟩ := exists_lift γ hx
  have h1 := h 1
  rw [Γ.target, γ.target] at h1
  obtain ⟨π, rfl⟩ := exists_perm hx h1
  exact ⟨_, π, Γ, h, rfl⟩

lemma val_unique {z : Base} {x : confSet 3} {γ γ' : Path z z} (h : γ.Homotopic γ') {u u' : Aˣ}
    (hu : Val ρ κ c x γ u) (hu' : Val ρ κ c x γ' u') : u = u' := by
  obtain ⟨π, Γ, hΓ, rfl⟩ := hu
  obtain ⟨π', Γ', hΓ', rfl⟩ := hu'
  obtain ⟨e, he⟩ := lift_homotopic h Γ Γ' hΓ hΓ'
  obtain rfl := permC_injective x e
  rw [transp_homotopic ρ κ c he]
  rfl

lemma isRoots_perm {x : confSet 3} {z : ℂ} (h : IsRoots x z) (π : Equiv.Perm (Fin 3)) :
    IsRoots (permC π x) z := isRoots_of_root fun i => h.root (π i)

lemma val_trans {z : Base} {x : confSet 3} {γ γ' : Path z z} {u u' : Aˣ}
    (hu : Val ρ κ c x γ u) (hu' : Val ρ κ c x γ' u') : Val ρ κ c x (γ.trans γ') (u' * u) := by
  obtain ⟨π, Γ, hΓ, rfl⟩ := hu
  obtain ⟨π', Γ', hΓ', rfl⟩ := hu'
  let Γ₂ : Path (permC π x) (permC (π' * π) x) := (Γ'.map (permC π).continuous).cast rfl rfl
  refine ⟨π' * π, Γ.trans Γ₂, fun t => ?_, ?_⟩
  · rw [Path.trans_apply, Path.trans_apply]
    split_ifs
    · exact hΓ _
    · exact isRoots_perm (hΓ' _) π
  · have e : transp ρ κ c Γ₂ = _ := transp_perm ρ κ c π Γ'
    rw [permU_mul, transp_trans, e]
    group

/-- **The monodromy representation.** -/
lemma exists_rep {z : Base} {x : confSet 3} (hx : IsRoots x z) :
    ∃ Θ : FundamentalGroup Base z →* Aˣ, ∀ (γ : Path z z) (u : Aˣ), Val ρ κ c x γ u →
      Θ (FundamentalGroup.fromPath ⟦γ⟧) = u := by
  choose v hv using exists_val ρ κ c hx
  let f : Path.Homotopic.Quotient z z → Aˣ :=
    Quotient.lift v fun γ γ' h => val_unique ρ κ c h (hv γ) (hv γ')
  refine ⟨MonoidHom.mk' (fun p => f p.asHom) fun p q => ?_, fun γ u hu =>
    val_unique ρ κ c (Path.Homotopic.refl γ) (hv γ) hu⟩
  rw [FundamentalGroup.mul_def]
  change f (q.asHom.trans p.asHom) = f p.asHom * f q.asHom
  generalize p.asHom = a
  generalize q.asHom = b
  induction a using Quotient.inductionOn with | _ γ =>
  induction b using Quotient.inductionOn with | _ γ' =>
  exact val_unique ρ κ c (Path.Homotopic.refl _) (hv _) (val_trans ρ κ c (hv γ') (hv γ))

end QOU.Mass.RootHalfTurn
