import QOU.Transcendental.MassTheory.RootHalfTurn.TranspQInv

/-!
# `transp_segment`

A step towards `QOU.Transcendental.MassTheory.RootHalfTurn.Equivariance`,
where the overview is.

Archimedean step: T1 transp_segment
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set CategoryTheory _root_.KZHolonomy _root_.MathlibExt

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable (ρ : Equiv.Perm (Fin 3) →* A) (κ c : ℂ)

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

end QOU.Mass.RootHalfTurn
