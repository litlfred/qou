import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.BSBfLower
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.CdiffBf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.HasCompactSupportBf
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.NotIntegrableCh

/-!
# A Biot–Savart field of infinite energy: `exists_infinite_energy`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `exists_infinite_energy`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

/-- **A smooth field of compact support whose Biot–Savart field has infinite energy.** So `div V = 0` is needed for property (1). -/
theorem exists_infinite_energy : ∃ V : H3 → T3, (∀ n, CDiff n V) ∧ HasCompactSupport V ∧ ¬MemLp (BS V) 2 vol := by
  by_contra hcon
  push_neg at hcon
  have hE : ∀ i, MemLp (BS (bf i)) 2 vol := fun i => hcon _ (fun n => cdiff_bf n i) (hasCompactSupport_bf i)
  have hi : ∀ i, Integrable (fun y => ‖BS (bf i) y‖ ^ 2) vol := fun i => (hE i).norm.integrable_sq
  obtain ⟨κ, hκ, hl⟩ := BS_bf_lower
  refine not_integrable_ch ((hi 0).add (hi 1)) (fun y => by simp only [Pi.add_apply]; positivity) (κ := κ ^ 2) (by positivity) fun y hy8 => ?_
  have hC := ch_pos y
  have hsq := ch_sq y
  have low : ∀ i, hy y i ^ 2 ≤ (ch y ^ 2 - 1) / 2 → κ ^ 2 / ch y ^ 2 ≤ ‖BS (bf i) y‖ ^ 2 := fun i h => by
    rw [← div_pow]; exact pow_le_pow_left₀ (by positivity) (hl i y hy8 h) 2
  simp only [Pi.add_apply]
  by_cases h : hy y 0 ^ 2 ≤ (ch y ^ 2 - 1) / 2
  · linarith [low 0 h, sq_nonneg ‖BS (bf 1) y‖]
  · linarith [low 1 (by nlinarith [sq_nonneg (hy y 2)]), sq_nonneg ‖BS (bf 0) y‖]

end QOU.FluidDynamics.H3
