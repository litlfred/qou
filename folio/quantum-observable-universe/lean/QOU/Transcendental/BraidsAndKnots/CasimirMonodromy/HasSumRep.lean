import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.HasSumDyson
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.FormalHalfTurn
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.MonodromySigma

/-!
# The numerical monodromy is the sum of the formal one

`hasSum_formalRep`: for every number `κ` the monodromy of `σ_j` is `Σ_n κⁿ c_n`, where `Σ_n c_n hⁿ` is its formal monodromy.

Archimedean step: T3 `BraidedResidues.hasSum_formalRep`
-/

set_option autoImplicit false

open Set

namespace KZHolonomy.BraidedResidues

open QOU.MathlibExt.Braid PowerSeries

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

theorem coeff_formalRep (D : BraidedResidues m A) (j : Fin m) (n : ℕ) : coeff n (D.formalRep (σ j) : A⟦X⟧) =
    D.S j * dyson (fun t => kzFormOf D.Ω 1 (genPath j t) (genPath' j t)) n 1 := by
  rw [formalRep, Cocycle.rep_σ, formalHalfTurn_eq, Units.val_mul]
  change coeff n (C (D.S j : A) * dysonSeries _ 1) = _
  rw [coeff_C_mul, dysonSeries, coeff_mk]

theorem hasSum_formalRep (D : BraidedResidues m A) (κ : ℂ) (j : Fin m) :
    HasSum (fun n => κ ^ n • coeff n (D.formalRep (σ j) : A⟦X⟧)) (D.monodromyRep κ (σ j) : A) := by
  have hform : (fun t => kzFormOf D.Ω κ (genPath j t) (genPath' j t)) = fun t => κ • kzFormOf D.Ω 1 (genPath j t) (genPath' j t) :=
    funext fun t => by rw [kzFormOf_apply, kzFormOf_apply, one_smul]
  have h1 := genFundOf_spec D.fourT κ j
  change IsFundSol (fun t => kzFormOf D.Ω κ (genPath j t) (genPath' j t)) _ at h1
  rw [hform] at h1
  have h2 := (hasSum_dyson (continuousOn_coeffOf 1 D.fourT j) κ h1 ⟨zero_le_one, le_rfl⟩).mul_left (D.S j : A)
  rw [monodromyRep_σ]
  refine h2.congr_fun ?_
  intro n
  rw [coeff_formalRep, mul_smul_comm]

end KZHolonomy.BraidedResidues
