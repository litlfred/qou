import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateForm

/-!
# The critical point depends continuously on the colours: `tendsto_bOf`

A step of `CriticalContinuity.lean`.

Archimedean step: T3 tendsto_bOf
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

theorem tendsto_bOf {ι : Type*} {l : Filter ι} {η : ι → Fin 6 → ℝ} {θ : Fin 6 → ℝ} {Y : ι → ℝ}
    {y : ℝ} (hη : Tendsto η l (𝓝 θ)) (hY : Tendsto Y l (𝓝 y)) (j : Fin 4) :
    Tendsto (fun n => bOf (η n) (Y n) j) l (𝓝 (bOf θ y j)) := by
  have hQ : ∀ j, Tendsto (fun n => sqSum (η n) j) l (𝓝 (sqSum θ j)) := fun j =>
    tendsto_finset_sum _ fun j _ => (tendsto_pi_nhds.1 hη) _
  fin_cases j
  · exact ((hQ 0).sub hY).const_mul π
  · exact ((hQ 1).sub hY).const_mul π
  · exact ((hQ 2).sub hY).const_mul π
  · exact (tendsto_const_nhds.sub hY).const_mul π

end QOU.HyperbolicVolume.TruncatedTetrahedron
