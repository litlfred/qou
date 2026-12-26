import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.MexpShift

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 55 of 61: `Mexp_nat`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 Mexp_nat
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {n : ℕ} {τ : ℂ}

/-- The monodromy matrix (18) is invariant under `z ↦ z + iτ`. -/
theorem Mexp_nat (hτ : ‖e τ‖ < 1) (z : ℂ) (p : Param n) (i : ℕ) : Mexp (z + i * τ) p τ = Mexp z p τ := by
  induction i with
  | zero => simp
  | succ i ih => rw [← ih, ← Mexp_shift hτ (z + i * τ)]; congr 1; push_cast; ring

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
