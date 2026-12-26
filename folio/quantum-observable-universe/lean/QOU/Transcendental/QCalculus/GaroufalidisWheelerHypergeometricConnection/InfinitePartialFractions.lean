import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.CoeffAtInfinityBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.InvOneSubBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ResidueFinTendsto

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 9 of 61: `infinite_partialFractions`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 infinite_partialFractions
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

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {q : ℂ} {a b : ι → ℂ}

/-- **Partial fractions of the infinite quotient.** -/
theorem infinite_partialFractions (G : Generic q a b) (hρ : ‖∏ i, b i / a i‖ < 1) {x : ℂ}
    (hx : ∀ i (m : ℕ), 1 - a i * q ^ m * x ≠ 0) :
    ∏ i, pochInf q (b i * x) / pochInf q (a i * x) =
      ∑ j, ∑' m : ℕ, (∏ i, b i / a i) ^ m * coeffAtInfinity q a b j m * residueConst q a b j / (1 - a j * q ^ m * x) := by
  have hL : Tendsto (fun N => ∏ i, cPoch q (b i * x) N / cPoch q (a i * x) N) atTop
      (𝓝 (∏ i, pochInf q (b i * x) / pochInf q (a i * x))) :=
    tendsto_finset_prod _ fun i _ => (tendsto_cPoch G.q1 _).div (tendsto_cPoch G.q1 _)
      (pochInf_ne_zero_of G.q1 fun n => by have := hx i n; rwa [mul_right_comm] at this)
  refine tendsto_nhds_unique hL ?_
  have e : (fun N => ∏ i, cPoch q (b i * x) N / cPoch q (a i * x) N) = fun N => (∏ i, b i / a i) ^ N +
      ∑ j, ∑' m : ℕ, if m < N then (∏ i, b i / a i) ^ m * coeffAtInfinity q a b j m * residueFin q a b j (N - m) /
        (1 - a j * q ^ m * x) else 0 := by
    funext N
    rw [finite_partialFractions G.q0 a b G.a0 G.b0 G.inj N hx]
    congr 1
    refine sum_congr rfl fun j _ => ?_
    rw [tsum_eq_sum (s := range N) (fun m hm => if_neg (fun h => hm (mem_range.2 h)))]
    exact sum_congr rfl fun m hm => by rw [if_pos (mem_range.1 hm)]; rfl
  rw [e, ← zero_add (∑ j, _)]
  refine (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hρ).add (tendsto_finset_sum _ fun j _ => ?_)
  obtain ⟨C1, h1, hC1⟩ := coeffAtInfinity_bound G j
  obtain ⟨C2, hC2⟩ := bounded_of_tendsto (residueFin_tendsto G j)
  have h2 : 0 ≤ C2 := (norm_nonneg _).trans (hC2 0)
  obtain ⟨C3, h3, hC3⟩ := inv_one_sub_bound (hq := G.q1) (a j) x (hx j)
  refine tendsto_tsum_of_dominated_convergence (bound := fun m => ‖∏ i, b i / a i‖ ^ m * C1 * C2 * C3)
    ((((summable_geometric_of_lt_one (norm_nonneg _) hρ).mul_right C1).mul_right C2).mul_right C3) ?_ ?_
  · intro m
    have h : Tendsto (fun N => (∏ i, b i / a i) ^ m * coeffAtInfinity q a b j m * residueFin q a b j (N - m) /
        (1 - a j * q ^ m * x)) atTop (𝓝 ((∏ i, b i / a i) ^ m * coeffAtInfinity q a b j m * residueConst q a b j /
        (1 - a j * q ^ m * x))) :=
      (((residueFin_tendsto G j).comp (tendsto_sub_atTop_nat m)).const_mul _).div_const _
    refine h.congr' ?_
    filter_upwards [eventually_gt_atTop m] with N hN
    rw [if_pos hN]
  · refine Eventually.of_forall fun N m => ?_
    split_ifs
    · rw [div_eq_mul_inv, norm_mul, norm_mul, norm_mul, norm_pow]
      exact mul_le_mul (mul_le_mul (mul_le_mul_of_nonneg_left (hC1 m) (by positivity)) (hC2 _)
        (norm_nonneg _) (by positivity)) (hC3 m) (norm_nonneg _) (by positivity)
    · rw [norm_zero]; positivity

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
