import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Probability.Independence.InfinitePi
import MathlibExt.InjectionPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IIndepFunArrayLaw
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.MapEvalArrayLaw

/-!
# Sums over injections: the strong law

Archimedean step: T3 `map_perm_arrayLaw`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory ProbabilityTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable (ν : MeasureTheory.Measure ℝ) [IsProbabilityMeasure ν]

/-- The law is invariant under permutations of the unordered pairs. -/
theorem map_perm_arrayLaw (σ : Equiv.Perm OffDiagPair) : (arrayLaw ν).map (fun y s => y (σ s)) = arrayLaw ν := by
  have h := (iIndepFun_iff_map_fun_eq_infinitePi_map
    fun e => measurable_pi_apply (σ e)).1 ((iIndepFun_arrayLaw ν).precomp σ.injective)
  rw [h]
  congr
  funext e
  exact map_eval_arrayLaw ν _

end InjectionStrongLaw
