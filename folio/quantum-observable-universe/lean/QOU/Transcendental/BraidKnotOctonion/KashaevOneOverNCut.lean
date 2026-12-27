/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevOneOverNFullSum
import QOU.Transcendental.BraidKnotOctonion.KashaevQuarticSaddleWindow

/-!
# The 4₁ Kashaev invariant to order `1/N`, at every level

The `1/N` fixed-order cut of the 4₁ plan (`docs/audits/2026-12-18-fourone-one-over-n-cut-plan.md`,
Carl's tap 2026-12-18 22:30Z). For every `N`, window `W ≥ 1` and split point `w` satisfying
the explicit conditions below,

  `|⟨4₁⟩_N − N e^{N·Vol/2π} · √(π/a) · (1 + (11√3/108)·π/N)| ≤ (closed form in N, W, w)`,

with `a = √3π/N`, so `N e^{N·Vol/2π}√(π/a) = 3^{−1/4} N^{3/2} e^{N·Vol/2π}` and
`(11√3/108)·π/N = ω₁/N`, the first coefficient of the ε-jet (`Core/FourOneEpsJet`).

The conditions are closed-form inequalities in `N`, `W`, `w`: `12(W+1) ≤ N`,
`2N ≤ 3w ≤ 3(⌊5N/6⌋ − W)`, the saddle-expansion error `saddleWindowErr N W ≤ 1`, and the exponent
bound `fourOneRBound N W ≤ 1`.

**How sharp** (probe `computations/probes/fourone_eps_jet/oneovern_budget.py`, not part of any
proof): with `W ≈ 3√N`, the right side is about `450·N^{−3/2}` times the leading term (about
`73·N^{−3/2}` with sharp derivative constants), against `ω₁/N ≈ 0.554/N`; the `1/N` term is
resolved from about `N = 10⁶`.

Archimedean step: T2 abs_kashaev_sub_oneOverN_cut
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial _root_.MathlibExt

/-- A uniform bound for `|R₁ + R₂|` on the window, `D = W + 1`, `ε = π/N`. -/
noncomputable def fourOneRBound (N W : ℕ) : ℝ :=
  Real.sqrt 3 * (π / N) * ((W : ℝ) + 1) + 4 / 3 * (π / N) ^ 2 * ((W : ℝ) + 1) ^ 3
    + 2 * Real.sqrt 3 / 3 * (π / N) ^ 3 * ((W : ℝ) + 1) ^ 4
    + 2 * (π / N) ^ 2 * ((W : ℝ) + 1) ^ 2 + Real.sqrt 3 / 6 * (π / N)

theorem abs_kashaev_sub_oneOverN_cut {N W w : ℕ} (hN : 12 ≤ N) (hW1 : 1 ≤ W)
    (hW : 12 * (W + 1) ≤ N) (hw2 : 2 * N ≤ 3 * w) (hwW : w ≤ 5 * N / 6 - W)
    (hEbW : saddleWindowErr N W ≤ 1) (hRW : fourOneRBound N W ≤ 1) :
    |kashaev N
        - (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))
          * (Real.sqrt (π / (Real.sqrt 3 * (π / N))) * (1 + 11 * Real.sqrt 3 / 108 * (π / N)))|
      ≤ (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))
          * ((∑ k ∈ Finset.Icc (5 * N / 6 - W) (5 * N / 6 + W),
                Real.exp (-(Real.sqrt 3 * (π / N)) * ((k : ℝ) - 5 * N / 6) ^ 2)
                  * fourOneTermErr (π / N) ((k : ℝ) - 5 * N / 6) (saddleWindowErr N W))
            + fourOneWindowModelErr (π / N) (5 * N / 6) (5 * N / 6) W)
        + (w : ℝ) * (1 + (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π)) * Real.exp 2
            * Real.exp (-(π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)
                / (Real.sqrt 3 * (N : ℝ)))))
        + (N : ℝ) * ((N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π)) * Real.exp 2)
          * (Real.exp (-(π * ((W : ℝ) + 1) * (W : ℝ) / (Real.sqrt 3 * N)))
            + Real.exp (-(Real.sqrt 3 * π * ((W : ℝ) + 1) * (W : ℝ) / N))) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hWk : W ≤ 5 * N / 6 := by omega
  have h6a : 6 * (5 * N / 6) ≤ 5 * N := Nat.mul_div_le (5 * N) 6
  have h6b : 5 * N < 6 * (5 * N / 6) + 6 := by omega
  have a1 : 6 * ((5 * N / 6 : ℕ) : ℝ) ≤ 5 * N := by exact_mod_cast h6a
  have a2 : 5 * (N : ℝ) < 6 * ((5 * N / 6 : ℕ) : ℝ) + 6 := by exact_mod_cast h6b
  have hW1R : (1 : ℝ) ≤ W := by exact_mod_cast hW1
  refine abs_kashaev_sub_oneOverN_le (N := N) (W := W) (w := w) (by omega) hWk (by omega) hw2
    hwW ?_ ?_ (fun _ => saddleWindowErr N W)
    (fun k hk => abs_log_kashaevProd_sub_saddle_quartic_window hN hW hk)
    (fun _ _ => hEbW) ?_
  · rw [Nat.cast_sub hWk]; linarith
  · rw [Nat.cast_sub hWk]; push_cast; linarith
  · intro k hk
    obtain ⟨hk1, hk2⟩ := Finset.mem_Icc.mp hk
    have b1 : ((5 * N / 6 - W : ℕ) : ℝ) ≤ k := by exact_mod_cast hk1
    have b2 : (k : ℝ) ≤ ((5 * N / 6 + W : ℕ) : ℝ) := by exact_mod_cast hk2
    rw [Nat.cast_sub hWk] at b1; push_cast at b2
    set d := (k : ℝ) - 5 * N / 6 with hddef
    set ε := π / (N : ℝ)
    have hε : 0 < ε := div_pos hpi hNpos
    have hd : |d| ≤ (W : ℝ) + 1 := by rw [abs_le, hddef]; constructor <;> linarith
    have hd0 := abs_nonneg d
    have hs3 : 0 ≤ Real.sqrt 3 := Real.sqrt_nonneg 3
    refine le_trans ?_ hRW
    unfold fourOneR1 fourOneR2 fourOneRBound
    have p2 := pow_le_pow_left₀ hd0 hd 2
    have p3 := pow_le_pow_left₀ hd0 hd 3
    have p4 := pow_le_pow_left₀ hd0 hd 4
    have q1 : |Real.sqrt 3 * ε * d| ≤ Real.sqrt 3 * ε * ((W : ℝ) + 1) := by
      rw [abs_mul, abs_of_nonneg (by positivity)]; gcongr
    have q3 : |4 / 3 * ε ^ 2 * d ^ 3| ≤ 4 / 3 * ε ^ 2 * ((W : ℝ) + 1) ^ 3 := by
      rw [abs_mul, abs_of_nonneg (by positivity), abs_pow]; gcongr
    have q4 : |2 * Real.sqrt 3 / 3 * ε ^ 3 * d ^ 4| ≤ 2 * Real.sqrt 3 / 3 * ε ^ 3 * ((W : ℝ) + 1) ^ 4 := by
      rw [abs_mul, abs_of_nonneg (by positivity), abs_pow]; gcongr
    have q2 : |2 * ε ^ 2 * d ^ 2| ≤ 2 * ε ^ 2 * ((W : ℝ) + 1) ^ 2 := by
      rw [abs_mul, abs_of_nonneg (by positivity), abs_pow]; gcongr
    have q0 : |Real.sqrt 3 / 6 * ε| = Real.sqrt 3 / 6 * ε := abs_of_nonneg (by positivity)
    have tri : |(-(Real.sqrt 3 * ε * d) - 4 / 3 * ε ^ 2 * d ^ 3)
        + (-(2 * Real.sqrt 3 / 3 * ε ^ 3 * d ^ 4) - 2 * ε ^ 2 * d ^ 2 - Real.sqrt 3 / 6 * ε)|
        ≤ |Real.sqrt 3 * ε * d| + |4 / 3 * ε ^ 2 * d ^ 3| + |2 * Real.sqrt 3 / 3 * ε ^ 3 * d ^ 4|
          + |2 * ε ^ 2 * d ^ 2| + |Real.sqrt 3 / 6 * ε| := by
      have e : (-(Real.sqrt 3 * ε * d) - 4 / 3 * ε ^ 2 * d ^ 3)
          + (-(2 * Real.sqrt 3 / 3 * ε ^ 3 * d ^ 4) - 2 * ε ^ 2 * d ^ 2 - Real.sqrt 3 / 6 * ε)
          = -(Real.sqrt 3 * ε * d) + -(4 / 3 * ε ^ 2 * d ^ 3)
            + -(2 * Real.sqrt 3 / 3 * ε ^ 3 * d ^ 4) + -(2 * ε ^ 2 * d ^ 2)
            + -(Real.sqrt 3 / 6 * ε) := by ring
      rw [e]
      refine (abs_add_le _ _).trans (add_le_add ?_ (abs_neg _).le)
      refine (abs_add_le _ _).trans (add_le_add ?_ (abs_neg _).le)
      refine (abs_add_le _ _).trans (add_le_add ?_ (abs_neg _).le)
      refine (abs_add_le _ _).trans (add_le_add (abs_neg _).le (abs_neg _).le)
    linarith

end QOU.Knot.FigureEightVolume
