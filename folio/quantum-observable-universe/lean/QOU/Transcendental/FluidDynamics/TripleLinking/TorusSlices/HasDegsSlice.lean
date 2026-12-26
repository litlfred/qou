import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.ContDiffZeroAt
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.IsPerZeroAt
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.SphMapSliceZeroAt

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `slice`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `slice`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma HasDegs.slice {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : HasDegs G p) (i : Fin 3) : HasDegs (fun x => G (zeroAt i x)) (Pi.single i (p i)) := by
  obtain ⟨g, hg, H, cH, pH, uH, H0, H1⟩ := h
  exact ⟨_, hg.slice_zeroAt i, fun q => H (q.1, zeroAt i q.2), cH.comp (continuous_fst.prodMk ((contDiff_zeroAt (n := 0) i).continuous.comp continuous_snd)),
    fun t => isPer_zeroAt (pH t) i, fun q => uH _, fun x => H0 _, fun x => H1 _⟩

end QOU.TripleLinking
