import QOU.Transcendental.BraidKnotOctonion.terms_2_6_higher_operationsReal
import BraidKnotOctonion.terms_2_6_higher_operations
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `terms_2_6_higher_operationsReal`, step 2 of 5: `cyclotomicRoot_ne_substrate`

Split from `QOU.Transcendental.BraidKnotOctonion.terms_2_6_higher_operationsReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cyclotomicRoot_ne_substrate
-/


namespace QOU.BraidKnot

open Filter Topology


/-- For a substrate point `q₀ > 1`, no denominator `q₀ − ζ_ℓ` of the Term-6
series vanishes: `‖q₀‖ = q₀ > 1 = ‖ζ_ℓ‖`. -/
theorem cyclotomicRoot_ne_substrate {q₀ : ℝ} (hq : 1 < q₀) (ℓ : ℕ) :
    (q₀ : ℂ) - cyclotomicRoot ℓ ≠ 0 := by
  intro h
  have h' : (q₀ : ℂ) = cyclotomicRoot ℓ := sub_eq_zero.mp h
  have hn := congrArg (‖·‖) h'
  simp only [norm_cyclotomicRoot, Complex.norm_real, Real.norm_eq_abs] at hn
  rw [abs_of_pos (by linarith)] at hn
  linarith

/-- Archimedean `ℝ`/`ℂ` specialization of `Terms26HigherOperations`. -/
abbrev Terms26HigherOperationsReal (q₀ term2 : ℝ) (levelTrace : ℕ → ℝ)
    (integrand : ℕ → ℂ → ℂ) (residue : ℕ → ℂ) (term6 : ℂ) : Prop :=
  Terms26HigherOperations
    (algebraMap ℝ ℂ)
    cyclotomicRoot
    (fun s a => Tendsto s atTop (𝓝 a))
    IsResidueAt
    HasSum
    q₀ term2 levelTrace integrand residue term6


end QOU.BraidKnot
