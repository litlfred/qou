import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TransportMulRadial
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ContinuousOnCoeff

/-!
# The cocycle of the connection, and its half-turns

`cocycle`: the transports `Φ(σ)` from the centre of the star-shaped region to the configurations
`p_σ` form a `Cocycle`. So `T_j = Φ(s_j) Φ(1)⁻¹` satisfies the braid relations after
multiplication by the lifts `S_j` (`Cocycle.rep`).

`halfTurn_eq`: `T_j` is the transport along the half-turn `γ_j` that exchanges the points at
positions `j` and `j + 1`.

Archimedean step: T3 `BraidedResidues.halfTurn_eq` (`T_j` is the end value of the solution).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy.BraidedResidues

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  (D : BraidedResidues m A) (κ : ℂ)

/-- The transports from the centre to the configurations `p_σ`. -/
noncomputable def cocycle : D.Cocycle :=
  have hu : ∀ σ : Equiv.Perm (Fin (m + 1)),
      IsUnit (radialTransport (kzFormOf D.Ω κ) (kzCenter (m + 1)) (basePt σ)) := fun σ =>
    isUnit_radialTransport (starConvex_kzRegion (m + 1))
      ((kzFormOf_isFlatOn D.fourT κ).mono (kzRegion_subset_injective _)) (basePt_mem σ)
  { Φ := fun σ => (hu σ).unit
    exchange := fun j S σ hS hσ => by
      obtain ⟨U, hU⟩ := exists_isFundSol (continuousOn_coeffOf κ D.fourT j)
      have h1 := transport_mul_radial κ D.fourT j (S := 1) (σ := 1) (Carries.one _) (by simp) hU
      have h2 := transport_mul_radial κ D.fourT j hS hσ hU
      simp only [Units.val_one, one_mul, mul_one] at h1
      refine Units.ext ?_
      simp only [Units.val_mul, IsUnit.unit_spec]
      rw [← h1, ← h2]
      exact congrArg (· * _) (Units.mul_inv_cancel_right (U 1) (hu 1).unit) }

theorem halfTurn_eq (j : Fin m) {U : ℝ → A}
    (hU : IsTransport (kzFormOf D.Ω κ) (genPath j) (genPath' j) U) :
    ((D.cocycle κ).halfTurn j : A) = U 1 := by
  have h1 := transport_mul_radial κ D.fourT j (S := 1) (σ := 1) (Carries.one _) (by simp) hU
  simp only [Units.val_one, one_mul, mul_one] at h1
  rw [Cocycle.halfTurn, Units.val_mul, Units.mul_inv_eq_iff_eq_mul]
  exact h1.symm

end KZHolonomy.BraidedResidues
