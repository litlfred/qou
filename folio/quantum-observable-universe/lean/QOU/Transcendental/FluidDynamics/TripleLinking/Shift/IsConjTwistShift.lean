import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.ContDiffSh
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.IsDegreeShift
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.IsPerSh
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

lemma IsConjTwist.shift {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {G G' : E3 → ℍ[ℝ]} {n : ℤ} (h : IsConjTwist D G G' n) :
    IsConjTwist D (fun x => G (sh x)) (fun x => G' (sh x)) n := by
  obtain ⟨w, hw, rfl, H, cH, pH, uH, H0, H1⟩ := h
  have cs : Continuous sh := (contDiff_sh (n := 0)).continuous
  exact ⟨_, hw.sh, hD.shift hw, fun q => H (q.1, sh q.2), cH.comp (continuous_fst.prodMk (cs.comp continuous_snd)), fun t => isPer_sh (pH t),
    fun _ => uH _, fun _ => H0 _, fun _ => H1 _⟩

end QOU.TripleLinking
