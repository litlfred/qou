import QOU.Transcendental.HyperbolicVolume.MaxVolume.VolIdealTetEqIff
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `vol_idealTet_infty_eq_iff`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `vol_idealTet_infty_eq_iff`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- **Uniqueness** with one vertex at `∞`: the volume is `v₃` exactly when the triangle
`u₁ u₂ u₃` is equilateral. -/
theorem vol_idealTet_infty_eq_iff {u1 u2 u3 : ℂ} (h12 : u1 ≠ u2) :
    H3.vol (idealTet ![none, some u1, some u2, some u3]) = ENNReal.ofReal (blochD ωReg) ↔
      ((u3 - u1) / (u2 - u1) = ωReg ∨ (u3 - u1) / (u2 - u1) = (starRingEnd ℂ) ωReg) := by
  rw [vol_idealTet_infty h12,
    ENNReal.ofReal_eq_ofReal_iff (abs_nonneg _) blochD_ω_pos.le, abs_blochD_eq_iff]

end QOU.HyperbolicVolume
