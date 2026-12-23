import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Probability.IdentDistrib
import Mathlib.Probability.Independence.InfinitePi
import MathlibExt.InjectionPairs
import QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-!
# Blitvić's two-parameter central limit theorem

Archimedean step: T3 `map_coefficients`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory ProbabilityTheory Filter Topology
open InjectionPairs PairPartitionWeight PairPatternWords

namespace QOU.Transcendental.Analysis.BlitvicTwoParameterClt

/-- The joint law of the coefficients, indexed by unordered pairs. -/
theorem map_coefficients {Ω : Type*} [MeasurableSpace Ω] {P : MeasureTheory.Measure Ω} [IsProbabilityMeasure P]
    {μ : ℕ → ℕ → Ω → ℝ} [IsProbabilityMeasure (P.map (μ 0 1))]
    (hind : iIndepFun (fun p : {p : ℕ × ℕ // p.1 < p.2} => μ p.1.1 p.1.2) P)
    (hid : ∀ i j, i < j → IdentDistrib (μ i j) (μ 0 1) P P) :
    AEMeasurable (fun ω (s : OffDiagPair) => μ (orderedPair s).1.1 (orderedPair s).1.2 ω) P ∧
      P.map (fun ω (s : OffDiagPair) => μ (orderedPair s).1.1 (orderedPair s).1.2 ω)
        = Measure.infinitePi fun _ : OffDiagPair => P.map (μ 0 1) := by
  have hm (s : OffDiagPair) : AEMeasurable (μ (orderedPair s).1.1 (orderedPair s).1.2) P :=
    (hid _ _ (orderedPair s).2).aemeasurable_fst
  refine ⟨aemeasurable_pi_iff.2 hm, ?_⟩
  have h := (iIndepFun_iff_map_fun_eq_infinitePi_map₀' hm).1 (hind.precomp orderedPair_injective)
  rw [h]
  congr
  funext s
  exact (hid _ _ (orderedPair s).2).map_eq

end QOU.Transcendental.Analysis.BlitvicTwoParameterClt
