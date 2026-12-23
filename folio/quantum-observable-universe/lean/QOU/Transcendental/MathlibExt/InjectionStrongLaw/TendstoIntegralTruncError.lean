import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Pi
import MathlibExt.InjectionMeasurable
import MathlibExt.InjectionPairs
import MathlibExt.TruncatedEdgeProduct
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableAbsBound
import QOU.Transcendental.MathlibExt.InjectionStrongLaw.IntegrableTruncBound

/-!
# Sums over injections: the strong law

Archimedean step: T3 `tendsto_integral_truncError`

-- Ref: [blitvic2012-clt] §3, proof of Theorem 2 (arXiv:1205.4003v1)
-/

open MeasureTheory Filter Topology
open InjectionPairs

namespace InjectionStrongLaw

variable {I : Type*} [Fintype I] [LinearOrder I]
variable {f : Edge I → Bool → ℝ → ℝ}
variable {ν : MeasureTheory.Measure ℝ} [IsProbabilityMeasure ν]

/-- The mean truncation error tends to `0`. -/
theorem tendsto_integral_truncError (hf : ∀ e b, Measurable (f e b)) (hi : ∀ e b, Integrable (f e b) ν) :
    Tendsto (fun K => ∫ z, truncError f K z ∂(Measure.pi fun _ : Edge I => ν)) atTop (𝓝 0) := by
  have h1 (K : ℕ) : ∫ z, truncError f K z ∂(Measure.pi fun _ : Edge I => ν)
      = ∏ e, ∫ x, absBound f e x ∂ν - ∏ e, ∫ x, truncBound f K e x ∂ν := by
    unfold truncError
    rw [integral_sub (Integrable.fintype_prod fun e => integrable_absBound hi e)
      (Integrable.fintype_prod fun e => integrable_truncBound hf hi K e), integral_fintype_prod_eq_prod,
      integral_fintype_prod_eq_prod]
  have h2 (e : Edge I) : Tendsto (fun K => ∫ x, truncBound f K e x ∂ν) atTop (𝓝 (∫ x, absBound f e x ∂ν)) := by
    refine tendsto_integral_of_dominated_convergence (absBound f e)
      (fun K => (measurable_truncBound hf K e).aestronglyMeasurable) (integrable_absBound hi e)
      (fun K => Eventually.of_forall fun x => ?_) (Eventually.of_forall fun x => ?_)
    · rw [Real.norm_eq_abs, abs_of_nonneg (truncBound_nonneg _ _ _)]
      exact truncBound_le _ _ _
    · refine tendsto_const_nhds.congr' ?_
      obtain ⟨K0, hK0⟩ := exists_nat_ge (absBound f e x)
      filter_upwards [eventually_ge_atTop K0] with K hK
      exact (if_pos (hK0.trans (Nat.cast_le.2 hK))).symm
  simp only [h1]
  have h3 := (tendsto_const_nhds (x := ∏ e, ∫ x, absBound f e x ∂ν) (f := atTop)).sub
    (tendsto_finset_prod Finset.univ fun e _ => h2 e)
  rwa [sub_self] at h3

end InjectionStrongLaw
