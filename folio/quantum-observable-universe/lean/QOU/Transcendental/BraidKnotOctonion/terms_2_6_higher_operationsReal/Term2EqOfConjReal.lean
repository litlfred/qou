import QOU.Transcendental.BraidKnotOctonion.terms_2_6_higher_operationsReal.CyclotomicRootNeSubstrate
import BraidKnotOctonion.terms_2_6_higher_operations
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `terms_2_6_higher_operationsReal`, step 3 of 5: `term2_eq_of_conj_real`

Split from `QOU.Transcendental.BraidKnotOctonion.terms_2_6_higher_operationsReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 term2_eq_of_conj_real
-/


namespace QOU.BraidKnot

open Filter Topology


/-- Under `Terms26HigherOperationsReal`, Term 2 is uniquely determined by `levelTrace`. -/
theorem term2_eq_of_conj_real {q₀ t2 t2' : ℝ} {t6 t6' : ℂ} {levelTrace : ℕ → ℝ}
    {integrand : ℕ → ℂ → ℂ} {residue : ℕ → ℂ}
    (h : Terms26HigherOperationsReal q₀ t2 levelTrace integrand residue t6)
    (h' : Terms26HigherOperationsReal q₀ t2' levelTrace integrand residue t6') :
    t2 = t2' :=
  tendsto_nhds_unique h.term2_wedderburn_limit h'.term2_wedderburn_limit


end QOU.BraidKnot
