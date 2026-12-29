import QOU.Core.OpenProblemChecks
import QOU.Transcendental.Bridges.Liouville.DigitTowerValue
import Mathlib.NumberTheory.LSeries.RiemannZeta

/-!
# QOU.Transcendental.Bridges.Liouville.OpenProblemDichotomies — RH and P vs NP as numbers

Owner, 2026-12-04 (Carl): "some thing like if P=NP then some # is algebraic,
if != then transcendental"; card "Also do RH the same way" (20:47Z). Family
`Bridges/Liouville/`, its own sub-KG with no governing conjecture. The result
is cited from the speculative-open-problems paper, not the main book.

## Human-readable statements

* **RH number.** `rhNumber = Σ_{n : the DMR inequality holds for 1, …, n+1} 10^{-n!}`
  (the digit tower of `piOneDigit dmrCheck`; every digit is a finite rational
  computation).
  - Unconditionally: the DMR inequality holds for every `n ≥ 1` **iff**
    `rhNumber` is transcendental; if it fails somewhere, `rhNumber` is
    rational (`dmr_iff_transcendental`, `not_dmr_iff_isAlgebraic`).
  - Under the cited Davis–Matiyasevich–Robinson theorem (`DMRCriterion`,
    a named hypothesis, not an axiom): **RH iff `rhNumber` is transcendental**,
    and ¬RH iff `rhNumber` is rational (`rh_iff_transcendental`,
    `not_rh_iff_isAlgebraic`). Direction note: RH is Π₁, so RH lands on the
    *transcendental* side.
* **P vs NP number.** For a clocked Σ₂ form `F` of P = NP,
  `pnpNumber F = Σ_{n : the candidate machine changes at n} 10^{-n!}`.
  **P = NP iff `pnpNumber F` is algebraic (indeed rational); P ≠ NP iff it is a
  Liouville number, hence transcendental** (`pEqNP_iff_isAlgebraic`,
  `pNeNP_iff_transcendental`). P = NP is Σ₂, so it lands on the *algebraic* side.

The encoding moves the difficulty of each problem into the digits of a number;
it does not remove it. Deciding which side the number is on is exactly as hard
as the problem.

Archimedean step: T2 liouvilleStep (imported from `DigitTowerValue`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Liouville.OpenProblemDichotomies

open QOU.Core.DigitTower QOU.Core.OpenProblemChecks
open QOU.Transcendental.Bridges.Liouville.DigitTowerValue

/-! ## RH -/

/-- The RH number: the Π₁ digit tower of the DMR checks. -/
noncomputable def rhNumber : ℝ := liouvilleValue (piOneDigit dmrCheck)

/-- **Unconditional.** The DMR inequality holds for every `n ≥ 1` iff
`rhNumber` is transcendental. -/
theorem dmr_iff_transcendental :
    (∀ n, 1 ≤ n → DMRInequality n) ↔ Transcendental ℚ rhNumber := by
  rw [← forall_dmrCheck_iff]
  exact piOne_iff_transcendental dmrCheck

/-- **Unconditional.** The DMR inequality fails somewhere iff `rhNumber` is
algebraic, iff it is rational. -/
theorem not_dmr_iff_isAlgebraic :
    ¬ (∀ n, 1 ≤ n → DMRInequality n) ↔ IsAlgebraic ℚ rhNumber := by
  rw [dmr_iff_transcendental, Transcendental, not_not]

/-- **Davis–Matiyasevich–Robinson (1976), Theorem 2** (cited, not proved in
Mathlib): RH iff the DMR inequality holds for every `n ≥ 1`. A named
hypothesis, never an axiom. -/
def DMRCriterion : Prop := RiemannHypothesis ↔ ∀ n, 1 ≤ n → DMRInequality n

/-- **RH as a transcendence statement** (given the cited DMR criterion). -/
theorem rh_iff_transcendental (h : DMRCriterion) :
    RiemannHypothesis ↔ Transcendental ℚ rhNumber :=
  h.trans dmr_iff_transcendental

/-- **¬RH as an algebraicity statement** (given the cited DMR criterion):
¬RH iff `rhNumber` is algebraic, iff it is rational. -/
theorem not_rh_iff_isAlgebraic (h : DMRCriterion) :
    ¬ RiemannHypothesis ↔ IsAlgebraic ℚ rhNumber := by
  rw [rh_iff_transcendental h, Transcendental, not_not]

theorem rhNumber_isAlgebraic_iff_rational :
    IsAlgebraic ℚ rhNumber ↔ ∃ q : ℚ, rhNumber = q :=
  isAlgebraic_iff_exists_rat _

/-! ## P vs NP -/

variable {Γ : Type} [Fintype Γ] {e : Computability.Encoding CNF Γ}

/-- The P vs NP number of a clocked Σ₂ form. -/
noncomputable def pnpNumber (F : ClockedSATForm e) : ℝ := liouvilleValue (sigmaTwoDigit F.R)

/-- **P = NP as an algebraicity statement.** -/
theorem pEqNP_iff_isAlgebraic (F : ClockedSATForm e) :
    PEqNP e ↔ IsAlgebraic ℚ (pnpNumber F) :=
  F.iff.trans (sigmaTwo_iff_isAlgebraic F.R)

/-- **P ≠ NP as a transcendence statement.** -/
theorem pNeNP_iff_transcendental (F : ClockedSATForm e) :
    ¬ PEqNP e ↔ Transcendental ℚ (pnpNumber F) := by
  rw [pEqNP_iff_isAlgebraic F, Transcendental]

/-- P ≠ NP makes the number Liouville (irrationality exponent `∞`). -/
theorem liouville_of_pNeNP (F : ClockedSATForm e) (h : ¬ PEqNP e) :
    Liouville (pnpNumber F) := by
  apply liouville_of_not_eventuallyZero
  rwa [← sigmaTwo_iff_eventuallyZero, ← F.iff]

/-- RH makes the RH number Liouville (given the cited DMR criterion). -/
theorem liouville_of_rh (hc : DMRCriterion) (h : RiemannHypothesis) :
    Liouville rhNumber := by
  apply liouville_of_not_eventuallyZero
  rw [← piOne_iff_not_eventuallyZero, forall_dmrCheck_iff]
  exact hc.1 h

end QOU.Transcendental.Bridges.Liouville.OpenProblemDichotomies
