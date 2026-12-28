import Mathlib.Analysis.Asymptotics.Lemmas
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `SingleValued`, `isLittleO_punctured_of_even`

One archimedean step of the identification of the `q → 1` limit of the `q`-polylogarithms; the overview is in `SingleValued.lean`.

Archimedean step: T2 isLittleO_punctured_of_even
-/

set_option autoImplicit false

namespace Polylog
open Complex Filter Topology Asymptotics

/-- For even functions a Taylor expansion from the left is one from both sides. -/
theorem isLittleO_punctured_of_even {f g : ℝ → ℝ} {n : ℕ} (hf : ∀ t, f (-t) = f t) (hg : ∀ t, g (-t) = g t)
    (h : (fun t => f t - g t) =o[𝓝[<] 0] fun t : ℝ => t ^ n) : (fun t => f t - g t) =o[𝓝[≠] 0] fun t : ℝ => t ^ n := by
  rw [← Set.Iio_union_Ioi, nhdsWithin_union]
  refine h.sup ?_
  have h1 : Tendsto (fun t : ℝ => -t) (𝓝[>] 0) (𝓝[<] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
    · have := (continuous_neg (G := ℝ)).tendsto 0
      rw [neg_zero] at this
      exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t (ht : 0 < t)
      exact neg_lt_zero.2 ht
  have h2 := h.comp_tendsto h1
  refine (h2.congr_left fun t => ?_).trans_isBigO (IsBigO.of_bound 1 (Eventually.of_forall fun t => ?_))
  · simp only [Function.comp, hf, hg]
  · simp

end Polylog
