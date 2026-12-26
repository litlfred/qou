import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Defs

/-!
# `GaroufalidisWheelerConnection`, step 91 of 111: `pochInf_eq_zero`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 pochInf_eq_zero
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

/-- The zeros of `(y;q)_∞` are the points `q^{-n}`. -/
theorem pochInf_eq_zero (hq : ‖q‖ < 1) {y : ℂ} (h : pochInf q y = 0) : ∃ n : ℕ, y * q ^ n = 1 := by
  by_contra hc
  push_neg at hc
  have h1 : ∀ n : ℕ, pochInf q (y * q ^ n) = 0 := by
    intro n
    induction n with
    | zero => simpa using h
    | succ n ih =>
      rw [pochInf_shift hq] at ih
      rw [pow_succ, ← mul_assoc]
      exact (mul_eq_zero.1 ih).resolve_left (sub_ne_zero.2 (hc n).symm)
  have ht : Tendsto (fun n : ℕ => y * q ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).const_mul y
  obtain ⟨n, hn⟩ := (ht.norm.eventually (gt_mem_nhds (by simp : ‖(0:ℂ)‖ < 1))).exists
  exact pochInf_ne_zero hq hn (h1 n)

end QOU.QCalculus.GaroufalidisWheelerConnection
