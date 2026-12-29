import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ZerosFiniteOfMeromorphic
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.DifferentiableAtEval2
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ContinuousAtOfInChart
import Mathlib.Algebra.MvPolynomial.Eval

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `zeros_finite_eval2`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 zeros_finite_eval2
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

/-- **a polynomial in `l, m` that does not vanish on the component has finitely many zeros**, when
`l, m` are meromorphic on a compact connected surface and holomorphic off a finite set `S` -/
theorem zeros_finite_eval2 {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] [T2Space M]
    [ConnectedSpace M] [CompactSpace M] {S : Finset M} {lT mT : M → ℂ}
    (hlm : ∀ y, MeromorphicAt (inChart y lT) (chartPoint y))
    (hmm : ∀ y, MeromorphicAt (inChart y mT) (chartPoint y))
    (hld : ∀ y ∉ S, DifferentiableAt ℂ (inChart y lT) (chartPoint y))
    (hmd : ∀ y ∉ S, DifferentiableAt ℂ (inChart y mT) (chartPoint y))
    (p : MvPolynomial (Fin 2) ℂ) (y0 : M) (hy0 : y0 ∉ S) (hne : MvPolynomial.eval ![lT y0, mT y0] p ≠ 0) :
    {y | MvPolynomial.eval ![lT y, mT y] p = 0}.Finite := by
  -- `p(l, m)` is meromorphic in every chart
  have hmer : ∀ (r : MvPolynomial (Fin 2) ℂ) (y : M),
      MeromorphicAt (inChart y fun z => MvPolynomial.eval ![lT z, mT z] r) (chartPoint y) := by
    intro r y
    change MeromorphicAt (fun w : ℂ => MvPolynomial.eval ![inChart y lT w, inChart y mT w] r) (chartPoint y)
    induction r using MvPolynomial.induction_on with
    | C a => simpa using MeromorphicAt.const a (chartPoint y)
    | add p q hp hq => simpa [Function.comp_def, Pi.mul_def, Pi.add_def, Pi.sub_def, Pi.neg_def, Pi.smul_def] using hp.add hq
    | mul_X p i hp =>
      simp only [map_mul, MvPolynomial.eval_X]
      refine hp.mul ?_
      fin_cases i
      · simpa using hlm y
      · simpa using hmm y
  refine zeros_finite_of_meromorphic (hmer p) y0 fun hev => ?_
  have hc := continuousAt_of_inChart (F := fun z => MvPolynomial.eval ![lT z, mT z] p) (differentiableAt_eval2 p (hld y0 hy0) (hmd y0 hy0)).continuousAt
  haveI := punctured_neBot y0
  obtain ⟨z, hz1, hz2⟩ := (hev.and (nhdsWithin_le_nhds (hc.eventually_ne hne))).exists
  exact hz2 hz1

end QOU.MassTheory.LiWangRegulatorPeriods
