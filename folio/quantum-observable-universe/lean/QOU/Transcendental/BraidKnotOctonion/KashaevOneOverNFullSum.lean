/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowOneOverN
import QOU.Transcendental.BraidKnotOctonion.KashaevBelowSharp
import QOU.Transcendental.BraidKnotOctonion.KashaevFullSum

/-!
# The whole Kashaev sum to order `1/N`

Stage 4 of the 4₁ `1/N` cut. `kashaev_split` cuts `range N` into the region below `w`, the left
tail `[w, k* − W)`, the window `[k* − W, k* + W]` and the right tail, with `k* = ⌊5N/6⌋`. The
window is `abs_window_kashaev_sub_oneOverN_le`; the left and right tails are
`sum_kashaevProd_left_beyond_le`, `sum_kashaevProd_right_beyond_le`; the region below `w` is
`sum_kashaevProd_below_le_sharp`. The peak `g_{k*}` that the tail bounds are relative to is at
most `A·e²` (from the same saddle expansion at `k*`, which lies in the window), with
`A = N e^{N·Vol/2π}`. So, with `L = A·√(π/a)·(1 + (11√3/108)·π/N)`:

  `|⟨4₁⟩_N − L| ≤ A·(window error) + w·(1 + A e² e^{−πD(D−1)/(√3N)})
                   + N·A e² (e^{−π(W+1)W/(√3N)} + e^{−√3π(W+1)W/N})`,  `D = k* − w`.

Archimedean step: T2 abs_kashaev_sub_oneOverN_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

