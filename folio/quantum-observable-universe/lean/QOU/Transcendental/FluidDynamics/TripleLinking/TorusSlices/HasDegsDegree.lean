import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.ContinuousExpMap
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.SphMapIsUI
import QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices.UMapExpMap

/-!
# Degrees of continuous maps of the 3-torus into the 2-sphere on the coordinate tori: `degree`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TorusSlices`.

Archimedean step: T2 `degree`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The degree of `exp (2π (a·x) G)`.** -/
theorem HasDegs.degree {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {G : E3 → ℍ[ℝ]} {p : Fin 3 → ℤ} (h : HasDegs G p) (a : Fin 3 → ℤ) :
    D (expMap a G) = 2 * ∑ i, a i * p i := by
  obtain ⟨g, hg, H, cH, pH, uH, H0, H1⟩ := h
  have e : D (expMap a G) = D (expMap a g) := hD.htp ⟨fun q => circ (cos (linAng a q.2)) (sin (linAng a q.2)) (H q), continuous_expMap a continuous_snd cH,
    fun t => per_expMap a (pH t), fun q => norm_circ (uH q).im (uH q).unit (cos_sq_add_sin_sq _), fun x => by simp only [H0]; rfl, fun x => by simp only [H1]; rfl⟩
  have s := hD.smooth (uMap_expMap a hg.smooth.continuous hg.per hg.isUI) (contDiff_expMap a hg.smooth)
  rw [sphDeg_expMap hg] at s
  rw [e]; exact_mod_cast s

end QOU.TripleLinking
