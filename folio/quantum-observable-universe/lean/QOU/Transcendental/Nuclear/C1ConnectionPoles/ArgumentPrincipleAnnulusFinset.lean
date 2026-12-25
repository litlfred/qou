import QOU.Transcendental.Nuclear.C1ConnectionPoles.ArgumentPrincipleAnnulusFilter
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
# `C1ConnectionPoles`, step 11 of 11: `argumentPrinciple_annulus_finset`

Split from `QOU.Transcendental.Nuclear.C1ConnectionPoles` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 argumentPrinciple_annulus_finset
-/

namespace QOU.QBeta.C1Poles
section ArgumentPrinciple
open Metric

/-- **The argument principle on an annulus, `Finset`-indexed** — the special case
of `argumentPrinciple_annulus_filter` where every factor already lies strictly
between the two contours, so the filter is the whole index set. -/
theorem argumentPrinciple_annulus_finset (u : ℂ → ℂ) (S : Finset ℂ) (m : ℂ → ℕ)
    {A : Set ℂ} (r R : ℝ) (hr : 0 < r) (hrR : r < R)
    (hAopen : IsOpen A) (hAsub : Metric.closedBall (0:ℂ) R \ Metric.ball (0:ℂ) r ⊆ A)
    (hu : AnalyticOnNhd ℂ u A) (hune : ∀ z ∈ A, u z ≠ 0)
    (hS : ∀ a ∈ S, r < ‖a‖ ∧ ‖a‖ < R) :
    (∮ z in C((0:ℂ), R), deriv (fun w => (∏ a ∈ S, (w - a) ^ (m a)) * u w) z
        / ((∏ a ∈ S, (z - a) ^ (m a)) * u z))
      - (∮ z in C((0:ℂ), r), deriv (fun w => (∏ a ∈ S, (w - a) ^ (m a)) * u w) z
        / ((∏ a ∈ S, (z - a) ^ (m a)) * u z))
      = (∑ a ∈ S, (m a : ℂ)) * (2 * Real.pi * Complex.I) := by
  rw [argumentPrinciple_annulus_filter u S m r R hr hrR hAopen hAsub hu hune
        (fun a ha => ⟨(hS a ha).1.ne', (hS a ha).2.ne⟩),
      Finset.filter_true_of_mem hS]

end ArgumentPrinciple

end QOU.QBeta.C1Poles


