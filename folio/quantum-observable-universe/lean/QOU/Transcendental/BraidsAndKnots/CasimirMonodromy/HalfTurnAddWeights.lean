import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HalfTurnEq
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ExpSum
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.LogDiffDeriv

/-!
# Shifting the residues by weights multiplies the transport by an exponential

The added form `κ Σ_{a,b} (w_a + w_b) d log(z_a − z_b)` has commuting coefficients, so its
transport is the exponential of its integral, a difference of logarithms (`logSum`).

Archimedean step: T3 `BraidedResidues.halfTurn_addWeights` (the product solves the equation).
-/

set_option autoImplicit false

open Set Complex

namespace KZHolonomy

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- `κ Σ_{a,b} log(z_a − z_b) (w_a + w_b)`. -/
noncomputable def logSum (κ : ℂ) (w : Fin (m + 1) → A) (z : Fin (m + 1) → ℂ) : A :=
  ∑ p : Fin (m + 1) × Fin (m + 1), (κ * logDiff z p.1 p.2) • (w p.1 + w p.2)

namespace BraidedResidues

variable (D : BraidedResidues m A) (κ : ℂ) {w : Fin (m + 1) → A}

/-- The transport of the shifted connection is the transport of the original one times the
exponential of the logarithms. -/
theorem halfTurn_addWeights (h : D.Weights w) (j : Fin m) :
    (((D.addWeights h).cocycle κ).halfTurn j : A) = NormedSpace.exp ℂ
      (logSum κ w (basePt (adjSwap j)) - logSum κ w (basePt 1)) * (D.cocycle κ).halfTurn j := by
  obtain ⟨U, hU⟩ := exists_isFundSol (continuousOn_coeffOf κ D.fourT j)
  set v : Fin (m + 1) × Fin (m + 1) → A := fun p => w p.1 + w p.2 with hv
  set c : Fin (m + 1) × Fin (m + 1) → ℝ → ℂ := fun p t =>
    κ * logDiff (genPath j t) p.1 p.2 - κ * logDiff (genPath j 0) p.1 p.2 with hc
  have hvv : ∀ p q, Commute (v p) (v q) := fun p q =>
    ((h.comm _ _).add_right (h.comm _ _)).add_left ((h.comm _ _).add_right (h.comm _ _))
  have hsum : ∀ t, ∑ p, c p t • v p =
      logSum κ w (genPath j t) - logSum κ w (genPath j 0) := fun t => by
    simp only [logSum, ← Finset.sum_sub_distrib, hc, hv, sub_smul]
  have hT : IsTransport (kzFormOf (D.addWeights h).Ω κ) (genPath j) (genPath' j)
      (fun t => NormedSpace.exp ℂ (∑ p, c p t • v p) * U t) := by
    refine ⟨by simp [hc, hU.1], fun t ht => ?_⟩
    have hd := hasDerivWithinAt_exp_sum Finset.univ v hvv (c := c) (I := Icc 0 1) (t := t)
      (c' := fun p => κ * dlogPair (genPath j t) (genPath' j t) p.1 p.2) fun p =>
        ((hasDerivWithinAt_logDiff (hasDerivAt_genPath j t).hasDerivWithinAt
          (genPath_mem j ht) p.1 p.2).const_mul κ).sub_const _
    refine (hd.mul (hU.2 t ht)).congr_deriv ?_
    have hform : kzFormOf (D.addWeights h).Ω κ (genPath j t) (genPath' j t) =
        ∑ p, (κ * dlogPair (genPath j t) (genPath' j t) p.1 p.2) • v p +
          kzFormOf D.Ω κ (genPath j t) (genPath' j t) := by
      rw [kzFormOf_apply, kzFormOf_apply, Fintype.sum_prod_type]
      simp only [General.kzOpOf, addWeights, smul_add, Finset.sum_add_distrib, Finset.smul_sum,
        smul_smul, hv]
      abel
    have hcomm : Commute (NormedSpace.exp ℂ (∑ p, c p t • v p))
        (kzFormOf D.Ω κ (genPath j t) (genPath' j t)) := by
      refine Commute.exp_left ℂ (Commute.sum_left _ _ _ fun p _ => Commute.smul_left ?_ _)
      rw [kzFormOf_apply]
      exact (Commute.sum_right _ _ _ fun a _ => Commute.sum_right _ _ _ fun b _ =>
        ((h.res p.1 a b).add_left (h.res p.2 a b)).smul_right _).smul_right _
    beta_reduce
    rw [hform, add_mul, ← mul_assoc, hcomm.eq, ← mul_assoc, ← mul_assoc, ← add_mul]
  rw [(D.addWeights h).halfTurn_eq κ j hT, hsum, D.halfTurn_eq κ j hU, genPath_one, genPath_zero]
  rfl

end BraidedResidues

end KZHolonomy
