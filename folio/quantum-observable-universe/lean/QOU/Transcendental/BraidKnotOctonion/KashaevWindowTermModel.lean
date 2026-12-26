/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevQuarticSaddle
import QOU.Transcendental.BraidKnotOctonion.FourOneModelWindow
import QOU.Transcendental.MathlibExt.AbsExpSecondOrderLe
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# One window term of the Kashaev sum against the model polynomial

Stage 4 of the 4₁ `1/N` cut. Write `ε = π/N`, `a = √3ε`, `d = k − 5N/6` and
`R₁ = −√3εd − (4/3)ε²d³`, `R₂ = −(2√3/3)ε³d⁴ − 2ε²d² − (√3/6)ε`. The saddle expansion
(`abs_log_kashaevProd_sub_saddle_quartic`) says `log g_k = N·Vol/2π + log N − a d² + R₁ + R₂ + E`
with `|E| ≤ E_b`. Then, if `E_b ≤ 1` and `|R₁ + R₂| ≤ 1`,

  `|g_k − N e^{N·Vol/2π} · p(d) e^{−a d²}|
     ≤ N e^{N·Vol/2π} e^{−a d²} (2e·E_b + (2/9)|R₁+R₂|³ + |R₁||R₂| + R₂²/2)`,

with `p = fourOneModelPoly ε = 1 + R₁ + R₂ + R₁²/2`. Summing this over the window and using
`abs_window_fourOneModel_sub_le` gives the `1/N` term.

Archimedean step: T2 abs_kashaevProd_sub_model_term_le
-/

namespace QOU.Knot.FigureEightVolume

open Real Polynomial MathlibExt _root_.MathlibExt

/-- First-order part of the exponent, `R₁ = −√3εd − (4/3)ε²d³`. -/
noncomputable def fourOneR1 (ε d : ℝ) : ℝ := -(Real.sqrt 3 * ε * d) - 4 / 3 * ε ^ 2 * d ^ 3

/-- Second-order part of the exponent, `R₂ = −(2√3/3)ε³d⁴ − 2ε²d² − (√3/6)ε`. -/
noncomputable def fourOneR2 (ε d : ℝ) : ℝ :=
  -(2 * Real.sqrt 3 / 3 * ε ^ 3 * d ^ 4) - 2 * ε ^ 2 * d ^ 2 - Real.sqrt 3 / 6 * ε

theorem abs_kashaevProd_sub_model_term_le {N k : ℕ} (hkN : k < N) (hN : 4 ≤ N) {Eb : ℝ}
    (hlog : |Real.log (kashaevProd N k)
        - ((N : ℝ) * VOL_4_1 / (2 * π) + Real.log N
            + saddleQuarticPoly N ((k : ℝ) * π / N - 5 * π / 6))| ≤ Eb)
    (hEb : Eb ≤ 1)
    (hR : |fourOneR1 (π / N) ((k : ℝ) - 5 * N / 6) + fourOneR2 (π / N) ((k : ℝ) - 5 * N / 6)|
      ≤ 1) :
    |kashaevProd N k
        - (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))
          * gaussPoly (Real.sqrt 3 * (π / N)) (fourOneModelPoly (π / N)) ((k : ℝ) - 5 * N / 6)|
      ≤ (N : ℝ) * Real.exp ((N : ℝ) * VOL_4_1 / (2 * π))
        * Real.exp (-(Real.sqrt 3 * (π / N)) * ((k : ℝ) - 5 * N / 6) ^ 2)
        * (Real.exp 1 * (2 * Eb)
          + 2 / 9 * |fourOneR1 (π / N) ((k : ℝ) - 5 * N / 6)
              + fourOneR2 (π / N) ((k : ℝ) - 5 * N / 6)| ^ 3
          + |fourOneR1 (π / N) ((k : ℝ) - 5 * N / 6)|
            * |fourOneR2 (π / N) ((k : ℝ) - 5 * N / 6)|
          + fourOneR2 (π / N) ((k : ℝ) - 5 * N / 6) ^ 2 / 2) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  set ε := π / (N : ℝ) with hε
  set d := (k : ℝ) - 5 * N / 6 with hd
  set R₁ := fourOneR1 ε d with hR₁
  set R₂ := fourOneR2 ε d with hR₂
  set V := (N : ℝ) * VOL_4_1 / (2 * π) with hV
  set E := Real.log (kashaevProd N k)
      - (V + Real.log N + saddleQuarticPoly N ((k : ℝ) * π / N - 5 * π / 6)) with hE
  have hx : (k : ℝ) * π / N - 5 * π / 6 = ε * d := by
    rw [hε, hd]; field_simp
  have hpoly : saddleQuarticPoly N (ε * d) = -(Real.sqrt 3 * ε) * d ^ 2 + R₁ + R₂ := by
    have h33 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    rw [hR₁, hR₂]
    unfold saddleQuarticPoly fourOneR1 fourOneR2
    rw [hε]
    field_simp
    ring
  have hlogP : Real.log (kashaevProd N k)
      = V + Real.log N + (-(Real.sqrt 3 * ε) * d ^ 2) + (R₁ + R₂ + E) := by
    rw [hE, hx, hpoly]; ring
  have hP : kashaevProd N k
      = (N : ℝ) * Real.exp V * Real.exp (-(Real.sqrt 3 * ε) * d ^ 2)
        * Real.exp (R₁ + R₂ + E) := by
    rw [← Real.exp_log (kashaevProd_pos hkN), hlogP, Real.exp_add, Real.exp_add,
      Real.exp_add, Real.exp_log hNpos]
    ring
  have heval : (fourOneModelPoly ε).eval d = 1 + R₁ + R₂ + R₁ ^ 2 / 2 := by
    have h33 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
    simp [fourOneModelPoly, fourOneModelCoeff, Finset.sum_range_succ]
    rw [hR₁, hR₂]
    unfold fourOneR1 fourOneR2
    ring_nf
    rw [h33]
    ring
  have hg : gaussPoly (Real.sqrt 3 * ε) (fourOneModelPoly ε) d
      = (1 + R₁ + R₂ + R₁ ^ 2 / 2) * Real.exp (-(Real.sqrt 3 * ε) * d ^ 2) := by
    unfold gaussPoly; rw [heval]
  rw [hP, hg]
  have hkey : (N : ℝ) * Real.exp V * Real.exp (-(Real.sqrt 3 * ε) * d ^ 2)
        * Real.exp (R₁ + R₂ + E)
      - (N : ℝ) * Real.exp V
        * ((1 + R₁ + R₂ + R₁ ^ 2 / 2) * Real.exp (-(Real.sqrt 3 * ε) * d ^ 2))
      = (N : ℝ) * Real.exp V * Real.exp (-(Real.sqrt 3 * ε) * d ^ 2)
        * (Real.exp (R₁ + R₂ + E) - (1 + R₁ + R₂ + R₁ ^ 2 / 2)) := by ring
  rw [hkey, abs_mul]
  have hpos : 0 < (N : ℝ) * Real.exp V * Real.exp (-(Real.sqrt 3 * ε) * d ^ 2) := by
    positivity
  rw [abs_of_pos hpos]
  refine mul_le_mul_of_nonneg_left ?_ hpos.le
  have hE1 : |E| ≤ 1 := hlog.trans hEb
  have h := abs_exp_second_order_le (R₁ := R₁) (R₂ := R₂) hR hE1
  have h2 : Real.exp 1 * (2 * |E|) ≤ Real.exp 1 * (2 * Eb) := by
    have := Real.exp_pos 1; nlinarith [hlog]
  linarith

end QOU.Knot.FigureEightVolume
