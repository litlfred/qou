import QOU.Transcendental.Nuclear.C1ConnectionPoles.ArgumentPrincipleAnnulusSingle
import QOU.Transcendental.Nuclear.C1ConnectionPoles
import Mathlib.Tactic
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.MeasureTheory.Integral.CircleIntegral
import QOU.Transcendental.MathlibExt.CircleIntegralFinsetSum.AnalyticOrderAtEqOfFinsetFactorisation
import QOU.Core.ZPowAnnulusMajorant
import QOU.Core.QThetaPairing

/-!
# `C1ConnectionPoles`, step 8 of 11: `multiplicity_eq_one_of_winding_step`

Split from `QOU.Transcendental.Nuclear.C1ConnectionPoles` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 multiplicity_eq_one_of_winding_step
-/

namespace QOU.QBeta.C1Poles
section ArgumentPrinciple
open Metric

/-- **The C1 payoff: any factorised zero in a fundamental annulus is SIMPLE.**

Compose `qTheta_winding_step` (winding difference `= 2πi`) with
`argumentPrinciple_annulus_single` (winding difference `= m·2πi`): the
multiplicity is forced to `1`.

So *conditional only on `θ_P` admitting a factorisation `(·−a)^m·u` on the
annulus with `u` analytic and non-vanishing* — the classical finiteness fact,
not an extra assumption about `θ_P` — the zero in each fundamental annulus is
simple. Together with `qTheta_neg_zpow_eq_zero`, which puts a zero at `−p^k`,
that zero **is** `−p^k` and there is no other: the converse zero locus.

The remaining gap is therefore exactly the existence of the factorisation, and
nothing else. -/
theorem multiplicity_eq_one_of_winding_step (u : ℂ → ℂ) (a : ℂ) (m : ℕ) {A : Set ℂ}
    (r R : ℝ) (hr : 0 < r) (hrR : r < R)
    (hAopen : IsOpen A) (hAsub : Metric.closedBall (0:ℂ) R \ Metric.ball (0:ℂ) r ⊆ A)
    (hu : AnalyticOnNhd ℂ u A) (hune : ∀ z ∈ A, u z ≠ 0)
    (har : r < ‖a‖) (haR : ‖a‖ < R)
    (hwind : (∮ z in C((0:ℂ), R), deriv (fun w => (w - a) ^ m * u w) z
                / ((fun w => (w - a) ^ m * u w) z))
              - (∮ z in C((0:ℂ), r), deriv (fun w => (w - a) ^ m * u w) z
                / ((fun w => (w - a) ^ m * u w) z))
            = 2 * Real.pi * Complex.I) :
    m = 1 := by
  have hap := argumentPrinciple_annulus_single u a m r R hr hrR hAopen hAsub hu hune har haR
  rw [hwind] at hap
  have hne : (2 * (Real.pi : ℂ) * Complex.I) ≠ 0 := by
    have : (Real.pi : ℂ) ≠ 0 := by
      exact_mod_cast Real.pi_ne_zero
    simp [this, Complex.I_ne_zero]
  have : ((m : ℂ) - 1) * (2 * Real.pi * Complex.I) = 0 := by
    rw [sub_mul, one_mul, ← hap]; ring
  have hm : (m : ℂ) = 1 := by
    rcases mul_eq_zero.mp this with h | h
    · exact sub_eq_zero.mp h
    · exact absurd h hne
  exact_mod_cast hm

end ArgumentPrinciple
end QOU.QBeta.C1Poles
