import QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration.ArtinGeneration
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions
import QOU.Transcendental.MassTheory.KZHolonomy.ConfRegions.LexSortedOfMemRegion
import QOU.Transcendental.MassTheory.KZHolonomy.ConfGeneric
import QOU.Core.KZConfRegionsOrder

/-!
# `ArtinGeneration`, step 21 of 21: `kz_gauge_of_braid_conj'`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.ArtinGeneration` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_gauge_of_braid_conj'
-/

set_option autoImplicit false

namespace KZHolonomy

open Set CategoryTheory QOU.MathlibExt _root_.MathlibExt QOU.MathlibExt.Braid Metric
variable {m : ℕ}

/-- **Smooth gauge to KZ from conjugacy of the braid generators**, with Artin's generation
proved (`m ≥ 1`). -/
theorem kz_gauge_of_braid_conj' {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
    (hm : 0 < m) (ρ : Equiv.Perm (Fin (m + 1)) →* A) (κ c : ℂ)
    (ρ₂ : Equiv.Perm (Fin (m + 1)) →* A)
    {ω₂ : (Fin (m + 1) → ℂ) → (Fin (m + 1) → ℂ) →L[ℝ] A}
    {ω₂' : (Fin (m + 1) → ℂ) → (Fin (m + 1) → ℂ) →L[ℝ] (Fin (m + 1) → ℂ) →L[ℝ] A}
    (h₂ : IsFlatOn ω₂ ω₂' (confSet (m + 1)))
    (hω₂ : ∀ (π : Equiv.Perm (Fin (m + 1))) (z u : Fin (m + 1) → ℂ),
      ω₂ (z ∘ π) (u ∘ π) = ρ₂ π⁻¹ * ω₂ z u * ρ₂ π)
    (U₂ : Fin m → ℝ → A) (hU₂ : ∀ j, IsTransport ω₂ (genPath j) (genPath' j) (U₂ j))
    (c₀ : Aˣ) (hc : ∀ j, (c₀ : A) * (kzBraidRep ρ κ c (σ j) : A) = ρ₂ (adjSwap j) * U₂ j 1 * c₀) :
    ∃ g : (Fin (m + 1) → ℂ) → A, g (basePt 1) = c₀ ∧
      (∀ z ∈ confSet (m + 1), IsUnit (g z)) ∧ ∀ y ∈ confSet (m + 1),
        HasFDerivAt g ((ContinuousLinearMap.mul ℝ A).flip (g y) ∘L ω₂ y -
          (ContinuousLinearMap.mul ℝ A (g y)) ∘L kzForm ρ κ c y) y :=
  kz_gauge_of_braid_conj ρ κ c ρ₂ h₂ hω₂ U₂ hU₂ (artin_generation hm) c₀ hc


end KZHolonomy
