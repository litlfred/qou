import QOU.Transcendental.MassTheory.RootHalfTurn.Segments

/-!
# The KZ transport and the permutations of the points

For every path `γ` of configurations and every permutation `π` of the three points,
`T(γ ∘ π) = ρ(π)⁻¹ T(γ) ρ(π)` (`transp_perm`). At the coupling `κ = 0` every transport is `1`
(`transp_zero`). Both hold for straight segments by the transport equation, and both pass to
compositions and inverses.

Archimedean step: T1 transp_segment
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

/-- Relabelling of the points, `x ↦ x ∘ π`. -/
def permC (π : Equiv.Perm (Fin 3)) : C(confSet 3, confSet 3) where
  toFun x := ⟨x.1 ∘ π, x.2.comp π.injective⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
    exact (continuous_apply _).comp continuous_subtype_val

/-- The transport on homotopy classes. -/
noncomputable def transpQ {x y : confSet 3} (q : Path.Homotopic.Quotient x y) : Aˣ :=
  ((flatCocycle (isOpen_confSet 3) (kzForm_isFlatOn ρ κ c)).transportQ q).unop

lemma transpQ_mk {x y : confSet 3} (γ : Path x y) : transpQ ρ κ c ⟦γ⟧ = transp ρ κ c γ := rfl

lemma transpQ_comp {x y z : FundamentalGroupoid (confSet 3)} (p : x ⟶ y) (q : y ⟶ z) :
    transpQ ρ κ c (p ≫ q) = transpQ ρ κ c q * transpQ ρ κ c p := by
  unfold transpQ
  rw [FundamentalGroupoid.comp_eq, LocalCocycle.transportQ_comp, MulOpposite.unop_mul]

lemma transpQ_inv {x y : FundamentalGroupoid (confSet 3)} (p : x ⟶ y) :
    transpQ ρ κ c (Groupoid.inv p) = (transpQ ρ κ c p)⁻¹ := by
  unfold transpQ
  rw [LocalCocycle.transportQ_inv, MulOpposite.unop_inv]

