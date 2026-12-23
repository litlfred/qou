import Mathlib.MeasureTheory.Integral.Bochner.Basic
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.Defs
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.MapPermArrayLaw

/-!
# Sums over injections: the strong law

Archimedean step: T3 `lintegral_lastExceed`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable (ν : MeasureTheory.Measure ℝ) [IsProbabilityMeasure ν]
variable {F : (Edge I → ℝ) → ENNReal}

/-- On a last-exceedance event all terms have the same integral, by exchangeability. -/
theorem lintegral_lastExceed (hF : Measurable F) (l : ENNReal) (M N : ℕ) {g g' : I ↪ ℕ}
    (hg : g ∈ injections I N) (hg' : g' ∈ injections I N) :
    ∫⁻ y in lastExceed F l M N, F (fun e => y (edgeLabel g e)) ∂(arrayLaw ν)
      = ∫⁻ y in lastExceed F l M N, F (fun e => y (edgeLabel g' e)) ∂(arrayLaw ν) := by
  obtain ⟨π, h1, h2⟩ := exists_perm_injections hg hg'
  have hms := measurableSet_lastExceed hF l M N
  have hp : Measurable fun (y : OffDiagPair → ℝ) s => y (permPair π s) :=
    measurable_pi_lambda _ fun _ => measurable_pi_apply _
  rw [← lintegral_indicator hms, ← lintegral_indicator hms]
  conv_lhs => rw [← map_perm_arrayLaw ν (permPair π)]
  rw [lintegral_map ((measurable_term hF g).indicator hms) hp]
  refine lintegral_congr fun y => ?_
  have hmem : (fun s => y (permPair π s)) ∈ lastExceed F l M N ↔ y ∈ lastExceed F l M N := by
    show (_ ∧ _) ↔ (_ ∧ _)
    rw [injSum_perm F le_rfl h2]
    refine and_congr_right fun _ => forall_congr' fun K => ?_
    refine forall_congr' fun hK => ?_
    rw [injSum_perm F hK.le h2]
  have hgg : g.trans π.toEmbedding = g' := by ext i; exact h1 i
  by_cases hy : y ∈ lastExceed F l M N
  · rw [Set.indicator_of_mem (hmem.2 hy), Set.indicator_of_mem hy]
    simp only [permPair_edgeLabel, hgg]
  · rw [Set.indicator_of_notMem (fun h => hy (hmem.1 h)), Set.indicator_of_notMem hy]

end InjectionStrongLaw
