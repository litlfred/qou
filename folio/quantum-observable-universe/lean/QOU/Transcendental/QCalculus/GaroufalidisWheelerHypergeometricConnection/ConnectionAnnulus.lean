import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.InfinitePartialFractions
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronConst
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.ShearProd
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.PochInfVanish

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 42 of 61: `connection_annulus`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 connection_annulus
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

/-- the connection formula on the annulus where the Kronecker series converges -/
theorem connection_annulus (G : Generic q a b) (hl : ∀ i (s : ℤ), 1 - a i * q ^ s ≠ 0)
    (hb : ∀ i (n : ℕ), 1 - b i * q ^ n ≠ 0) {j0 : ι} (h0 : b j0 = q) {t : ℂ} (h1 : ‖q‖ < ‖t‖) (h2 : ‖t‖ < 1)
    (hρ : ‖∏ i, b i / a i‖ < ‖t‖) :
    (∏ i, pochInf q (b i) / pochInf q (a i)) * seriesAtZero q a b t * jacobiTheta t q =
      ∑ j, residueConst q a b j * (-(pochInf q q) ^ 3 / jacobiTheta (a j) q) * jacobiTheta (a j * t) q *
        seriesAtInfinity q a b j ((∏ i, b i / a i) / t) := by
  have hq0 := G.q0; have hq := G.q1
  have ht : t ≠ 0 := norm_pos_iff.1 ((norm_nonneg _).trans_lt h1)
  set ρ := ∏ i, b i / a i with hρd
  set c : ℤ → ℂ := fun k => ∏ i, pochInf q (b i * q ^ k) / pochInf q (a i * q ^ k) with hc
  have hu : ∀ j, Summable fun m : ℕ => ‖coeffAtInfinity q a b j m * (ρ / t) ^ m‖ := by
    intro j
    obtain ⟨C, hC0, hC⟩ := coeffAtInfinity_bound G j
    have hr : ‖ρ / t‖ < 1 := by rw [norm_div, div_lt_one (norm_pos_iff.2 ht)]; exact hρ
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun m => ?_)
      ((summable_geometric_of_lt_one (norm_nonneg _) hr).mul_left C)
    rw [norm_mul, norm_pow]; exact mul_le_mul_of_nonneg_right (hC m) (by positivity)
  have hv : ∀ j, Summable fun s : ℤ => ‖t ^ s * (1 - a j * q ^ s)⁻¹‖ := fun j =>
    kron_summable hq0 hq (G.a0 j) (hl j) h1 h2
  have e1 : ∀ k : ℤ, c k * t ^ k = ∑ j, residueConst q a b j *
      ∑' m : ℕ, coeffAtInfinity q a b j m * (ρ / t) ^ m * (t ^ (k + m) * (1 - a j * q ^ (k + m))⁻¹) := by
    intro k
    have hx : ∀ i (m : ℕ), 1 - a i * q ^ m * q ^ k ≠ 0 := by
      intro i m; have := hl i (m + k); rwa [zpow_add₀ hq0, zpow_natCast, ← mul_assoc] at this
    rw [hc]
    beta_reduce
    rw [infinite_partialFractions G (hρ.trans h2) hx, sum_mul]
    refine sum_congr rfl fun j _ => ?_
    rw [← tsum_mul_right, ← tsum_mul_left]
    refine tsum_congr fun m => ?_
    have t1 : t ^ (k + m) = t ^ k * t ^ m := by rw [zpow_add₀ ht, zpow_natCast]
    have q1 : a j * q ^ (k + (m : ℤ)) = a j * q ^ m * q ^ k := by rw [zpow_add₀ hq0, zpow_natCast]; ring
    have := div_mul_cancel₀ (ρ ^ m) (pow_ne_zero m ht)
    rw [t1, q1, div_pow, div_eq_mul_inv]
    linear_combination -(coeffAtInfinity q a b j m * residueConst q a b j * (1 - a j * q ^ m * q ^ k)⁻¹ * t ^ k) * this
  have e2 : ∑' k : ℤ, c k * t ^ k = ∑ j, residueConst q a b j * (seriesAtInfinity q a b j (ρ / t) *
      ∑' s : ℤ, t ^ s * (1 - a j * q ^ s)⁻¹) := by
    rw [tsum_congr e1, Summable.tsum_finsetSum fun j _ => (shear_prod (hu j) (hv j)).1.mul_left _]
    refine sum_congr rfl fun j _ => ?_
    rw [tsum_mul_left, (shear_prod (hu j) (hv j)).2]; rfl
  have hs : Summable fun k : ℤ => c k * t ^ k := by
    refine (summable_sum fun j (_ : j ∈ univ) => (shear_prod (hu j) (hv j)).1.mul_left (residueConst q a b j)).congr fun k => ?_
    exact (e1 k).symm
  have e3 : ∑' k : ℤ, c k * t ^ k = (∏ i, pochInf q (b i) / pochInf q (a i)) * seriesAtZero q a b t := by
    rw [tsum_of_nat_of_neg_add_one (f := fun k : ℤ => c k * t ^ k) (hs.comp_injective Nat.cast_injective)
      (hs.comp_injective (i := fun n : ℕ => -((n : ℤ) + 1)) fun a b h => by simpa using h)]
    have z : ∀ n : ℕ, c (-((n : ℤ) + 1)) * t ^ (-((n : ℤ) + 1)) = 0 := by
      intro n
      rw [hc]; beta_reduce
      rw [prod_eq_zero (mem_univ j0) (by rw [h0, pochInf_vanish hq0 hq, zero_div]), zero_mul]
    rw [tsum_congr z, tsum_zero, add_zero, seriesAtZero, ← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [hc]; beta_reduce
    rw [zpow_natCast, zpow_natCast, ← mul_assoc]
    congr 1
    rw [← prod_div_distrib, ← prod_mul_distrib]
    refine prod_congr rfl fun i _ => ?_
    have n1 : cPoch q (b i) k ≠ 0 := cPoch_ne_zero (hb i) k
    have n2 : ∀ n : ℕ, 1 - a i * q ^ n ≠ 0 := fun n => by simpa using hl i n
    have n3 : cPoch q (a i) k ≠ 0 := cPoch_ne_zero n2 k
    have n4 := pochInf_ne_zero_of hq n2
    rw [pochInf_split hq (b i) k, pochInf_split hq (a i) k] at *
    have n5 := right_ne_zero_of_mul n4
    rw [div_mul_div_comm, div_eq_div_iff n5 (mul_ne_zero n4 n1)]; ring
  rw [← e3, e2, sum_mul]
  refine sum_congr rfl fun j _ => ?_
  have k1 := kron_theta hq0 hq (G.a0 j) (hl j) h1 h2
  have k2 := kron_const hq0 hq (G.a0 j) (hl j)
  have hth : jacobiTheta (a j) q ≠ 0 := fun h => by
    obtain ⟨n, hn⟩ := theta_zero hq0 hq (G.a0 j) h
    apply hl j (-n); rw [hn, ← zpow_add₀ hq0, add_neg_cancel, zpow_zero, sub_self]
  rw [← k2, mul_div_cancel_right₀ _ hth]
  linear_combination residueConst q a b j * seriesAtInfinity q a b j (ρ / t) * k1

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
