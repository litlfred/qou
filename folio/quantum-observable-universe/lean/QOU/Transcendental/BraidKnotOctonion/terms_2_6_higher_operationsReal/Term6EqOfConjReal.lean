import QOU.Transcendental.BraidKnotOctonion.terms_2_6_higher_operationsReal.Term2EqOfConjReal
import BraidKnotOctonion.terms_2_6_higher_operations
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `terms_2_6_higher_operationsReal`, step 4 of 5: `term6_eq_of_conj_real`

Split from `QOU.Transcendental.BraidKnotOctonion.terms_2_6_higher_operationsReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 term6_eq_of_conj_real
-/


namespace QOU.BraidKnot

open Filter Topology


/-- Under `Terms26HigherOperationsReal`, Term 6 is uniquely determined by `residue`. -/
theorem term6_eq_of_conj_real {q₀ t2 t2' : ℝ} {t6 t6' : ℂ} {levelTrace : ℕ → ℝ}
    {integrand : ℕ → ℂ → ℂ} {residue : ℕ → ℂ}
    (h : Terms26HigherOperationsReal q₀ t2 levelTrace integrand residue t6)
    (h' : Terms26HigherOperationsReal q₀ t2' levelTrace integrand residue t6') :
    t6 = t6' :=
  h.term6_residue_sum.unique h'.term6_residue_sum


end QOU.BraidKnot
