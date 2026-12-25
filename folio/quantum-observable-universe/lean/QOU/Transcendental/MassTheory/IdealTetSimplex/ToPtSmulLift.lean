import QOU.Transcendental.MassTheory.IdealTetSimplex.ToPt

/-!
# Ideal tetrahedra as simplices: `toPt_smul_lift`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealTetSimplex`.

Archimedean step: T3 `toPt_smul_lift`
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.UnitSphereInversion

theorem toPt_smul_lift {r : ℝ} (hr : 0 < r) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) : toPt (r • lift p) = p := by
  have hp' : 0 < p 2 := hp
  have h : Q (r • lift p) = (r * p 2) ^ 2 := by
    simp only [Q, lift, nsq, Prod.smul_mk, smul_eq_mul, real_smul, normSq_apply, re_ofReal_mul, im_ofReal_mul]; ring
  funext j
  fin_cases j
  · simp [toPt, lift, hr.ne']
  · simp [toPt, lift, hr.ne']
  · show Real.sqrt (Q (r • lift p)) / (r * 1) = p 2
    rw [h, Real.sqrt_sq (by positivity), mul_one, mul_div_cancel_left₀ _ hr.ne']

end QOU.Core.HermitianCone
