import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.BSDecay
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.IntegrableCh

/-!
# The Biot–Savart field of a field without divergence has finite energy: `memLp_BS`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `memLp_BS`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- **Finite energy.** -/
theorem memLp_BS (h : CDiff 1 V) (hs : HasCompactSupport V) (hd : ∀ x, div V x = 0) : MemLp (BS V) 2 vol := by
  obtain ⟨K, hK⟩ := BS_decay h hs hd
  have hc := (h.BS hs).continuous
  refine (memLp_two_iff_integrable_sq_norm hc.aestronglyMeasurable).2 ((integrable_ch.const_mul (K ^ 2)).mono'
    (hc.norm.pow 2).aestronglyMeasurable (Eventually.of_forall fun y => ?_))
  rw [norm_pow, norm_norm]
  calc ‖BS V y‖ ^ 2 ≤ (K / ch y ^ 2) ^ 2 := by gcongr; exact hK y
    _ = _ := by have := (ch_pos y).ne'; field_simp

end QOU.FluidDynamics.H3
