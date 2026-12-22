import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.InvQPochStep
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ExistsInvBound
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TendstoInvQPoch

/-!
# `GaroufalidisWheelerConnection`, step 40 of 109: `durfee`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 durfee
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {q : ℂ}

/-- the Durfee rectangle identity -/
theorem durfee (hq : ‖q‖ < 1) (j : ℕ) :
    Summable (fun b => q ^ (b * (b + j)) * ((qPoch q b)⁻¹ * (qPoch q (b + j))⁻¹)) ∧
    ∑' b, q ^ (b * (b + j)) * ((qPoch q b)⁻¹ * (qPoch q (b + j))⁻¹) = (pochInf q q)⁻¹ := by
  obtain ⟨K, h1, hK⟩ := exists_inv_bound hq
  have hK0 : 0 ≤ K := by linarith
  set P : ℕ → ℂ := fun k => (qPoch q k)⁻¹ with hP
  have hst : ∀ k, (1 - q ^ (k + 1)) * P (k + 1) = P k := inv_qPoch_step hq
  have hle : ∀ n : ℕ, ‖q ^ n‖ ≤ 1 := fun n => by
    rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) hq.le
  have hbd : ∀ (n b a c : ℕ), b ≤ n → ‖q ^ n * (P a * P c)‖ ≤ ‖q‖ ^ b * (K * K) := by
    intro n b a c hn
    rw [norm_mul, norm_mul, norm_pow]
    exact mul_le_mul (pow_le_pow_of_le_one (norm_nonneg _) hq.le hn)
      (mul_le_mul (hK _) (hK _) (norm_nonneg _) hK0) (by positivity) (by positivity)
  have hg : Summable fun b : ℕ => ‖q‖ ^ b * (K * K) :=
    (summable_geometric_of_lt_one (norm_nonneg _) hq).mul_right _
  have hle2 : ∀ b j : ℕ, b ≤ b * (b + j) := fun b j => by rcases b with _ | b <;> nlinarith
  have hs : ∀ j, Summable fun b => q ^ (b * (b + j)) * (P b * P (b + j)) := fun j =>
    Summable.of_norm_bounded hg fun b => hbd _ _ _ _ (hle2 b j)
  have hs' : ∀ j, Summable fun b => q ^ (b * (b + j) + b) * (P b * P (b + j)) := fun j =>
    Summable.of_norm_bounded hg fun b => hbd _ _ _ _ (Nat.le_add_left _ _)
  set D : ℕ → ℂ := fun j => ∑' b, q ^ (b * (b + j)) * (P b * P (b + j)) with hD
  set D' : ℕ → ℂ := fun j => ∑' b, q ^ (b * (b + j) + b) * (P b * P (b + j)) with hD'
  have r1 : ∀ j, D j - D' j = q ^ (j + 1) * D' (j + 1) := by
    intro j
    simp only [hD, hD']
    rw [← (hs j).tsum_sub (hs' j), ((hs j).sub (hs' j)).tsum_eq_zero_add, ← tsum_mul_left]
    simp only [zero_mul, add_zero, sub_self, zero_add]
    refine tsum_congr fun b => ?_
    rw [show b + 1 + j = b + (j + 1) by ring, ← hst b]; ring
  have r2 : ∀ j, D' j = D (j + 1) - q ^ (j + 1) * D' (j + 1) := by
    intro j
    simp only [hD, hD']
    rw [← tsum_mul_left, ← (hs _).tsum_sub ((hs' _).mul_left _)]
    refine tsum_congr fun b => ?_
    rw [← hst (b + j), show b + j + 1 = b + (j + 1) by ring]; ring
  have r3 : ∀ j, D j = D 0 := fun j => by
    induction j with
    | zero => rfl
    | succ j ih => rw [← ih]; linear_combination -(r1 j) - r2 j
  have ht : Tendsto D atTop (𝓝 (pochInf q q)⁻¹) := by
    have h0 : (pochInf q q)⁻¹ = ∑' b : ℕ, if b = 0 then (pochInf q q)⁻¹ else 0 := by
      rw [tsum_ite_eq]
    rw [h0]
    refine tendsto_tsum_of_dominated_convergence hg (fun b => ?_)
      (Eventually.of_forall fun j b => hbd _ _ _ _ (hle2 b j))
    rcases b with _ | b
    · have := tendsto_inv_qPoch hq
      simpa [hP, qPoch] using this
    · simp only [Nat.add_eq_zero_iff, one_ne_zero, and_false, if_false]
      have hz : Tendsto (fun j : ℕ => ‖q‖ ^ j * (K * K)) atTop (𝓝 0) := by
        simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (norm_nonneg _) hq).mul_const (K * K)
      exact squeeze_zero_norm (fun j => hbd _ _ _ _ (by nlinarith)) hz
  refine ⟨hs j, ?_⟩
  have : D j = (pochInf q q)⁻¹ := by
    rw [r3 j]; exact tendsto_nhds_unique (tendsto_const_nhds.congr fun j => (r3 j).symm) ht
  exact this

end QOU.QCalculus.GaroufalidisWheelerConnection
