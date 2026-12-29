import QOU.Transcendental.MathlibExt.JacobiTripleProductAnalytic.ExistsBoundCentral

/-!
# `JacobiTripleProductAnalytic`, step 4 of 6: `tendsto_central`

One archimedean step per module; the overview is in `JacobiTripleProductAnalytic.lean`.

Archimedean step: T2 tendsto_central
-/

set_option autoImplicit false

namespace MathlibExt.JacobiTripleProductAnalytic

open Filter Topology Finset MathlibExt.QEulerSeries MathlibExt.JacobiTripleProduct
open MathlibExt.QPochhammerTheta (qPochInf jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable tri)
open QOU.Core.QGammaTower (cPoch)

variable {q : ℂ}

theorem tendsto_central (hq : ‖q‖ < 1) (k : ℤ) :
    Tendsto (fun N => central q N k) atTop (𝓝 (pochInf q q)⁻¹) := by
  have h1 := tendsto_qPochDiag hq
  have h0 := pochInf_ne_zero hq hq
  have h2 := h1.inv₀ h0
  have a1 : Tendsto (fun N : ℕ => 2 * N) atTop atTop :=
    tendsto_atTop_mono (fun N => by dsimp only [id]; omega) tendsto_id
  have a2 : Tendsto (fun N : ℕ => (k + N).toNat) atTop atTop :=
    tendsto_atTop_mono (f := fun N : ℕ => N - k.natAbs) (fun N => by (try dsimp only); omega)
      (tendsto_sub_atTop_nat _)
  have a3 : Tendsto (fun N : ℕ => 2 * N - (k + N).toNat) atTop atTop :=
    tendsto_atTop_mono (f := fun N : ℕ => N - k.natAbs) (fun N => by (try dsimp only); omega)
      (tendsto_sub_atTop_nat _)
  have h := ((h1.comp a1).mul (h2.comp a2)).mul (h2.comp a3)
  rw [mul_inv_cancel₀ h0, one_mul] at h
  refine h.congr' ?_
  filter_upwards [eventually_ge_atTop k.natAbs] with N hN
  rw [central, if_pos hN, qBinom_eq hq (by omega)]
  rfl

end MathlibExt.JacobiTripleProductAnalytic
