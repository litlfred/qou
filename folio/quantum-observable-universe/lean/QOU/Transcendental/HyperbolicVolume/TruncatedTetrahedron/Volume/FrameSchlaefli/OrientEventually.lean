import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FramePoints
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameVolume
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.SurfaceDerivative

/-!
# Schläfli's formula for truncated tetrahedra: `orient_eventually`

A step of `FrameSchlaefli.lean`.

Archimedean step: T3 orient_eventually
-/

set_option autoImplicit false

open MeasureTheory QOU.FluidDynamics Filter Topology

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

theorem orient_eventually {x : Fin 6 → ℝ} (h : Signs x) : ∀ᶠ y in 𝓝 x, orient y = orient x := by
  have hc : ContinuousAt (fun y => det4 (vert y)) x := by
    have hd : Continuous fun v : Fin 4 → ℝ × ℂ × ℝ => det4 v := by unfold det4 d4; fun_prop
    exact hd.continuousAt.comp (f := vert)
      (continuousAt_pi.2 fun i => (differentiableAt_vert h i).continuousAt)
  unfold orient
  rcases lt_or_gt_of_ne (det4_vert_ne_zero h) with h0 | h0
  · filter_upwards [hc.eventually_lt continuousAt_const h0] with y hy
    rw [sign_neg hy, sign_neg h0]
  · filter_upwards [continuousAt_const.eventually_lt hc h0] with y hy
    rw [sign_pos hy, sign_pos h0]

end QOU.HyperbolicVolume.TruncatedTetrahedron
