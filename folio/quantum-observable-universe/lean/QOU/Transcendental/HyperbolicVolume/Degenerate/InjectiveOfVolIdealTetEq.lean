import QOU.Transcendental.HyperbolicVolume.Degenerate.VolIdealTetEqZeroOfNotInjective
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Degenerate ideal tetrahedra: `injective_of_vol_idealTet_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Degenerate`.

Archimedean step: T3 `injective_of_vol_idealTet_eq`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **Only the regular tetrahedron has volume `v₃`**: an ideal tetrahedron of volume `v₃` has
four distinct vertices (and then, by `vol_idealTet_eq_iff`, cross-ratio `e^{±iπ/3}`). -/
theorem injective_of_vol_idealTet_eq {v : Fin 4 → Option ℂ}
    (h : H3.vol (idealTet v) = ENNReal.ofReal (QOU.Archimedean.FiveTermProof.blochD ωReg)) :
    Function.Injective v := by
  by_contra hn
  rw [vol_idealTet_eq_zero_of_not_injective hn] at h
  have := (ENNReal.ofReal_eq_zero.1 h.symm)
  linarith [blochD_ω_pos]

end QOU.HyperbolicVolume
