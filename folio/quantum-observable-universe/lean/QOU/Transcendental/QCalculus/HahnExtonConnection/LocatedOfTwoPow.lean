/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.Core.ComplexGeometricMajorantLocatedCut

/-!
# `HahnExtonConnection`: `convergesTo_of_summable_two_pow`

If `∑ 2^n F n` converges then its terms are bounded by some `C`, so `‖F n‖ ≤ C / 2^n`, and the
partial sums of `∑ F n` are within `2C / 2^n` of the sum. The real and imaginary parts are then
located cuts with a geometric rate (owner ruling 2026-11-30).

Archimedean step: T2 `convergesTo_of_summable_two_pow`
-/

set_option autoImplicit false

namespace QOU.HahnExtonConnection

open Finset QOU.Core.CutLimit

theorem convergesTo_of_summable_two_pow {F : ℕ → ℂ} (h : Summable fun n => (2 : ℂ) ^ n * F n) :
    ConvergesTo (fun n => (∑ k ∈ range n, F k).re) (∑' k, F k).re ∧
      ConvergesTo (fun n => (∑ k ∈ range n, F k).im) (∑' k, F k).im := by
  obtain ⟨C, hC⟩ := h.tendsto_atTop_zero.norm.bddAbove_range
  have hb : ∀ n, ‖F n‖ ≤ C * (1 / 2 : ℝ) ^ n := fun n => by
    have h2 : ‖(2 : ℂ) ^ n * F n‖ ≤ C := hC ⟨n, rfl⟩
    rw [norm_mul, norm_pow, Complex.norm_two] at h2
    rw [one_div, inv_pow, ← div_eq_mul_inv, le_div_iff₀ (by positivity), mul_comm]
    exact h2
  have := QOU.Transcendental.ComplexGeometricMajorantLocatedCut.convergesTo_re_im_tsum_of_geometric_majorant
    (by norm_num) (by norm_num) hb
  exact ⟨this.1, this.2.1⟩

end QOU.HahnExtonConnection
