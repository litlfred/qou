import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff.QuadCoeffTendsto
import QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff

/-!
# `C1GevreyLinearCoeff`, step 11 of 11: `c1_linear_coeff_of_nonneg_init`

Split from `QOU.Transcendental.MathlibExt.C1GevreyLinearCoeff` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 c1_linear_coeff_of_nonneg_init
-/

namespace C1GevreyLinearCoeff

open Filter Topology Real

open QOU.Core.C1GevreyLinearCoeffAlgebra

variable {q : ℝ} {k : ℕ} {b : ℕ → ℝ}

/-- **C1 with `b₁ ≥ 0`, `b₀ + b₁ > 0`** (covers the three corpus branches): the linear
coefficient of `−log_q b_m − m²/4` is `B = (1 − log_q(q − q⁻¹))/2`. -/
theorem c1_linear_coeff_of_nonneg_init (hq : 1 < q) (hrec : IsC1Solution q 2 b)
    (h1 : 0 ≤ b 1) (h01 : 0 < b 0 + b 1) :
    Tendsto (fun m : ℕ => (-logb q (b m) - (m : ℝ) ^ 2 / 4) / m) atTop
      (𝓝 ((1 - logb q (q - q⁻¹)) / 2)) := by
  have hq0 : 0 < q := by linarith
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0.ne'
  have hd : (q - q⁻¹) * (q - q⁻¹)⁻¹ = 1 := mul_inv_cancel₀ (sub_inv_pos hq hqi).ne'
  have hpos := pos_of_nonneg_init (fun _ hn => qInt_pos hq hqi hd hn) (by norm_num) hrec h1 h01
  have hs := linear_coeff_tendsto hq (by norm_num) hpos hrec.shift
  -- shifted: (−L(m+2) − m²/4)/m → B + 2/2 ... rewrite to the unshifted sequence
  -- (−L(m+2) − (m+2)²/4)/(m+2) = [(−L(m+2) − m²/4)/m − (m+1)/m] · m/(m+2)
  have hB4 : linCoeff q (2 + 2) = (1 - logb q (q - q⁻¹)) / 2 + 1 := by
    unfold linCoeff; push_cast; ring
  rw [hB4] at hs
  have hfrac : Tendsto (fun m : ℕ => ((m : ℝ) + 1) / m) atTop (𝓝 1) := by
    have : Tendsto (fun m : ℕ => 1 + (m : ℝ)⁻¹) atTop (𝓝 (1 + 0)) :=
      tendsto_const_nhds.add (tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop)
    rw [add_zero] at this
    refine this.congr' ?_
    filter_upwards [eventually_ge_atTop 1] with m hm
    have : (m : ℝ) ≠ 0 := by have : (0 : ℝ) < m := by exact_mod_cast hm
                             exact this.ne'
    field_simp
  have hratio : Tendsto (fun m : ℕ => (m : ℝ) / ((m : ℝ) + 2)) atTop (𝓝 1) := by
    have : Tendsto (fun m : ℕ => 1 - 2 / ((m : ℝ) + 2)) atTop (𝓝 (1 - 0)) := by
      refine tendsto_const_nhds.sub ?_
      exact tendsto_const_nhds.div_atTop
        (tendsto_atTop_add_const_right _ 2 tendsto_natCast_atTop_atTop)
    rw [sub_zero] at this
    refine this.congr' ?_
    filter_upwards with m
    have : (m : ℝ) + 2 ≠ 0 := by positivity
    field_simp
    ring
  have hcomb := ((hs.sub hfrac).mul hratio)
  rw [show ((1 - logb q (q - q⁻¹)) / 2 + 1 - 1) * 1 = (1 - logb q (q - q⁻¹)) / 2 by ring]
    at hcomb
  -- hcomb is a statement about index m, value at m+2; transport along m ↦ m + 2
  refine (tendsto_add_atTop_iff_nat
    (f := fun m : ℕ => (-logb q (b m) - (m : ℝ) ^ 2 / 4) / m) 2).mp (hcomb.congr' ?_)
  · filter_upwards [eventually_ge_atTop 1] with m hm
    have hm0 : (m : ℝ) ≠ 0 := by
      have : (0 : ℝ) < m := by exact_mod_cast hm
      exact this.ne'
    have hm2 : (m : ℝ) + 2 ≠ 0 := by positivity
    push_cast
    field_simp
    ring

end C1GevreyLinearCoeff
