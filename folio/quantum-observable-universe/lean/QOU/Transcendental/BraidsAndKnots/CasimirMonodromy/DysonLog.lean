import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HasSumRep
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.LogDiffDeriv

/-!
# The first iterated integral along a half-turn

`dyson_one`: the integral of `Σ_{a,b} Ω_ab d log(z_a − z_b)` along the half-turn is the difference of the logarithms at its ends.

Archimedean step: T3 `BraidedResidues.dyson_one` (the fundamental theorem of calculus)
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

/-- `Σ_{a,b} log(z_a − z_b) Ω_ab`. -/
noncomputable def logForm (Ω : Fin (m + 1) → Fin (m + 1) → A) (z : Fin (m + 1) → ℂ) : A :=
  ∑ p : Fin (m + 1) × Fin (m + 1), logDiff z p.1 p.2 • Ω p.1 p.2

theorem BraidedResidues.dyson_one (D : BraidedResidues m A) (j : Fin m) : dyson (fun t => kzFormOf D.Ω 1 (genPath j t) (genPath' j t)) 1 1 =
    logForm D.Ω (basePt (adjSwap j)) - logForm D.Ω (basePt 1) := by
  set Y := fun t => kzFormOf D.Ω 1 (genPath j t) (genPath' j t) with hY
  have h1 : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivWithinAt (fun t => dyson Y 1 t - logForm D.Ω (genPath j t)) 0 (Icc 0 1) t := fun t ht => by
    have a1 := hasDerivWithinAt_dyson (continuousOn_coeffOf 1 D.fourT j) 0 t ht
    have a2 : HasDerivWithinAt (fun t => logForm D.Ω (genPath j t))
        (∑ p : Fin (m + 1) × Fin (m + 1), dlogPair (genPath j t) (genPath' j t) p.1 p.2 • D.Ω p.1 p.2) (Icc 0 1) t :=
      HasDerivWithinAt.fun_sum fun p _ => (hasDerivWithinAt_logDiff (hasDerivAt_genPath j t).hasDerivWithinAt (genPath_mem j ht) p.1 p.2).smul_const _
    refine (a1.sub a2).congr_deriv ?_
    rw [Fintype.sum_prod_type]
    change kzFormOf D.Ω 1 (genPath j t) (genPath' j t) * 1 - _ = 0
    rw [mul_one, kzFormOf_apply, one_smul]
    exact sub_self _
  have h2 := constant_of_has_deriv_right_zero (fun t ht => (h1 t ht).continuousWithinAt) (fun t ht =>
    (h1 t ⟨ht.1, ht.2.le⟩).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht)) 1 ⟨zero_le_one, le_rfl⟩
  have h3 : dyson Y 1 0 = 0 := intervalIntegral.integral_same
  beta_reduce at h2
  rw [h3, genPath_one, genPath_zero, zero_sub, sub_eq_iff_eq_add] at h2
  rw [h2]; abel

end KZHolonomy
