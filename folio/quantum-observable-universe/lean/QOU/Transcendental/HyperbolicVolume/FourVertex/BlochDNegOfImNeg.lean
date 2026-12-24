import QOU.Transcendental.HyperbolicVolume.FourVertex.BlochDPosPrime

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `blochD_neg_of_im_neg`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `blochD_neg_of_im_neg`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

theorem blochD_neg_of_im_neg {z : ℂ} (hz : z.im < 0) : blochD z < 0 := by
  have h := blochD_pos' (z := (starRingEnd ℂ) z) (by simpa using hz)
  rw [blochD_conj] at h; linarith

end QOU.HyperbolicVolume
