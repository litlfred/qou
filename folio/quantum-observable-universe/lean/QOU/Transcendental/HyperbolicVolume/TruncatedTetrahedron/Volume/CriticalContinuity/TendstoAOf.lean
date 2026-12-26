import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.RateForm

/-!
# The critical point depends continuously on the colours: `tendsto_aOf`

A step of `CriticalContinuity.lean`.

Archimedean step: T3 tendsto_aOf
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

theorem tendsto_aOf {ι : Type*} {l : Filter ι} {η : ι → Fin 6 → ℝ} {θ : Fin 6 → ℝ} {Y : ι → ℝ}
    {y : ℝ} (hη : Tendsto η l (𝓝 θ)) (hY : Tendsto Y l (𝓝 y)) (i : Fin 4) :
    Tendsto (fun n => aOf (η n) (Y n) i) l (𝓝 (aOf θ y i)) := by
  have hT : Tendsto (fun n => triSum (η n) i) l (𝓝 (triSum θ i)) :=
    tendsto_finset_sum _ fun j _ => (tendsto_pi_nhds.1 hη) _
  exact (hY.sub hT).const_mul π

end QOU.HyperbolicVolume.TruncatedTetrahedron
