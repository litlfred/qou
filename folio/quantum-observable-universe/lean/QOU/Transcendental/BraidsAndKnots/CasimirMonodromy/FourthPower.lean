import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.TitsFour
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirCoeffZero
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirCoeffSq
import QOU.BraidsAndKnots.BraidedResiduesCommute
import MathlibExt.PowerSeriesOperators

/-!
# The fourth power of the formal monodromy

`fourth_power`: the formal monodromy of `σ_j⁴` is `1 + 8πi Ω_j h + …`, with `Ω_j` the residue for the points `j`, `j+1`.

*Proof.* The constant term is the fourth power of the Tits lift, which is `1` (`titsEnd_four`). The coefficient of `h` in the square is `4πi Ω_j S_j²`, and `S_j` commutes with
`Ω_j`. ∎

Archimedean step: T3 `fourth_power`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl.MatrixFock QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness
open GenericSolution PowerSeries QOU.Mass.QuantumSl2
open QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {ι : Type} [Fintype ι] [DecidableEq ι] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ (ι → ℂ)}

/-- The coefficient of `h` in the monodromy of `σ_j⁴`, and its constant term. -/
theorem fourth_power (hx : GLRelations x)
    (ρ : QWt (1 : ℂˣ) (cartanA m) (fun _ => 1) (Module.End ℂ (ι → ℂ))) (hE : ∀ j, ρ.E j = x j.castSucc j.succ) (hF : ∀ j, ρ.F j = x j.succ j.castSucc) (j : Fin m) :
    let A := expand (casimirCoeff hx j)
    cf 0 ((A * A) * (A * A)) = 1 ∧ cf 1 ((A * A) * (A * A)) = (8 * (Real.pi * Complex.I)) • casimirK x j.castSucc j.succ := by
  intro A
  have h4 : titsEnd x j * titsEnd x j * (titsEnd x j * titsEnd x j) = 1 := LinearMap.ext fun v => titsEnd_four ρ hE hF j v
  have hc : Commute (titsEnd x j) (casimirK x j.castSucc j.succ) := (casimirBraided hx).commute_S j
  have a0 : cf 0 (A * A) = titsEnd x j * titsEnd x j := by rw [cf_zero, map_mul, ← cf_zero, cf_expand, casimirCoeff_zero]
  have a1 : cf 1 (A * A) = (4 * (Real.pi * Complex.I)) • (casimirK x j.castSucc j.succ * (titsEnd x j * titsEnd x j)) := by
    rw [cf_one_mul, cf_expand, cf_expand, casimirCoeff_sq]
  refine ⟨by rw [cf_zero, map_mul, ← cf_zero, a0, h4], ?_⟩
  rw [cf_one_mul, a0, a1, mul_smul_comm, smul_mul_assoc, ← smul_add]
  have h5 : titsEnd x j * titsEnd x j * (casimirK x j.castSucc j.succ * (titsEnd x j * titsEnd x j)) = casimirK x j.castSucc j.succ := by
    rw [← mul_assoc, (hc.mul_left hc).eq, mul_assoc, h4, mul_one]
  rw [h5, mul_assoc, h4, mul_one, ← two_smul ℂ, smul_smul]
  congr 1; ring

end KZHolonomy
