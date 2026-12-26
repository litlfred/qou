import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeContinuity.ContinuousAtSurface
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeContinuity.ContinuousAtTerm

/-!
# The volume is continuous up to dihedral angle zero: `continuousAt_triangles`

A step of `VolumeContinuity.lean`.

Archimedean step: T3 continuousAt_triangles
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology TruncatedChain QOU.Archimedean.FiveTermProof

variable {x : Fin 6 → ℝ}

theorem continuousAt_triangles (h : Signs x) : ContinuousAt (fun x => triangles (idealPt x)) x := by
  have e : (fun x => triangles (idealPt x)) = surface fun a b c x =>
      blochD ((idealPt x c - idealPt x a) / (idealPt x b - idealPt x a)) := by
    funext y
    simp only [triangles, surface, hexagon, quad, Pi.add_apply, Pi.sub_apply, Pi.neg_apply,
      Pi.mul_apply, Pi.ofNat_apply]
  rw [e]
  exact continuousAt_surface fun a b c ⟨h1, h2, h3, h4, h5, h6⟩ =>
    continuousAt_term h h1 h2 h3 h4 h5 h6

end QOU.HyperbolicVolume.TruncatedTetrahedron
