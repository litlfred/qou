/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.AbsWindowGaussPolySubLe

/-!
# The 4₁ second-order model polynomial and its Gaussian integral

Stage 4 of the 4₁ `1/N` cut. About the exact saddle, `log g_k − (N·Vol/2π + log N)` is
`−a d² + R₁(d) + R₂(d)` with `ε = π/N`, `a = √3ε`, `d = k − 5N/6`, and

  `R₁ = −√3εd − (4/3)ε²d³`              (size `ε^{1/2}` on the Gaussian scale `d ~ ε^{−1/2}`),
  `R₂ = −(2√3/3)ε³d⁴ − 2ε²d² − (√3/6)ε`  (size `ε`).

To order `ε`, `e^{R₁+R₂} ≈ 1 + R₁ + R₂ + R₁²/2 =: p(d)`, a degree-6 polynomial
(`fourOneModelPoly`). Its whole-line Gaussian integral is exactly

  `∫_ℝ p(d) e^{−a d²} dd = √(π/a) · (1 + (11√3/108)·ε)`,

which is `oneOverNCoeff = 11/108·√3` of `Core/FourOneOneOverNModel` (the `1/N` coefficient
`ω₁ = 11√3/108·π`). The window version carries the explicit endpoint error of
`abs_window_gaussPoly_sub_le`.

Archimedean step: T3 abs_window_fourOneModel_sub_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

/-- Coefficients of `1 + R₁ + R₂ + R₁²/2` in `d`. -/
noncomputable def fourOneModelCoeff (ε : ℝ) : ℕ → ℝ
  | 0 => 1 - Real.sqrt 3 / 6 * ε
  | 1 => -(Real.sqrt 3 * ε)
  | 2 => -(ε ^ 2 / 2)
  | 3 => -(4 / 3 * ε ^ 2)
  | 4 => 2 * Real.sqrt 3 / 3 * ε ^ 3
  | 6 => 8 / 9 * ε ^ 4
  | _ => 0

/-- The model polynomial `1 + R₁ + R₂ + R₁²/2`. -/
noncomputable def fourOneModelPoly (ε : ℝ) : ℝ[X] :=
  ∑ i ∈ Finset.range 7, C (fourOneModelCoeff ε i) * X ^ i

theorem abs_window_fourOneModel_sub_le {ε α β : ℝ} (hε : 0 < ε) (hα : α < 0) (hβ : 0 < β) :
    |(∫ x in α..β, gaussPoly (Real.sqrt 3 * ε) (fourOneModelPoly ε) x)
        - Real.sqrt (π / (Real.sqrt 3 * ε)) * (1 + 11 * Real.sqrt 3 / 108 * ε)|
      ≤ ∑ i ∈ Finset.range 7,
          |fourOneModelCoeff ε i| * gaussMomentErr (Real.sqrt 3 * ε) α β i := by
  have h3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have ha : 0 < Real.sqrt 3 * ε := mul_pos h3 hε
  have hcoeff : ∀ n, (fourOneModelPoly ε).coeff n
      = if n < 7 then fourOneModelCoeff ε n else 0 := by
    intro n
    unfold fourOneModelPoly
    rw [finset_sum_coeff]
    simp only [coeff_C_mul_X_pow]
    rw [Finset.sum_ite_eq]
    simp [Finset.mem_range]
  have hdeg : (fourOneModelPoly ε).natDegree < 7 := by
    have : (fourOneModelPoly ε).natDegree ≤ 6 := by
      rw [natDegree_le_iff_coeff_eq_zero]
      intro n hn
      rw [hcoeff, if_neg (by omega)]
    omega
  have hsub : ∀ f : ℕ → ℝ → ℝ, (∀ i, f i 0 = 0) →
      ∑ i ∈ Finset.range ((fourOneModelPoly ε).natDegree + 1),
          f i ((fourOneModelPoly ε).coeff i)
        = ∑ i ∈ Finset.range 7, f i (fourOneModelCoeff ε i) := by
    intro f hf
    rw [Finset.sum_subset (Finset.range_mono (by omega : (fourOneModelPoly ε).natDegree + 1 ≤ 7))]
    · refine Finset.sum_congr rfl fun i hi => ?_
      rw [hcoeff, if_pos (Finset.mem_range.mp hi)]
    · intro i _ hi
      rw [Finset.mem_range, not_lt] at hi
      rw [coeff_eq_zero_of_natDegree_lt (by omega), hf]
  have hgen := abs_window_gaussPoly_sub_le ha hα hβ (fourOneModelPoly ε)
  rw [hsub (fun i c => c * gaussMomentLine (Real.sqrt 3 * ε) i) (fun i => zero_mul _),
    hsub (fun i c => |c| * gaussMomentErr (Real.sqrt 3 * ε) α β i)
      (fun i => by simp)] at hgen
  have hline : ∑ i ∈ Finset.range 7,
        fourOneModelCoeff ε i * gaussMomentLine (Real.sqrt 3 * ε) i
      = Real.sqrt (π / (Real.sqrt 3 * ε)) * (1 + 11 * Real.sqrt 3 / 108 * ε) := by
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, fourOneModelCoeff,
      gaussMomentLine]
    have h33 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    field_simp
    ring_nf
    have h34 : Real.sqrt 3 ^ 4 = 9 := by
      rw [show Real.sqrt 3 ^ 4 = (Real.sqrt 3 ^ 2) ^ 2 by ring, h33]; norm_num
    rw [h34]
    ring_nf
    rw [h33]
    ring
  rw [hline] at hgen
  exact hgen

end QOU.Knot.FigureEightVolume
