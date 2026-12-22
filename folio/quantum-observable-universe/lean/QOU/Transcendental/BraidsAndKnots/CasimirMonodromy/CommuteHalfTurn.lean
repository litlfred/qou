import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HalfTurnEq

/-!
# What commutes with the residues commutes with the transport

Archimedean step: T3 `BraidedResidues.commute_halfTurn` (uniqueness for the transport equation).
-/

set_option autoImplicit false

open Set

namespace KZHolonomy.BraidedResidues

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
  (D : BraidedResidues m A) (κ : ℂ)

theorem commute_halfTurn {c : A} (hc : ∀ a b, Commute c (D.Ω a b)) (j : Fin m) :
    Commute c ((D.cocycle κ).halfTurn j : A) := by
  have hform : ∀ z u, Commute c (kzFormOf D.Ω κ z u) := fun z u => by
    rw [kzFormOf_apply]
    exact (Commute.sum_right _ _ _ fun a _ => Commute.sum_right _ _ _ fun b _ =>
      (hc a b).smul_right _).smul_right _
  have hX := continuousOn_coeffOf κ D.fourT j
  obtain ⟨U, hU⟩ := exists_isFundSol hX
  -- `c U` and `U c` solve the same linear equation with the same initial value
  have h := linear_eqOn_of_hasDerivWithinAt hX
    (W := fun t => c * U t) (W' := fun t => U t * c)
    (fun t ht => ((hU.2 t ht).const_mul c).congr_deriv (by
      rw [← mul_assoc, (hform _ _).eq, mul_assoc]))
    (fun t ht => ((hU.2 t ht).mul_const c).congr_deriv (mul_assoc _ _ _))
    (by simp [hU.1])
  rw [D.halfTurn_eq κ j hU]
  exact h ⟨zero_le_one, le_rfl⟩

end KZHolonomy.BraidedResidues
