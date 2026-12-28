import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisPoints
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisStokes
import QOU.Transcendental.QCalculus.FiveTwoResurgence.MatrixNear
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ImagRest
import QOU.Transcendental.QCalculus.FiveTwoResurgence.Rates
import QOU.Transcendental.QCalculus.FiveTwoResurgence.Absorb
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The jump on the negative imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 jump_down
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FiveTwoConnection QOU.QCalculus.GaroufalidisWheelerSlash in
/-- **The jump on `−iℝ₊`** decays at the rate `2`: only powers of `e^{−2π/t}` occur. -/
theorem jump_down {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (hδ : δ ≤ 2) : ∃ r C : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ t : ℝ, 0 < t → t ≤ r →
      ‖secD G (expo z) (-(t * I)) - lf G' 0 (expo z) (-(t * I))‖ ≤ C * Real.exp (-(δ / t)) := by
  have pi := Real.pi_gt_d2
  obtain ⟨-, rs1, rs2⟩ := rates h
  obtain ⟨M, hM⟩ := imag_axis h hG hG'
  obtain ⟨r, N, r0, r1, hN⟩ := imag_rest h hG hG'
  obtain ⟨ρ, ρ0, K, K0, hK⟩ := matrix_near
  obtain ⟨B, B0, hB⟩ := absorb (η := 1 / 4) (by norm_num)
  refine ⟨min r ρ, K * (N + 3 * M) * B, lt_min r0 ρ0, (min_le_left _ _).trans r1, fun t t0 t1 => ?_⟩
  have tr := t1.trans (min_le_left _ _)
  have t2 : t < 1 := by linarith
  obtain ⟨b, hb, p1, sq', im, n1, cb, ex⟩ := axis_points t0 t2
  obtain ⟨m0, -, -, m1⟩ := hM t b t0 (tr.trans r1) p1 sq'
  obtain ⟨m3, -⟩ := hN t b t0 tr p1 sq'
  obtain ⟨-, -, -, κe, κt⟩ := axis_nome t0 t2 p1 sq'
  obtain ⟨-, s, vs, s0, -⟩ := axis_stokes hG hG' t0 t2 p1 sq'
  obtain ⟨a01, a11, a21, -⟩ := (hK _ (κt.trans (t1.trans (min_le_right _ _)))).2 s vs
  clear hK vs hM hN
  have j0 := (st_conj (by norm_num) two_ne_zero one_ne_zero hG hG' 0 p1 n1).2
  have j1 := (st_conj (by norm_num) two_ne_zero one_ne_zero hG hG' 1 p1 n1).2
  rw [neg_zero] at j0
  obtain ⟨q, hq⟩ : ∃ q, q = Real.exp (-(2 * Real.pi / t)) := ⟨_, rfl⟩
  have q0 : 0 < q := hq ▸ Real.exp_pos _
  rw [κe, ← hq] at a01 a11 a21
  have e : ‖secD G (expo z) (-(t * I)) - lf G' 0 (expo z) (-(t * I))‖ =
      ‖(1 - s.a11) * st G' (-1) b + (-s.a01 + (1 - s.a11)) * st G' 0 b + s.a21 * st G' 1 b‖ * Real.exp (-(expo z).im / t) := by
    have k : secD G (expo z) (-(t * I)) - lf G' 0 (expo z) (-(t * I)) =
        -((starRingEnd ℂ) ((1 - s.a11) * st G' (-1) b + (-s.a01 + (1 - s.a11)) * st G' 0 b + s.a21 * st G' 1 b)) *
          exp (expo z / (-(t * I))) := by
      have k2 : (1 - s.a11) * st G' (-1) b + (-s.a01 + (1 - s.a11)) * st G' 0 b + s.a21 * st G' 1 b =
          st G' (-1) b + st G' 0 b + (starRingEnd ℂ) (st G' 0 b) := by rw [s0]; ring
      rw [k2, map_add, map_add, conj_conj, lf, secD, neg_neg, ← hb, cb, j0, j1]; ring
    rw [k, norm_mul, norm_neg, norm_conj, (ex _).2]
  rw [norm_sub_rev] at a11
  have c2 : ‖-s.a01 + (1 - s.a11)‖ ≤ 2 * (K * q) := by
    refine (norm_add_le _ _).trans ?_
    rw [norm_neg]; linarith
  have tri : ‖(1 - s.a11) * st G' (-1) b + (-s.a01 + (1 - s.a11)) * st G' 0 b + s.a21 * st G' 1 b‖ ≤
      K * q * ‖st G' (-1) b‖ + 2 * (K * q) * ‖st G' 0 b‖ + K * q * ‖st G' 1 b‖ := by
    refine norm_add₃_le.trans ?_
    rw [norm_mul, norm_mul, norm_mul]
    gcongr
  rw [e]
  generalize ‖(1 - s.a11) * st G' (-1) b + (-s.a01 + (1 - s.a11)) * st G' 0 b + s.a21 * st G' 1 b‖ = X at tri ⊢
  obtain ⟨Q, hQ⟩ : ∃ Q, Q = Real.exp (-(thirdExpo c + (expo z).im) / t) := ⟨_, rfl⟩
  have Q1 : 1 ≤ Q := by rw [hQ]; exact Real.one_le_exp (div_nonneg (by linarith) t0.le)
  have q2 : Real.exp (thirdExpo c / t) * Q = Real.exp (-(expo z).im / t) := by
    rw [hQ, ← Real.exp_add]; congr 1; ring
  have q3 : q * Q ≤ B * t ^ 10 * Real.exp (-(δ / t)) := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_right (hB t t0) (Real.exp_pos _).le)
    rw [hq, hQ, ← Real.exp_add, ← Real.exp_add]
    have k : 0 ≤ (2 * Real.pi - 1 / 4 - δ + (thirdExpo c + (expo z).im)) / t := div_nonneg (by linarith) t0.le
    refine Real.exp_le_exp.2 ?_
    ring_nf at k ⊢
    linarith
  have E0 : 0 ≤ Real.exp (-(expo z).im / t) := (Real.exp_pos _).le
  have M0 : 0 ≤ M := le_trans (by positivity) m0
  have N0 : 0 ≤ N := le_trans (by positivity) m3
  generalize Real.exp (-(expo z).im / t) = E₂ at *
  generalize Real.exp (thirdExpo c / t) = E₁ at *
  clear ex e c2 a01 a11 a21 s0 j0 j1
  have T : 0 < t ^ 10 := by positivity
  refine le_of_mul_le_mul_left ?_ T
  calc t ^ 10 * (X * E₂) ≤ t ^ 10 * ((K * q * ‖st G' (-1) b‖ + 2 * (K * q) * ‖st G' 0 b‖ + K * q * ‖st G' 1 b‖) * E₂) := by gcongr
    _ = K * q * (t ^ 10 * (‖st G' (-1) b‖ * E₂) + 2 * (t ^ 10 * (‖st G' 0 b‖ * E₂)) + t ^ 10 * (‖st G' 1 b‖ * E₁) * Q) := by
        rw [← q2]; ring
    _ ≤ K * q * (N * Q + 2 * (M * Q) + M * Q) := by
        exact mul_le_mul_of_nonneg_left (add_le_add (add_le_add (m3.trans (le_mul_of_one_le_right N0 Q1))
          (mul_le_mul_of_nonneg_left (m0.trans (le_mul_of_one_le_right M0 Q1)) zero_le_two))
          (mul_le_mul_of_nonneg_right m1 (zero_le_one.trans Q1))) (by positivity)
    _ = K * (N + 3 * M) * (q * Q) := by ring
    _ ≤ K * (N + 3 * M) * (B * t ^ 10 * Real.exp (-(δ / t))) := by gcongr
    _ = _ := by ring

end QOU.QCalculus.FiveTwoResurgence
