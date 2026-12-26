/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowTermModel
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowModelSum

/-!
# The Kashaev window sum to order `1/N`

Stage 4 of the 4₁ `1/N` cut. With `ε = π/N`, `a = √3ε`, `d_k = k − 5N/6`, `A = N e^{N·Vol/2π}`,
and on a window `[k₀ − W, k₀ + W]` where each term satisfies the saddle expansion with error
`E_b(k) ≤ 1` and `|R₁ + R₂| ≤ 1`:

  `|∑_window g_k − A·√(π/a)·(1 + (11√3/108)ε)|
     ≤ A·( ∑_window e^{−a d_k²}·b_k + (window model error) )`,

where `b_k = 2e·E_b(k) + (2/9)|R₁+R₂|³ + |R₁||R₂| + R₂²/2` at `d_k` (`abs_kashaevProd_sub_model_term_le`)
and the window model error is the right side of `abs_window_model_sum_sub_le`. Since
`√(π/a) = 3^{−1/4}√N`, `A·√(π/a) = 3^{−1/4} N^{3/2} e^{N·Vol/2π}` is the leading term and
`(11√3/108)·π/N` is `ω₁/N`.

Archimedean step: T2 abs_window_kashaev_sub_oneOverN_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial MathlibExt _root_.MathlibExt

/-- The per-term error bracket at offset `d`. -/
noncomputable def fourOneTermErr (ε d Eb : ℝ) : ℝ :=
  Real.exp 1 * (2 * Eb) + 2 / 9 * |fourOneR1 ε d + fourOneR2 ε d| ^ 3
    + |fourOneR1 ε d| * |fourOneR2 ε d| + fourOneR2 ε d ^ 2 / 2

/-- The window model error of `abs_window_model_sum_sub_le`. -/
noncomputable def fourOneWindowModelErr (ε c : ℝ) (k₀ W : ℕ) : ℝ :=
  ((2 * W : ℕ) : ℝ)
      * gaussUnifConst (Real.sqrt 3 * ε) (gaussDIter (Real.sqrt 3 * ε) (fourOneModelPoly ε) 4)
      / 720
    + (gaussHalfConst (Real.sqrt 3 * ε) (fourOneModelPoly ε) / 2
        + gaussHalfConst (Real.sqrt 3 * ε)
            (gaussDIter (Real.sqrt 3 * ε) (fourOneModelPoly ε) 1) / 12)
      * (Real.exp (-(Real.sqrt 3 * ε) * (((k₀ - W : ℕ) : ℝ) - c) ^ 2 / 2)
        + Real.exp (-(Real.sqrt 3 * ε) * (((k₀ - W : ℕ) : ℝ) - c + (2 * W : ℕ)) ^ 2 / 2))
    + ∑ i ∈ Finset.range 7, |fourOneModelCoeff ε i|
        * gaussMomentErr (Real.sqrt 3 * ε) (((k₀ - W : ℕ) : ℝ) - c)
            (((k₀ - W : ℕ) : ℝ) - c + (2 * W : ℕ)) i

theorem abs_window_kashaev_sub_oneOverN_le {N k₀ W : ℕ} (hN : 4 ≤ N) (hW : W ≤ k₀)
    (hkN : k₀ + W < N)
    (hα : ((k₀ - W : ℕ) : ℝ) - 5 * N / 6 < 0)
    (hβ : 0 < ((k₀ - W : ℕ) : ℝ) - 5 * N / 6 + (2 * W : ℕ))
    (Eb : ℕ → ℝ)
    (hlog : ∀ k ∈ Finset.Icc (k₀ - W) (k₀ + W),
      |Real.log (kashaevProd N k)
        - ((N : ℝ) * VOL_4_1 / (2 * π) + Real.log N
            + saddleQuarticPoly N ((k : ℝ) * π / N - 5 * π / 6))| ≤ Eb k)
    (hEb : ∀ k ∈ Finset.Icc (k₀ - W) (k₀ + W), Eb k ≤ 1)
    (hR : ∀ k ∈ Finset.Icc (k₀ - W) (k₀ + W),
      |fourOneR1 (π / N) ((k : ℝ) - 5 * N / 6) + fourOneR2 (π / N) ((k : ℝ) - 5 * N / 6)| ≤ 1) :
    |(∑ k ∈ Finset.Icc (k₀ - W) (k₀ + W), kashaevProd N k)
        - (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))
          * (Real.sqrt (π / (Real.sqrt 3 * (π / N))) * (1 + 11 * Real.sqrt 3 / 108 * (π / N)))|
      ≤ (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))
        * ((∑ k ∈ Finset.Icc (k₀ - W) (k₀ + W),
              Real.exp (-(Real.sqrt 3 * (π / N)) * ((k : ℝ) - 5 * N / 6) ^ 2)
                * fourOneTermErr (π / N) ((k : ℝ) - 5 * N / 6) (Eb k))
          + fourOneWindowModelErr (π / N) (5 * N / 6) k₀ W) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hε : 0 < π / (N : ℝ) := div_pos hpi hNpos
  set A := (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π)) with hA
  have hApos : 0 < A := by positivity
  set g : ℕ → ℝ := fun k =>
    gaussPoly (Real.sqrt 3 * (π / N)) (fourOneModelPoly (π / N)) ((k : ℝ) - 5 * N / 6) with hg
  have hterm : ∀ k ∈ Finset.Icc (k₀ - W) (k₀ + W),
      |kashaevProd N k - A * g k|
        ≤ A * (Real.exp (-(Real.sqrt 3 * (π / N)) * ((k : ℝ) - 5 * N / 6) ^ 2)
            * fourOneTermErr (π / N) ((k : ℝ) - 5 * N / 6) (Eb k)) := by
    intro k hk
    have hkN' : k < N := by rw [Finset.mem_Icc] at hk; omega
    have h := abs_kashaevProd_sub_model_term_le hkN' hN (hlog k hk) (hEb k hk) (hR k hk)
    unfold fourOneTermErr
    rw [hA, hg]
    calc _ ≤ _ := h
      _ = _ := by ring
  have hsum := abs_window_model_sum_sub_le (c := 5 * N / 6) hε hW hα hβ
  have hsplit : (∑ k ∈ Finset.Icc (k₀ - W) (k₀ + W), kashaevProd N k)
        - A * (Real.sqrt (π / (Real.sqrt 3 * (π / N))) * (1 + 11 * Real.sqrt 3 / 108 * (π / N)))
      = (∑ k ∈ Finset.Icc (k₀ - W) (k₀ + W), (kashaevProd N k - A * g k))
        + A * ((∑ k ∈ Finset.Icc (k₀ - W) (k₀ + W), g k)
          - Real.sqrt (π / (Real.sqrt 3 * (π / N))) * (1 + 11 * Real.sqrt 3 / 108 * (π / N))) := by
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum]; ring
  rw [hsplit]
  refine (abs_add_le _ _).trans (le_trans (add_le_add ?_ ?_) (le_of_eq (mul_add _ _ _).symm))
  · refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum hterm
  · rw [abs_mul, abs_of_pos hApos]
    refine mul_le_mul_of_nonneg_left ?_ hApos.le
    unfold fourOneWindowModelErr
    exact hsum

end QOU.Knot.FigureEightVolume
