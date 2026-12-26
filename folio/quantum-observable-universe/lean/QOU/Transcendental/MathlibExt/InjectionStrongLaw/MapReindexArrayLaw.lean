import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.Pi
import Mathlib.Probability.Independence.InfinitePi
import MathlibExt.InjectionPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IIndepFunArrayLaw
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.MapEvalArrayLaw

/-!
# Sums over injections: the strong law

Archimedean step: T3 `map_reindex_arrayLaw`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory ProbabilityTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable (ν : MeasureTheory.Measure ℝ) [IsProbabilityMeasure ν]

/-- Finitely many distinct coordinates have the product law. -/
theorem map_reindex_arrayLaw {E : Type*} [Fintype E] (a : E → OffDiagPair) (ha : Function.Injective a) :
    (arrayLaw ν).map (fun y e => y (a e)) = Measure.pi fun _ : E => ν := by
  have h := (iIndepFun_iff_map_fun_eq_pi_map
    fun e => (measurable_pi_apply (a e)).aemeasurable).1 ((iIndepFun_arrayLaw ν).precomp ha)
  rw [h]
  congr
  funext e
  exact map_eval_arrayLaw ν _

end InjectionStrongLaw
