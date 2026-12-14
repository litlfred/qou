import QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.RingTheory.AlgebraicIndependent.TranscendenceBasis
import QOU.Core.GrothendieckPeriodConjecture
import QOU.Core.GrothendieckPeriodDischargeAlgebra

/-!
# `GrothendieckPeriodDischarge`, step 2 of 4: `fourOne_torsion_log_nonzero_and_prime_triple_independent`

Split from `QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fourOne_torsion_log_nonzero_and_prime_triple_independent
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge

open Polynomial QOU.Core.GrothendieckPeriod

/-- **`(SC2d)` Unconditional Irrationality / Non-Vanishing of $4_1$ 1-Loop Torsion Log (`0 sorry`):**
`ln|τ_DG(4₁)| = (1/2) ln 3 - ln 2 ≠ 0` and `(ln 2, ln 3, ln 5)` is `ℚ`-linearly independent. -/
theorem fourOne_torsion_log_nonzero_and_prime_triple_independent :
    LinearIndependent ℚ ![Real.log 2, Real.log 3, Real.log 5] ∧
    (1 / 2 : ℝ) * Real.log 3 - Real.log 2 ≠ 0 := by
  have hind : LinearIndependent ℚ ![Real.log 2, Real.log 3, Real.log 5] := by
    have hp : ∀ i : Fin 3, Nat.Prime (![2, 3, 5] i) := by
      intro i; fin_cases i <;> decide
    have hinj : Function.Injective (![2, 3, 5] : Fin 3 → ℕ) := by
      intro i j hij; fin_cases i <;> fin_cases j <;> simp at hij ⊢
    have hraw := baker_prime_logs_linearIndependent hp hinj
    have hvec : (fun i : Fin 3 => Real.log ((![2, 3, 5] i : ℕ) : ℝ)) =
        ![Real.log 2, Real.log 3, Real.log 5] := by
      ext i
      fin_cases i <;> norm_num
    rwa [hvec] at hraw
  refine ⟨hind, ?_⟩
  intro h0
  rw [linearIndependent_iff'] at hind
  let c : Fin 3 → ℚ := ![-1, 1 / 2, 0]
  have hsum : ∑ i : Fin 3, c i • (![Real.log 2, Real.log 3, Real.log 5] i) = 0 := by
    simp [Fin.sum_univ_three, c, Rat.smul_def]
    linarith
  have hc0 := hind Finset.univ c hsum 0 (Finset.mem_univ 0)
  simp [c] at hc0


end QOU.Transcendental.MassTheory.GrothendieckPeriodDischarge
