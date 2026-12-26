import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SeqEqZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesDifferentiable
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesZero
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.DurfeeSumRec
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.DurfeeSumTendsto

/-!
# `GaroufalidisWheelerConnection`, step 57 of 111: `kernelSeries_pow`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 kernelSeries_pow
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

variable {r : ℂ}

/-- the values of `kernelSeries` at the even powers of `r` -/
theorem kernelSeries_pow (hr0 : r ≠ 0) (hr : ‖r‖ < 1) (n : ℤ) :
    kernelSeries r (r ^ (2 * n)) = pochInf (r ^ 2) (r ^ 2) * pochInf (r ^ 4) (r ^ (4 * n + 2)) * durfeeSum r n := by
  have hq := norm_pow_four_lt hr
  have hρ := norm_nonneg r
  set κ := pochInf (r ^ 2) (r ^ 2)
  set w : ℤ → ℂ := fun n => kernelSeries r (r ^ (2 * n)) - κ * pochInf (r ^ 4) (r ^ (4 * n + 2)) * durfeeSum r n with hw
  have hrec : ∀ n : ℤ, w n = (1 - r ^ (4 * n + 6)) * w (n + 2) - 2 * r ^ (2 * n + 2) * w (n + 1) := by
    intro n
    have h := kernelSeries_eq hr0 hr (r ^ (2 * n))
    have hA := durfeeSum_rec hr0 hr n
    have p1 := pochInf_shift hq (r ^ (4 * n + 2))
    have p2 := pochInf_shift hq (r ^ (4 * n + 6))
    have z4 : ∀ a : ℤ, r ^ a * r ^ (4 : ℕ) = r ^ (a + 4) := fun a => by
      rw [← zpow_natCast r 4, ← zpow_add₀ hr0]; rfl
    have z4' : ∀ a : ℤ, r ^ (4 : ℕ) * r ^ a = r ^ (a + 4) := fun a => by rw [mul_comm, z4]
    have z2 : ∀ a : ℤ, r ^ (2 : ℕ) * r ^ a = r ^ (a + 2) := fun a => by
      rw [← zpow_natCast r 2, ← zpow_add₀ hr0, add_comm]; rfl
    have z6 : r ^ (6 : ℕ) * (r ^ (2 * n)) ^ 2 = r ^ (4 * n + 6) := by
      rw [← zpow_natCast r 6, ← zpow_natCast (r ^ (2 * n)) 2, ← zpow_mul, ← zpow_add₀ hr0]
      congr 1; push_cast; ring
    rw [z4, show 4 * n + 2 + 4 = 4 * n + 6 by ring] at p1
    rw [z4, show 4 * n + 6 + 4 = 4 * (n + 2) + 2 by ring] at p2
    rw [z6, z4', z2, show 2 * n + 4 = 2 * (n + 2) by ring, show 2 * n + 2 = 2 * (n + 1) by ring,
      mul_assoc 2 (r ^ 2), z2, show 2 * n + 2 = 2 * (n + 1) by ring] at h
    simp only [hw]
    rw [show 4 * (n + 1) + 2 = 4 * n + 6 by ring]
    rw [show 2 * n + 2 = 2 * (n + 1) by ring] at hA ⊢
    linear_combination h - κ * durfeeSum r n * p1 - κ * pochInf (r ^ 4) (r ^ (4 * n + 6)) * hA -
      κ * durfeeSum r (n + 2) * p2
  have hN : Tendsto (fun n : ℕ => r ^ (2 * (n : ℤ))) atTop (𝓝 0) := by
    have : Tendsto (fun n : ℕ => (r ^ 2) ^ n) atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_norm_lt_one (norm_sq_lt hr)
    refine this.congr fun n => ?_
    rw [← pow_mul, ← zpow_natCast]; push_cast; rfl
  have hpos : ∀ n : ℕ, w n = 0 := by
    refine seq_eq_zero (α := fun n => -2 * r ^ (2 * (n : ℤ) + 2)) (β := fun n => 1 - r ^ (4 * (n : ℤ) + 6))
      (ε := fun n => 3 * (‖r‖ ^ 2) ^ n)
      ((summable_geometric_of_lt_one (by positivity) (pow_lt_one₀ hρ hr (by norm_num))).mul_left 3)
      (fun n => ?_) (fun n => ?_) ?_ (fun n => by positivity)
    · have := hrec n; push_cast; rw [this]; ring
    · have b : ∀ m : ℕ, 2 * n ≤ m → ‖r ^ (m : ℤ)‖ ≤ (‖r‖ ^ 2) ^ n := fun m hm => by
        rw [zpow_natCast, norm_pow, ← pow_mul]; exact pow_le_pow_of_le_one hρ hr.le hm
      have b1 := b (2 * n + 2) (by omega); have b2 := b (4 * n + 6) (by omega)
      push_cast at b1 b2
      have a4 := norm_sub_le (1 : ℂ) (r ^ (4 * (n : ℤ) + 6))
      rw [norm_one] at a4
      try dsimp only
      rw [norm_mul, norm_neg, Complex.norm_ofNat]
      linarith
    · have t1 : Tendsto (fun n : ℕ => kernelSeries r (r ^ (2 * (n : ℤ)))) atTop (𝓝 1) := by
        rw [← kernelSeries_zero (r := r)]; exact ((kernelSeries_differentiable hr0 hr).continuous.tendsto 0).comp hN
      have t2 : Tendsto (fun n : ℕ => pochInf (r ^ 4) (r ^ (4 * (n : ℤ) + 2))) atTop (𝓝 1) := by
        have h0 : pochInf (r ^ 4) 0 = 1 := by simp [pochInf]
        rw [← h0]
        refine ((MathlibExt.QGamma.differentiable_pochInf hq).continuous.tendsto 0).comp ?_
        have : Tendsto (fun n : ℕ => r ^ 2 * (r ^ (2 * (n : ℤ))) ^ 2) atTop (𝓝 0) := by
          simpa using (hN.pow 2).const_mul (r ^ 2)
        refine this.congr fun n => ?_
        rw [← zpow_natCast r 2, ← zpow_natCast (r ^ (2 * (n : ℤ))) 2, ← zpow_mul, ← zpow_add₀ hr0]
        congr 1; push_cast; ring
      have := t1.sub (t2.mul (durfeeSum_tendsto hr0 hr))
      rw [mul_one, sub_self] at this
      refine this.congr fun n => ?_
      simp only [hw]; ring
  have hall : ∀ n : ℕ, w (-n) = 0 ∧ w (-n + 1) = 0 := by
    intro n
    induction n with
    | zero => exact ⟨by simpa using hpos 0, by simpa using hpos 1⟩
    | succ n ih =>
      have h := hrec (-(n + 1 : ℕ))
      have e1 : (-((n + 1 : ℕ) : ℤ)) + 1 = -n := by push_cast; ring
      have e2 : (-((n + 1 : ℕ) : ℤ)) + 2 = -n + 1 := by push_cast; ring
      rw [e1, e2, ih.1, ih.2] at h
      rw [e1]
      exact ⟨by simpa using h, ih.1⟩
  have : w n = 0 := by
    rcases Int.eq_nat_or_neg n with ⟨m, rfl | rfl⟩
    · exact hpos m
    · exact (hall m).1
  exact sub_eq_zero.1 this

end QOU.QCalculus.GaroufalidisWheelerConnection
