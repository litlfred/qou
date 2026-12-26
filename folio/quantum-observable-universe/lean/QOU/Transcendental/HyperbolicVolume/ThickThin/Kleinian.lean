import QOU.Transcendental.HyperbolicVolume.ThickThin.Dev
import QOU.Transcendental.HyperbolicVolume.Cusped.Covolume
import QOU.Transcendental.HyperbolicVolume.Generators

/-!
# Discrete groups that act freely on hyperbolic 3-space

Archimedean step: T3 Kleinian.finite_dist_le
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- A discrete group of isometries of `H³`, given by a homomorphism to `SL₂(ℂ)`, that acts freely. -/
structure Kleinian {Γ : Type*} [Group Γ] (φ : Γ →* SL2) : Prop where
  free : ∀ γ y, smulH (φ γ) y = y → γ = 1
  fin : ∀ r : ℝ, {γ : Γ | dist basePt (smulH (φ γ) basePt) ≤ r}.Finite

/-- **Finitely many elements move a compact set by a bounded distance.** -/
theorem Kleinian.finite_dist_le {Γ : Type*} [Group Γ] {φ : Γ →* SL2} (h : Kleinian φ) {A : Set H3}
    (hA : Bornology.IsBounded A) (r : ℝ) : {γ : Γ | ∃ y ∈ A, dist y (smulH (φ γ) y) ≤ r}.Finite := by
  obtain ⟨C, hC⟩ := hA.subset_closedBall basePt
  refine (h.fin (2 * C + r)).subset ?_
  rintro γ ⟨y, hy, hr⟩
  have h1 : dist y basePt ≤ C := hC hy
  have h2 := dist_triangle4 basePt y (smulH (φ γ) y) (smulH (φ γ) basePt)
  rw [dist_smulH, dist_comm basePt y] at h2
  show dist _ _ ≤ _
  linarith

end QOU.HyperbolicVolume