/-- **The transport equation along a segment and along its relabelling.** -/
theorem transp_segment (π : Equiv.Perm (Fin 3)) {x y : confSet 3} (γ : Path x y)
    (h : ∀ t : unitInterval, (γ t : Fin 3 → ℂ) = (1 - (t : ℝ)) • x.1 + (t : ℝ) • y.1) :
    (transp ρ κ c (γ.map (permC π).continuous) : A) = ρ π⁻¹ * transp ρ κ c γ * ρ π ∧
      (κ = 0 → (transp ρ κ c γ : A) = 1) := by
  let l : ℝ → Fin 3 → ℂ := fun t => (1 - t) • x.1 + t • y.1
  let l' : ℝ → Fin 3 → ℂ := fun _ => y.1 - x.1
  have hd : ∀ t, HasDerivAt l (l' t) t := fun t => by
    have h1 := ((hasDerivAt_id t).const_sub 1).smul_const x.1
    have h2 := (hasDerivAt_id t).smul_const y.1
    refine (h1.add h2).congr_deriv ?_
    rw [neg_one_smul, one_smul, neg_add_eq_sub]
  have hdc : Continuous l' := continuous_const
  have hfl := kzForm_isFlatOn (n := 3) ρ κ c
  have hmem : ∀ t ∈ Icc (0 : ℝ) 1, l t ∈ confSet 3 := fun t ht => by
    have := (γ ⟨t, ht⟩).2
    rwa [h ⟨t, ht⟩] at this
  obtain ⟨U, hU⟩ := exists_isFundSol (continuousOn_transportCoeff
    (fun t ht => (hfl.hasFDerivAt _ (hmem t ht)).continuousAt)
    (fun t _ => (hd t).continuousAt.continuousWithinAt) hdc.continuousOn)
  have hU' : IsTransport (kzForm ρ κ c) l l' U := hU
  have e1 := transport_flatCocycle_eq (isOpen_confSet 3) hfl
    (fun t _ => (hd t).hasDerivWithinAt) hdc.continuousOn hU' γ h
  have hs : ∀ t, HasDerivAt (fun t => l t ∘ π) (l' t ∘ π) t := fun t =>
    hasDerivAt_pi.mpr fun i => hasDerivAt_pi.mp (hd t) _
  have e2 := transport_flatCocycle_eq (isOpen_confSet 3) hfl
    (fun t _ => (hs t).hasDerivWithinAt)
    (continuous_pi fun i => (continuous_apply _).comp hdc).continuousOn
    (hU'.comp_perm π) (γ.map (permC π).continuous) fun t => congrArg (· ∘ π) (h t)
  refine ⟨by unfold transp; rw [e1, e2], fun h0 => ?_⟩
  have h1 : IsTransport (kzForm ρ κ c) l l' fun _ => 1 := by
    refine ⟨rfl, fun t _ => ?_⟩
    have : kzForm ρ κ c (l t) (l' t) = 0 := by rw [kzForm_apply, h0, zero_smul]
    refine (hasDerivWithinAt_const t _ (1 : A)).congr_deriv ?_
    change 0 = kzForm ρ κ c (l t) (l' t) * 1
    rw [this, zero_mul]
  exact transport_flatCocycle_eq (isOpen_confSet 3) hfl
    (fun t _ => (hd t).hasDerivWithinAt) hdc.continuousOn h1 γ h

/-- The image of a permutation as a unit. -/
def permU (π : Equiv.Perm (Fin 3)) : Aˣ := ρ.toHomUnits π

omit [NormedAlgebra ℂ A] [CompleteSpace A] in
@[simp] lemma permU_val (π : Equiv.Perm (Fin 3)) : (permU ρ π : A) = ρ π := rfl

omit [NormedAlgebra ℂ A] [CompleteSpace A] in
lemma permU_mul (π τ : Equiv.Perm (Fin 3)) : permU ρ (π * τ) = permU ρ π * permU ρ τ :=
  map_mul _ _ _

omit [NormedAlgebra ℂ A] [CompleteSpace A] in
lemma permU_inv (π : Equiv.Perm (Fin 3)) : permU ρ π⁻¹ = (permU ρ π)⁻¹ := map_inv _ _

/-- The arrows on which the transport is equivariant, and equal to `1` at `κ = 0`. -/
def goodArrows (π : Equiv.Perm (Fin 3)) : Subgroupoid (FundamentalGroupoid (confSet 3)) where
  arrows x y := {p | transpQ ρ κ c ((FundamentalGroupoid.map (permC π)).map p) =
    (permU ρ π)⁻¹ * transpQ ρ κ c p * permU ρ π ∧ (κ = 0 → transpQ ρ κ c p = 1)}
  inv := by
    rintro x y p ⟨h1, h2⟩
    refine ⟨?_, fun h0 => by rw [transpQ_inv, h2 h0, inv_one]⟩
    rw [Groupoid.inv_eq_inv, Functor.map_inv, ← Groupoid.inv_eq_inv, ← Groupoid.inv_eq_inv,
      transpQ_inv, transpQ_inv, h1]
    group
  mul := by
    rintro x y z p ⟨h1, h2⟩ q ⟨h3, h4⟩
    refine ⟨?_, fun h0 => by rw [transpQ_comp, h2 h0, h4 h0, one_mul]⟩
    rw [Functor.map_comp, transpQ_comp, transpQ_comp, h1, h3]
    group

lemma mem_goodArrows (π : Equiv.Perm (Fin 3)) {x y : confSet 3} (γ : Path x y) :
    (⟦γ⟧ : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) ∈
      (goodArrows ρ κ c π).arrows _ _ := by
  refine mem_of_segments _ (fun {x y} γ h => ?_) γ
  obtain ⟨h1, h2⟩ := transp_segment ρ κ c π γ h
  refine ⟨Units.ext ?_, fun h0 => Units.ext (h2 h0)⟩
  rw [← permU_inv]
  exact h1

/-- **Equivariance of the transport.** -/
lemma transp_perm (π : Equiv.Perm (Fin 3)) {x y : confSet 3} (γ : Path x y) :
    transp ρ κ c (γ.map (permC π).continuous) =
      (permU ρ π)⁻¹ * transp ρ κ c γ * permU ρ π := (mem_goodArrows ρ κ c π γ).1

/-- **No transport at `κ = 0`.** -/
lemma transp_zero {x y : confSet 3} (γ : Path x y) : transp ρ 0 c γ = 1 :=
  (mem_goodArrows ρ 0 c 1 γ).2 rfl

end QOU.Mass.RootHalfTurn
