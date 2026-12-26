import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.TendstoAOf
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.CriticalContinuity.TendstoBOf

/-!
# The critical point depends continuously on the colours: `tendsto_rate`

A step of `CriticalContinuity.lean`.

Archimedean step: T3 tendsto_rate
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Real Filter Topology BlochWignerLobachevsky

/-- **The largest value of the growth rate depends continuously on the colours.** -/
theorem tendsto_rate {ι : Type*} {l : Filter ι} {η : ι → Fin 6 → ℝ} {θ : Fin 6 → ℝ} {Y : ι → ℝ}
    {x : ℝ} (hη : Tendsto η l (𝓝 θ)) (hY : Tendsto Y l (𝓝 x)) :
    Tendsto (fun n => rate (aOf (η n) (Y n)) (bOf (η n) (Y n))) l
      (𝓝 (rate (aOf θ x) (bOf θ x))) := by
  have hL := IdealTetrahedronConcavity.continuous_Lob
  have ha := tendsto_aOf hη hY
  have hb := tendsto_bOf hη hY
  unfold rate
  exact (((tendsto_finset_sum _ fun i _ => (hL.tendsto _).comp (ha i)).add
    (tendsto_finset_sum _ fun i _ => (hL.tendsto _).comp (hb i))).const_mul 2).sub
      (tendsto_finset_sum _ fun i _ => tendsto_finset_sum _ fun j _ =>
        (hL.tendsto _).comp ((ha i).add (hb j)))

end QOU.HyperbolicVolume.TruncatedTetrahedron
