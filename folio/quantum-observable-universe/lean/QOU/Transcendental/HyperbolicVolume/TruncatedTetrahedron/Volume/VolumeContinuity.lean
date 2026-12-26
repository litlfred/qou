import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeContinuity.ContinuousAtSurface
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeContinuity.ContinuousAtTerm
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeContinuity.ContinuousAtTriangles
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeContinuity.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.VolumeContinuity.ZptNe

/-!
# The volume is continuous up to dihedral angle zero

When a dihedral angle tends to zero, the two ideal points on that edge come together and no others
do. So in each triangle two of the three points stay apart, and its term is continuous.

The other steps are in the modules of `VolumeContinuity/`, one theorem in each.

Archimedean step: T3 tendsto_twoVol
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology TruncatedChain QOU.Archimedean.FiveTermProof

variable {x : Fin 6 → ℝ}

/-- **The volume is continuous in the dihedral angles.** -/
theorem tendsto_twoVol {ι : Type*} {l : Filter ι} {β : ι → Fin 6 → ℝ} {α : Fin 6 → ℝ}
    (hβ : Tendsto β l (𝓝 α)) (hα : IsAngles α) (h : ∀ᶠ n in l, IsAngles (β n)) :
    Tendsto (fun n => twoVol (β n)) l (𝓝 (twoVol α)) := by
  have hS : Signs (cosv α) := signs_cos hα
  have hc : Tendsto (fun n => cosv (β n)) l (𝓝 (cosv α)) :=
    tendsto_pi_nhds.2 fun e => (Real.continuous_cos.tendsto _).comp (tendsto_pi_nhds.1 hβ e)
  rw [twoVol_eq hα]
  refine (((continuousAt_triangles hS).tendsto.comp hc).const_mul (orient (cosv α))).congr' ?_
  filter_upwards [h, hc.eventually (orient_eventually hS)] with n h1 h2
  rw [twoVol_eq h1, h2]; rfl

end QOU.HyperbolicVolume.TruncatedTetrahedron
