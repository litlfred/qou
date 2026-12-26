import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.ContDiffSh
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.IsPerSh
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.SphDegSh
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.UMapSh

/-!
# The cyclic permutation of the three coordinates: `shift`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Shift`.

Archimedean step: T2 `shift`

-- Ref: [dgkmsv2009] §2 (symmetry of the characteristic map).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- **The degree does not change under the cyclic permutation.** -/
theorem IsDegree.shift {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {w : E3 → ℍ[ℝ]} (h : UMap w) : D (fun x => w (TripleLinking.sh x)) = D w := by
  obtain ⟨g, cg, ug, H⟩ := h.exists_smooth
  have cs : Continuous TripleLinking.sh := (contDiff_sh (n := 0)).continuous
  have e : D (fun x => w (TripleLinking.sh x)) = D fun x => g (TripleLinking.sh x) := by
    obtain ⟨H, cH, pH, uH, H0, H1⟩ := H
    exact hD.htp ⟨fun q => H (q.1, TripleLinking.sh q.2), cH.comp (continuous_fst.prodMk (cs.comp continuous_snd)), fun t => isPer_sh (pH t), fun _ => uH _, fun _ => H0 _, fun _ => H1 _⟩
  rw [e, hD.htp H]
  have a := hD.smooth ug cg
  have b := hD.smooth ug.sh (cg.comp contDiff_sh)
  rw [sphDeg_sh cg, ← a] at b
  exact_mod_cast b

end QOU.TripleLinking
