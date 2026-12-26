/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowModelSum
import QOU.Transcendental.BraidKnotOctonion.FourOneModelD4Bound
import QOU.Transcendental.MathlibExt.GaussPoly.AbsSumSubIntegralGaussPolyLeOf
import QOU.Transcendental.BraidKnotOctonion.FourOneHalfBound1

/-!
# The model window sum with the scaled fourth-derivative constant

`abs_window_model_sum_sub_le` with the Euler–Maclaurin constant replaced by
`∑_{i<7} |p_i| · s^{4−i} · gaussD4H i`, `s = (√3 ε)^{1/2}` (`abs_gaussPoly_fourOneModel_D4_le`), and
the endpoint constants by the term-by-term `fourOneM0`, `fourOneM1`.
Each term is `O(ε²)`, so the window Euler–Maclaurin error is `O(W ε²)`, which is what the
`K·N^{−3/2}(log N)^{5/2}` form of the 4₁ `1/N` cut needs.

Archimedean step: T3 abs_window_model_sum_sub_le_scaled
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

/-- The scaled fourth-derivative constant of the 4₁ model at `a = √3 ε`. -/
noncomputable def fourOneD4Const (ε : ℝ) : ℝ :=
  ∑ i ∈ Finset.range 7, |fourOneModelCoeff ε i|
    * (Real.sqrt (Real.sqrt 3 * ε) ^ 4 * (Real.sqrt (Real.sqrt 3 * ε) ^ i)⁻¹ * gaussD4H i)

theorem abs_window_model_sum_sub_le_scaled {ε c : ℝ} {k₀ W : ℕ} (hε : 0 < ε) (hW : W ≤ k₀)
    (hα : ((k₀ - W : ℕ) : ℝ) - c < 0) (hβ : 0 < ((k₀ - W : ℕ) : ℝ) - c + (2 * W : ℕ)) :
    |(∑ k ∈ Finset.Icc (k₀ - W) (k₀ + W),
          gaussPoly (Real.sqrt 3 * ε) (fourOneModelPoly ε) ((k : ℝ) - c))
        - Real.sqrt (π / (Real.sqrt 3 * ε)) * (1 + 11 * Real.sqrt 3 / 108 * ε)|
      ≤ ((2 * W : ℕ) : ℝ) * fourOneD4Const ε / 720
        + (fourOneM0 ε / 2 + fourOneM1 ε / 12)
          * (Real.exp (-(Real.sqrt 3 * ε) * (((k₀ - W : ℕ) : ℝ) - c) ^ 2 / 2)
            + Real.exp (-(Real.sqrt 3 * ε)
                * (((k₀ - W : ℕ) : ℝ) - c + (2 * W : ℕ)) ^ 2 / 2))
        + ∑ i ∈ Finset.range 7, |fourOneModelCoeff ε i|
            * gaussMomentErr (Real.sqrt 3 * ε) (((k₀ - W : ℕ) : ℝ) - c)
                (((k₀ - W : ℕ) : ℝ) - c + (2 * W : ℕ)) i := by
  have ha : 0 < Real.sqrt 3 * ε := mul_pos (Real.sqrt_pos.mpr (by norm_num)) hε
  have hs : 0 < Real.sqrt (Real.sqrt 3 * ε) := Real.sqrt_pos.mpr ha
  have hs2 : Real.sqrt (Real.sqrt 3 * ε) ^ 2 = Real.sqrt 3 * ε := Real.sq_sqrt ha.le
  have hM : ∀ x, |gaussPoly (Real.sqrt 3 * ε)
      (gaussDIter (Real.sqrt 3 * ε) (fourOneModelPoly ε) 4) x| ≤ fourOneD4Const ε := by
    intro x
    have := abs_gaussPoly_fourOneModel_D4_le hs ε x
    rw [hs2] at this
    exact this
  set α := ((k₀ - W : ℕ) : ℝ) - c with hαdef
  have hreidx : (∑ k ∈ Finset.Icc (k₀ - W) (k₀ + W),
        gaussPoly (Real.sqrt 3 * ε) (fourOneModelPoly ε) ((k : ℝ) - c))
      = ∑ j ∈ Finset.range (2 * W + 1),
          gaussPoly (Real.sqrt 3 * ε) (fourOneModelPoly ε) (α + (j : ℝ)) := by
    have hIcc : Finset.Icc (k₀ - W) (k₀ + W) = Finset.Ico (k₀ - W) (k₀ - W + (2 * W + 1)) := by
      ext j; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega
    rw [hIcc, Finset.sum_Ico_eq_sum_range]
    simp only [show k₀ - W + (2 * W + 1) - (k₀ - W) = 2 * W + 1 by omega]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [hαdef]; push_cast; ring_nf
  have hEM := abs_sum_sub_integral_gaussPoly_le_of (fourOneModelPoly ε) α (2 * W) hM
    (abs_gaussPoly_fourOneModel_le hε) (abs_gaussPoly_fourOneModel_D1_le hε)
  have hW' := abs_window_fourOneModel_sub_le hε hα hβ
  rw [hreidx]
  calc _ = |((∑ j ∈ Finset.range (2 * W + 1),
          gaussPoly (Real.sqrt 3 * ε) (fourOneModelPoly ε) (α + (j : ℝ)))
          - ∫ x in α..(α + ((2 * W : ℕ) : ℝ)),
              gaussPoly (Real.sqrt 3 * ε) (fourOneModelPoly ε) x)
        + ((∫ x in α..(α + ((2 * W : ℕ) : ℝ)),
              gaussPoly (Real.sqrt 3 * ε) (fourOneModelPoly ε) x)
          - Real.sqrt (π / (Real.sqrt 3 * ε)) * (1 + 11 * Real.sqrt 3 / 108 * ε))| := by
        ring_nf
    _ ≤ _ := (abs_add_le _ _).trans (add_le_add hEM hW')

end QOU.Knot.FigureEightVolume
