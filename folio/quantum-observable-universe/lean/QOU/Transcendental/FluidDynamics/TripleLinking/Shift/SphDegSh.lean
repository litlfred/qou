import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.ContDiffSh
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.Shift.PDerSh

/-!
# The cyclic permutation of the three coordinates: `sphDeg_sh`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Shift`.

Archimedean step: T2 `sphDeg_sh`

-- Ref: [dgkmsv2009] §2 (symmetry of the characteristic map).
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma sphDeg_sh {G : E3 → ℍ[ℝ]} (h : ContDiff ℝ 1 G) : sphDeg (fun x => G (sh x)) = sphDeg G := by
  have h' : ContDiff ℝ 1 fun x => G (sh x) := h.comp contDiff_sh
  have e : ∀ x, volPull (fun x => G (sh x)) x = volPull G (sh x) := fun x => by
    rw [volPull_cyc G 1]
    simp only [volPull, logL, pDer_sh h]; rfl
  rw [sphDeg, sphDeg, integral_cube_split (continuous_volPull h') 2, integral_cube_split (continuous_volPull h) 0]
  simp only [e]
  congr 2; ext s; congr 1; ext y; congr 1
  ext j; fin_cases j <;> rfl

end QOU.TripleLinking
