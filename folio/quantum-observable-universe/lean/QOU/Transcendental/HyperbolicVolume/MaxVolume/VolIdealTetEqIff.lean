import QOU.Transcendental.HyperbolicVolume.MaxVolume.BlochDOmegaEqCl2
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The maximal volume of an ideal tetrahedron: `vol_idealTet_eq_iff`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.MaxVolume`.

Archimedean step: T3 `vol_idealTet_eq_iff`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume
open IdealTetrahedronConcavity BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- **Uniqueness** (four finite vertices): the volume is `v₃` exactly when the cross-ratio is
`e^{±iπ/3}`, that is, when the tetrahedron is regular. -/
theorem vol_idealTet_eq_iff {a b c d : ℂ} (hab : a ≠ b) (had : a ≠ d) (hbd : b ≠ d)
    (hcd : c ≠ d) :
    H3.vol (idealTet ![some a, some b, some c, some d]) = ENNReal.ofReal (blochD ωReg) ↔
      ((a - c) * (b - d) / ((a - b) * (c - d)) = ωReg ∨
        (a - c) * (b - d) / ((a - b) * (c - d)) = (starRingEnd ℂ) ωReg) := by
  rw [vol_idealTet hab had hbd hcd,
    ENNReal.ofReal_eq_ofReal_iff (abs_nonneg _) blochD_ω_pos.le, abs_blochD_eq_iff]

end QOU.HyperbolicVolume
