/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.Normed.Group.Tannery
import QOU.Transcendental.QCalculus.HahnExtonConnection.URec

/-!
# `HahnExtonConnection`, step 8 of 21: `tendsto_family`

One step of the proof of Morita's connection formula for the Hahn–Exton `q`-Bessel function. The
overview is in `QOU.Transcendental.QCalculus.HahnExtonConnection`.

Archimedean step: T2 `tendsto_family`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset Filter Topology QOU.Core.QPochhammerThetaTerm QOU.Core.QPochhammerPartialFractions
open QOU.Core.HahnExtonExponents MathlibExt.QPochhammerTheta

variable {p c : ℂ}

/-- `1 / ((p; p)_∞ (c⁻¹; p)_∞)`. -/
noncomputable def K (p c : ℂ) : ℂ := (qPochInf p p * qPochInf c⁻¹ p)⁻¹

theorem tendsto_family (hp : p ≠ 0) (hp1 : ‖p‖ < 1) (hc : c ≠ 0) (hcp : Generic p p⁻¹ c c⁻¹) {y : ℂ}
    (hy : y ≠ 0) :
    Tendsto (fun N => ∑ k ∈ range N, y ^ k * WN p c c⁻¹ N k) atTop (𝓝 (K p c * U p c y)) := by
  obtain ⟨C₁, h₁, H₁⟩ := exists_inv_bound hp1 (hcp.pow)
  obtain ⟨C₂, h₂, H₂⟩ := exists_inv_bound hp1 (hcp.right)
  have hf : ∀ N, ∑ k ∈ range N, y ^ k * WN p c c⁻¹ N k =
      ∑' k, if k < N then y ^ k * WN p c c⁻¹ N k else 0 := fun N => by
    rw [tsum_eq_sum (s := range N) fun k hk => if_neg (by simpa using hk)]
    exact sum_congr rfl fun k hk => (if_pos (mem_range.mp hk)).symm
  rw [U, ← tsum_mul_left]
  simp only [hf]
  refine tendsto_tsum_of_dominated_convergence
    ((summable_W hp hp1 hc hcp hy).mul_left (C₁ * C₂)) (fun k => ?_)
    (Eventually.of_forall fun N k => ?_)
  · have l1 := (tendsto_poch hp1 p).comp (tendsto_sub_atTop_nat (1 + k))
    have l2 := (tendsto_poch hp1 c⁻¹).comp (tendsto_sub_atTop_nat k)
    have l := ((l1.mul l2).inv₀ (mul_ne_zero (pochInf_ne_zero hp1 (hcp.pow))
      (pochInf_ne_zero hp1 (hcp.right)))).mul_const (W p c k * y ^ k)
    refine l.congr' ?_
    filter_upwards [eventually_gt_atTop k] with N hN
    rw [if_pos hN, WN, Function.comp_apply, Function.comp_apply, Nat.sub_sub, Ring.inverse_eq_inv]
    ring
  · split_ifs with h
    · rw [WN, Ring.inverse_eq_inv, mul_inv]
      calc ‖y ^ k * (W p c k * ((qPochFinRing p p (N - 1 - k))⁻¹ *
            (qPochFinRing c⁻¹ p (N - k))⁻¹))‖ =
            ‖(qPochFinRing p p (N - 1 - k))⁻¹‖ * ‖(qPochFinRing c⁻¹ p (N - k))⁻¹‖ *
              ‖W p c k * y ^ k‖ := by simp only [norm_mul]; ring
        _ ≤ _ := mul_le_mul_of_nonneg_right
              (mul_le_mul (H₁ _) (H₂ _) (norm_nonneg _) h₁) (norm_nonneg _)
    · rw [norm_zero]; positivity

end QOU.HahnExtonConnection
