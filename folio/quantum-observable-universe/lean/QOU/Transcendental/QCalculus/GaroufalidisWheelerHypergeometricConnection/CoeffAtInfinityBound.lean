import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.PochInfNeZeroOf
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.BoundedOfTendsto
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.GenericDen1

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 6 of 61: `coeffAtInfinity_bound`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 coeffAtInfinity_bound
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

variable {ι : Type*} [Fintype ι] {q : ℂ} {a b : ι → ℂ}

/-- The coefficients at `t = ∞` are bounded. -/
theorem coeffAtInfinity_bound (G : Generic q a b) (j : ι) : ∃ C : ℝ, 0 ≤ C ∧ ∀ m, ‖coeffAtInfinity q a b j m‖ ≤ C := by
  have h : Tendsto (coeffAtInfinity q a b j) atTop (𝓝 ((∏ i, pochInf q (q * a j / b i)) / ∏ i, pochInf q (q * a j / a i))) :=
    (tendsto_finset_prod _ fun i _ => tendsto_cPoch G.q1 _).div (tendsto_finset_prod _ fun i _ => tendsto_cPoch G.q1 _)
      (prod_ne_zero_iff.2 fun i _ => pochInf_ne_zero_of G.q1 (G.den1 i j))
  obtain ⟨C, hC⟩ := bounded_of_tendsto h
  exact ⟨C, (norm_nonneg _).trans (hC 0), hC⟩

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
