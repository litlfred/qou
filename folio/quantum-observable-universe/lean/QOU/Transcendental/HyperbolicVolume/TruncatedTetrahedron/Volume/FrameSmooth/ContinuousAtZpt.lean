import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.ContinuousAtExpNeg
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtVert

/-!
# The frame depends smoothly on the cosines of the angles: `continuousAt_zpt`

A step of `FrameSmooth.lean`.

Archimedean step: T3 continuousAt_zpt
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem continuousAt_zpt (h : Signs x) {a : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) :
    ContinuousAt (fun x => idealPt x a) x := by
  have hu : ContinuousAt (fun x => edgePt (vert x) (expNeg x) a) x :=
    (differentiableAt_vert h a.1).continuousAt.add
      ((continuousAt_expNeg h a.1 a.2).smul (differentiableAt_vert h a.2).continuousAt)
  exact hu.snd.fst.div (Complex.continuous_ofReal.continuousAt.comp hu.snd.snd)
    (Complex.ofReal_ne_zero.2 (edgePt_snd_pos h ha).2.ne')

end QOU.HyperbolicVolume.TruncatedTetrahedron
