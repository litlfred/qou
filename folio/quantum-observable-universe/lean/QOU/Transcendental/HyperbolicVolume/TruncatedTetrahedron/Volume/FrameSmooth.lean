import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.ContinuousAtExpNeg
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.ContinuousAtZpt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtCoordA
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtCoshL
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtExpNeg
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtFace
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtQuot
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtVec
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtVert
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableAtVnorm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableGcof
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSmooth.DifferentiableGdet

/-!
# The frame depends smoothly on the cosines of the angles

The other steps are in the modules of `FrameSmooth/`, one theorem in each.

Archimedean step: T3 differentiableAt_zpt
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

variable {x : Fin 6 → ℝ}

theorem differentiableAt_zpt (h : Signs x) {a : Fin 4 × Fin 4} (ha : a.1 ≠ a.2)
    (h1 : x (ev a.1 a.2) ^ 2 < 1) : DifferentiableAt ℝ (fun x => idealPt x a) x := by
  have hu : DifferentiableAt ℝ (fun x => edgePt (vert x) (expNeg x) a) x :=
    (differentiableAt_vert h a.1).add
      ((differentiableAt_expNeg h ha h1).smul (differentiableAt_vert h a.2))
  have h2 := Complex.ofRealCLM.differentiableAt.comp x hu.snd.snd
  have h3 := differentiableAt_quot hu.snd.fst h2 (Complex.ofReal_ne_zero.2 (edgePt_snd_pos h ha).2.ne')
  exact h3

end QOU.HyperbolicVolume.TruncatedTetrahedron
