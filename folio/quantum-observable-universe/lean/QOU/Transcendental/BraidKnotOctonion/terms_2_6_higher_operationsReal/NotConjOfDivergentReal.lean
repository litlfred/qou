import QOU.Transcendental.BraidKnotOctonion.terms_2_6_higher_operationsReal.Term6EqOfConjReal
import BraidKnotOctonion.terms_2_6_higher_operations
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.MeasureTheory.Integral.CircleIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `terms_2_6_higher_operationsReal`, step 5 of 5: `not_conj_of_divergent_real`

Split from `QOU.Transcendental.BraidKnotOctonion.terms_2_6_higher_operationsReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 not_conj_of_divergent_real
-/


namespace QOU.BraidKnot

open Filter Topology


/-- A divergent level-trace sequence `k ↦ (k : ℝ)` admits no `Terms26HigherOperationsReal` witness. -/
theorem not_conj_of_divergent_real {q₀ t2 : ℝ} {t6 : ℂ} {integrand : ℕ → ℂ → ℂ}
    {residue : ℕ → ℂ} :
    ¬ Terms26HigherOperationsReal q₀ t2 (fun k => (k : ℝ)) integrand residue t6 :=
  fun h => not_tendsto_nhds_of_tendsto_atTop tendsto_natCast_atTop_atTop t2
    h.term2_wedderburn_limit


end QOU.BraidKnot