theorem abs_kashaev_sub_oneOverN_le {N W w : ℕ} (hN : 6 ≤ N) (hW : W ≤ 5 * N / 6)
    (hWN : 5 * N / 6 + W + 1 ≤ N) (hw2 : 2 * N ≤ 3 * w) (hwW : w ≤ 5 * N / 6 - W)
    (hα : ((5 * N / 6 - W : ℕ) : ℝ) - 5 * N / 6 < 0)
    (hβ : 0 < ((5 * N / 6 - W : ℕ) : ℝ) - 5 * N / 6 + (2 * W : ℕ))
    (Eb : ℕ → ℝ)
    (hlog : ∀ k ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W),
      |Real.log (kashaevProd N k)
        - ((N : ℝ) * VOL_4_1 / (2 * π) + Real.log N
            + saddleQuarticPoly N ((k : ℝ) * π / N - 5 * π / 6))| ≤ Eb k)
    (hEb : ∀ k ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W), Eb k ≤ 1)
    (hR : ∀ k ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W),
      |fourOneR1 (π / N) ((k : ℝ) - 5 * N / 6) + fourOneR2 (π / N) ((k : ℝ) - 5 * N / 6)| ≤ 1) :
    |kashaev N
        - (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))
          * (Real.sqrt (π / (Real.sqrt 3 * (π / N))) * (1 + 11 * Real.sqrt 3 / 108 * (π / N)))|
      ≤ (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))
          * ((∑ k ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W),
                Real.exp (-(Real.sqrt 3 * (π / N)) * ((k : ℝ) - 5 * N / 6) ^ 2)
                  * fourOneTermErr (π / N) ((k : ℝ) - 5 * N / 6) (Eb k))
            + fourOneWindowModelErr (π / N) (5 * N / 6) (5 * N / 6) W)
        + (w : ℝ) * (1 + (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π)) * Real.exp 2
            * Real.exp (-(π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)
                / (Real.sqrt 3 * (N : ℝ)))))
        + (N : ℝ) * ((N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π)) * Real.exp 2)
          * (Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))
            + Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N))) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  set A := (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π)) with hA
  set L := Real.sqrt (π / (Real.sqrt 3 * (π / N))) * (1 + 11 * Real.sqrt 3 / 108 * (π / N))
  -- the window
  have hwin := abs_window_kashaev_sub_oneOverN_le (N := N) (k₀ := 5 * N / 6) (W := W)
    (by omega) hW (by omega) hα hβ Eb hlog hEb hR
  -- the peak against `A e²`
  have hk0 : 5 * N / 6 ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W) := by
    rw [Finset.mem_Icc]; omega
  have hpeak : kashaevProd N (5 * N / 6) ≤ A * Real.exp 2 := by
    have hl := hlog _ hk0
    have hE := hEb _ hk0
    have hr := hR _ hk0
    have hgpos := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
    set ε := π / (N : ℝ)
    set d := (((5 * N / 6 : ℕ) : ℝ)) - 5 * N / 6
    have hx : (((5 * N / 6 : ℕ) : ℝ)) * π / N - 5 * π / 6 = ε * d := by
      simp only [ε, d]; field_simp
    have hpoly : saddleQuarticPoly N (ε * d)
        = -(Real.sqrt 3 * ε) * d ^ 2 + (fourOneR1 ε d + fourOneR2 ε d) := by
      unfold saddleQuarticPoly fourOneR1 fourOneR2
      simp only [ε]; field_simp; ring
    rw [hx, hpoly] at hl
    have hsq : -(Real.sqrt 3 * ε) * d ^ 2 ≤ 0 := by
      have : 0 ≤ Real.sqrt 3 * ε := by positivity
      nlinarith [sq_nonneg d]
    have hlogle : Real.log (kashaevProd N (5 * N / 6))
        ≤ (N : ℝ) * VOL_4_1 / (2 * π) + Real.log N + 2 := by
      have h1 := (abs_le.mp hl).2
      have h2 := (abs_le.mp hr).2
      linarith
    calc kashaevProd N (5 * N / 6)
        = Real.exp (Real.log (kashaevProd N (5 * N / 6))) := (Real.exp_log hgpos).symm
      _ ≤ Real.exp ((N : ℝ) * VOL_4_1 / (2 * π) + Real.log N + 2) := Real.exp_le_exp.mpr hlogle
      _ = A * Real.exp 2 := by
        rw [Real.exp_add, Real.exp_add, Real.exp_log hNpos, hA]; ring
  -- the outside regions
  have hbelow := sum_kashaevProd_below_le_sharp (N := N) (w := w) hN hw2 (by omega)
  have hleft := sum_kashaevProd_left_beyond_le (N := N) (W := W) (w := w) hN hw2 (by omega)
  have hright := sum_kashaevProd_right_beyond_le (N := N) (W := W) hN
  have nb : (0 : ℝ) ≤ ∑ k ∈ Finset.range w, kashaevProd N k :=
    Finset.sum_nonneg fun k _ => kashaevProd_nonneg N k
  have nl : (0 : ℝ) ≤ ∑ k ∈ Finset.Ico w (5 * N / 6 - W), kashaevProd N k :=
    Finset.sum_nonneg fun k _ => kashaevProd_nonneg N k
  have nr : (0 : ℝ) ≤ ∑ k ∈ Finset.Ico (5 * N / 6 + W + 1) N, kashaevProd N k :=
    Finset.sum_nonneg fun k _ => kashaevProd_nonneg N k
  have hsplit := kashaev_split (N := N) (W := W) (w := w) hwW hWN
  have hrw : kashaev N - A * L
      = ((∑ k ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W), kashaevProd N k) - A * L)
        + ((∑ k ∈ Finset.range w, kashaevProd N k)
           + (∑ k ∈ Finset.Ico w (5 * N / 6 - W), kashaevProd N k)
           + (∑ k ∈ Finset.Ico (5 * N / 6 + W + 1) N, kashaevProd N k)) := by
    rw [hsplit]; ring
  rw [hrw]
  refine le_trans (abs_add_le _ _) ?_
  rw [abs_of_nonneg (by linarith : (0 : ℝ) ≤
    (∑ k ∈ Finset.range w, kashaevProd N k)
    + (∑ k ∈ Finset.Ico w (5 * N / 6 - W), kashaevProd N k)
    + (∑ k ∈ Finset.Ico (5 * N / 6 + W + 1) N, kashaevProd N k))]
  have e1 : Real.exp (-(π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)
                / (Real.sqrt 3 * (N : ℝ)))) ≥ 0 := (Real.exp_pos _).le
  have e2 := (Real.exp_pos (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))).le
  have e3 := (Real.exp_pos (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N))).le
  have hwR : (0 : ℝ) ≤ w := Nat.cast_nonneg w
  have hb' : (w : ℝ) * (1 + kashaevProd N (5 * N / 6)
          * Real.exp (-(π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)
              / (Real.sqrt 3 * (N : ℝ)))))
      ≤ (w : ℝ) * (1 + A * Real.exp 2
          * Real.exp (-(π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)
              / (Real.sqrt 3 * (N : ℝ))))) := by
    gcongr
  have hl' : (N : ℝ) * (kashaevProd N (5 * N / 6)
        * Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N))))
      ≤ (N : ℝ) * (A * Real.exp 2) * Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N))) := by
    rw [show (N : ℝ) * (A * Real.exp 2) * Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))
        = (N : ℝ) * ((A * Real.exp 2) * Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))) by ring]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hpeak (Real.exp_pos _).le)
      hNpos.le
  have hr' : (N : ℝ) * (kashaevProd N (5 * N / 6)
        * Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N)))
      ≤ (N : ℝ) * (A * Real.exp 2) * Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N)) := by
    rw [show (N : ℝ) * (A * Real.exp 2) * Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N))
        = (N : ℝ) * ((A * Real.exp 2) * Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N))) by ring]
    exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hpeak (Real.exp_pos _).le)
      hNpos.le
  nlinarith [hwin, hbelow, hleft, hright, hb', hl', hr']

end QOU.Knot.FigureEightVolume
