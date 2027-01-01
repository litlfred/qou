import QOU.Transcendental.HyperbolicVolume.Neumann.FigureEight.ExistsSurgery
import QOU.Transcendental.MassTheory.NahmRegulator.Zeta6Phi6

/-!
# The root of `z ^ 2 - z + 1` in the upper half plane

Archimedean step: T3 eq_regularShape
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightComplement

open QOU.HyperbolicVolume.Neumann QOU.Archimedean.ThurstonVolumeAdditivity

/-- **`e^{iπ/3}` is the only root of `z ^ 2 - z + 1` with positive imaginary part.** -/
theorem eq_regularShape {z : ℂ} (h0 : 0 < z.im) (h : z ^ 2 - z + 1 = 0) : z = regularShape := by
  have hr : regularShape ^ 2 - regularShape + 1 = 0 := QOU.Archimedean.NahmRegulator.zeta6_phi6
  have : (z - regularShape) * (z - (1 - regularShape)) = 0 := by linear_combination h - hr
  refine sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right fun e => ?_)
  have h4 := regularShape_im_pos
  rw [sub_eq_zero.1 e] at h0
  simp only [Complex.sub_im, Complex.one_im] at h0
  linarith

end QOU.Core.FigureEightComplement
