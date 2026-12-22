import QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge
import QOU.Transcendental.MassTheory.KZHolonomy.SmoothGauge
import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MassTheory.KZHolonomy.ConfConnected
import QOU.Transcendental.MathlibExt.LocalCocycleGenerated

/-!
# `BraidGauge`, step 2 of 2: `kz_gauge_of_braid_conj`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.BraidGauge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_gauge_of_braid_conj
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false


namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid
variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]


/-- **Smooth gauge to KZ from conjugacy of the braid generators.** -/
theorem kz_gauge_of_braid_conj (ρ : Equiv.Perm (Fin (m + 1)) →* A) (κ c : ℂ)
    (ρ₂ : Equiv.Perm (Fin (m + 1)) →* A)
    {ω₂ : (Fin (m + 1) → ℂ) → (Fin (m + 1) → ℂ) →L[ℝ] A}
    {ω₂' : (Fin (m + 1) → ℂ) → (Fin (m + 1) → ℂ) →L[ℝ] (Fin (m + 1) → ℂ) →L[ℝ] A}
    (h₂ : IsFlatOn ω₂ ω₂' (confSet (m + 1)))
    (hω₂ : ∀ (π : Equiv.Perm (Fin (m + 1))) (z u : Fin (m + 1) → ℂ),
      ω₂ (z ∘ π) (u ∘ π) = ρ₂ π⁻¹ * ω₂ z u * ρ₂ π)
    (U₂ : Fin m → ℝ → A) (hU₂ : ∀ j, IsTransport ω₂ (genPath j) (genPath' j) (U₂ j))
    (hgen : ∀ q : FundamentalGroupoid.mk (basePt₁ m) ⟶ FundamentalGroupoid.mk (basePt₁ m),
      q ∈ (Subgroupoid.generated (halfTurnArrows m)).arrows _ _)
    (c₀ : Aˣ) (hc : ∀ j, (c₀ : A) * (kzBraidRep ρ κ c (σ j) : A) = ρ₂ (adjSwap j) * U₂ j 1 * c₀) :
    ∃ g : (Fin (m + 1) → ℂ) → A, g (basePt 1) = c₀ ∧
      (∀ z ∈ confSet (m + 1), IsUnit (g z)) ∧ ∀ y ∈ confSet (m + 1),
        HasFDerivAt g ((ContinuousLinearMap.mul ℝ A).flip (g y) ∘L ω₂ y -
          (ContinuousLinearMap.mul ℝ A (g y)) ∘L kzForm ρ κ c y) y := by
  have hD := isOpen_confSet (m + 1)
  have h₁ := kzForm_isFlatOn ρ κ c (n := m + 1)
  set G := baseGauge ρ ρ₂ c₀
  have hconj : LocalCocycle.ConjMonodromy (flatCocycle hD h₁) (flatCocycle hD h₂) (basePt₁ m)
      (G (basePt₁ m)) := by
    refine LocalCocycle.conjMonodromy_of_generated (basePt₁ m) (halfTurnArrows m) ?_ hgen
    rintro x y _ ⟨j, π, γ, hγ, rfl⟩
    rw [LocalCocycle.transportQ_mk, LocalCocycle.transportQ_mk]
    have hd : ∀ t ∈ Icc (0:ℝ) 1, HasDerivWithinAt (fun s => genPath j s ∘ π)
        (genPath' j t ∘ π) (Icc 0 1) t := fun t _ =>
      (hasDerivAt_genPath_comp j π t).hasDerivWithinAt
    have hdc := (continuous_genPath'_comp j π).continuousOn (s := Icc (0:ℝ) 1)
    have e₁ := transport_flatCocycle_eq hD h₁ hd hdc ((genFund_spec ρ κ c j).comp_perm π) γ hγ
    have e₂ := transport_flatCocycle_eq hD h₂ hd hdc ((hU₂ j).comp_perm_of hω₂ π) γ hγ
    have hx : (x.as : Fin (m + 1) → ℂ) = basePt π := by
      rw [← γ.source, hγ 0]
      simp [genPath_zero, basePt_comp]
    have hy : (y.as : Fin (m + 1) → ℂ) = basePt (adjSwap j * π) := by
      rw [← γ.target, hγ 1]
      simp [genPath_one, basePt_comp, adjSwap]
    apply op_conj_of
    rw [e₁, e₂, baseGauge_val ρ ρ₂ c₀ hx, baseGauge_val ρ ρ₂ c₀ hy]
    have hcj := hc j
    rw [kzBraidRep_σ] at hcj
    have h1 : ∀ x : A, ρ π * (ρ π⁻¹ * x) = x := fun x => by
      rw [← mul_assoc, ← map_mul, mul_inv_cancel, map_one, one_mul]
    have h2 : ∀ x : A, ρ₂ π * (ρ₂ π⁻¹ * x) = x := fun x => by
      rw [← mul_assoc, ← map_mul, mul_inv_cancel, map_one, one_mul]
    have h3 : ∀ x : A, ρ₂ (adjSwap j)⁻¹ * (ρ₂ (adjSwap j) * x) = x := fun x => by
      rw [← mul_assoc, ← map_mul, inv_mul_cancel, map_one, one_mul]
    have hc' : ∀ x : A, (c₀ : A) * (ρ (adjSwap j) * (genFund ρ κ c j 1 * x)) =
        ρ₂ (adjSwap j) * (U₂ j 1 * (c₀ * x)) := fun x => by
      have := congrArg (· * x) hcj
      simpa only [mul_assoc] using this
    simp only [mul_inv_rev, map_mul, mul_assoc, h1, h2, h3, hc']
  refine ⟨flatGauge hD h₁ h₂ (basePt₁ m) (G (basePt₁ m)), ?_, fun z hz => isUnit_flatGauge hz,
    fun y hy => hasFDerivAt_flatGauge hconj ⟨y, hy⟩⟩
  change flatGauge hD h₁ h₂ (basePt₁ m) (G (basePt₁ m)) (basePt₁ m : Fin (m + 1) → ℂ) = _
  rw [flatGauge_of_mem (basePt₁ m).2, LocalCocycle.gauge_eq_along hconj (Path.refl _)]
  simp only [LocalCocycle.gaugeAlong, LocalCocycle.transport_refl, inv_one, one_mul, mul_one]
  rw [baseGauge_val ρ ρ₂ c₀ (π := 1) rfl]
  simp


end KZHolonomy
