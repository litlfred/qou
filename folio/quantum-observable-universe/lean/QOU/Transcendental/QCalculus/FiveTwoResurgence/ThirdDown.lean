import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisPoints
import QOU.Transcendental.QCalculus.FiveTwoResurgence.AxisStokes
import QOU.Transcendental.QCalculus.FiveTwoResurgence.MatrixNear
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ImagAxis
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ImagRest
import QOU.Transcendental.QCalculus.FiveTwoResurgence.Rates
import QOU.Transcendental.QCalculus.FiveTwoResurgence.Absorb
import QOU.Transcendental.QCalculus.FiveTwoResurgence.ThirdDefs
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# The jump of the third function on the negative imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 third_down
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open FiveTwoConnection QOU.QCalculus.GaroufalidisWheelerSlash in
/-- **The third function on `−iℝ₊`**: only powers of `e^{−2π/t}` occur in the jump. -/
theorem third_down {z : ℂ} {p c : ℝ} (h : IsCrit z p c) {G G' : ℂ → ℂ → ℂ} (hG : IsPower 2 1 G) (hG' : IsPower 1 2 G') {δ : ℝ}
    (hδ : δ ≤ 2) : ∃ r C : ℝ, 0 < r ∧ r ≤ 1 / 10 ∧ ∀ t : ℝ, 0 < t → t ≤ r →
      ‖secT G' (I * thirdExpo c) (-(t * I)) - lf G (-1) (I * thirdExpo c) (-(t * I))‖ ≤ C * Real.exp (-(δ / t)) := by
  have pi := Real.pi_gt_d2
  obtain ⟨-, rs1, rs2⟩ := rates h
  obtain ⟨M, hM⟩ := imag_axis h hG hG'
  obtain ⟨r, N, r0, r1, hN⟩ := imag_rest h hG hG'
  obtain ⟨ρ, ρ0, K, K0, hK⟩ := matrix_near
  obtain ⟨B, B0, hB⟩ := absorb (η := 1 / 4) (by norm_num)
  refine ⟨min r ρ, K * (5 * M + N) * B, lt_min r0 ρ0, (min_le_left _ _).trans r1, fun t t0 t1 => ?_⟩
  have tr := t1.trans (min_le_left _ _)
  have t2 : t < 1 := by linarith
  obtain ⟨b, hb, p1, sq', im, n1, cb, ex⟩ := axis_points t0 t2
  obtain ⟨-, m0, m1, -⟩ := hM t b t0 (tr.trans r1) p1 sq'
  obtain ⟨-, m3⟩ := hN t b t0 tr p1 sq'
  obtain ⟨-, -, -, κe, κt⟩ := axis_nome t0 t2 p1 sq'
  obtain ⟨⟨s, vs, -, s1⟩, -⟩ := axis_stokes hG hG' t0 t2 p1 sq'
  obtain ⟨-, -, -, a02, a12, a22⟩ := (hK _ (κt.trans (t1.trans (min_le_right _ _)))).1 s vs
  clear hK vs hM hN
  have j0 := (st_conj (by norm_num) one_ne_zero two_ne_zero hG' hG 1 p1 n1).2
  obtain ⟨q, hq⟩ : ∃ q, q = Real.exp (-(2 * Real.pi / t)) := ⟨_, rfl⟩
  have q0 : 0 < q := hq ▸ Real.exp_pos _
  rw [κe, ← hq] at a02 a12 a22
  have im' : (I * (thirdExpo c : ℂ)).im = thirdExpo c := by simp
  have e : ‖secT G' (I * thirdExpo c) (-(t * I)) - lf G (-1) (I * thirdExpo c) (-(t * I))‖ =
      ‖(1 - s.a22) * st G (-1) b + (s.a12 - 3 * s.a02) * st G 0 b + s.a02 * st G 1 b‖ * Real.exp (-thirdExpo c / t) := by
    have k : secT G' (I * thirdExpo c) (-(t * I)) - lf G (-1) (I * thirdExpo c) (-(t * I)) =
        -((1 - s.a22) * st G (-1) b + (s.a12 - 3 * s.a02) * st G 0 b + s.a02 * st G 1 b) * exp (I * thirdExpo c / (-(t * I))) := by
      rw [lf, secT, neg_neg, ← hb, cb, j0, s1]; ring
    rw [k, norm_mul, norm_neg, (ex _).2, im']
  rw [norm_sub_rev] at a22
  have c2 : ‖s.a12 - 3 * s.a02‖ ≤ 4 * (K * q) := by
    refine (norm_sub_le _ _).trans ?_
    rw [norm_mul, Complex.norm_ofNat]; linarith
  have tri : ‖(1 - s.a22) * st G (-1) b + (s.a12 - 3 * s.a02) * st G 0 b + s.a02 * st G 1 b‖ ≤
      K * q * ‖st G (-1) b‖ + 4 * (K * q) * ‖st G 0 b‖ + K * q * ‖st G 1 b‖ := by
    refine norm_add₃_le.trans ?_
    rw [norm_mul, norm_mul, norm_mul]
    gcongr
  rw [e]
  generalize ‖(1 - s.a22) * st G (-1) b + (s.a12 - 3 * s.a02) * st G 0 b + s.a02 * st G 1 b‖ = X at tri ⊢
  obtain ⟨Q, hQ⟩ : ∃ Q, Q = Real.exp (-(thirdExpo c + (expo z).im) / t) := ⟨_, rfl⟩
  have Q1 : 1 ≤ Q := by rw [hQ]; exact Real.one_le_exp (div_nonneg (by linarith) t0.le)
  have q2 : Real.exp ((expo z).im / t) * Q = Real.exp (-thirdExpo c / t) := by
    rw [hQ, ← Real.exp_add]; congr 1; ring
  have q3 : q * Q ≤ B * t ^ 10 * Real.exp (-(δ / t)) := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_right (hB t t0) (Real.exp_pos _).le)
    rw [hq, hQ, ← Real.exp_add, ← Real.exp_add]
    have k : 0 ≤ (2 * Real.pi - 1 / 4 - δ + (thirdExpo c + (expo z).im)) / t := div_nonneg (by linarith) t0.le
    refine Real.exp_le_exp.2 ?_
    ring_nf at k ⊢
    linarith
  have E0 : 0 ≤ Real.exp (-thirdExpo c / t) := (Real.exp_pos _).le
  have M0 : 0 ≤ M := le_trans (by positivity) m0
  have N0 : 0 ≤ N := le_trans (by positivity) m3
  generalize Real.exp (-thirdExpo c / t) = E₂ at *
  generalize Real.exp ((expo z).im / t) = E₁ at *
  clear ex e c2 a02 a12 a22 s1 j0
  have T : 0 < t ^ 10 := by positivity
  refine le_of_mul_le_mul_left ?_ T
  calc t ^ 10 * (X * E₂) ≤ t ^ 10 * ((K * q * ‖st G (-1) b‖ + 4 * (K * q) * ‖st G 0 b‖ + K * q * ‖st G 1 b‖) * E₂) := by gcongr
    _ = K * q * (t ^ 10 * (‖st G (-1) b‖ * E₂) + 4 * (t ^ 10 * (‖st G 0 b‖ * E₁) * Q) + t ^ 10 * (‖st G 1 b‖ * E₁) * Q) := by
        rw [← q2]; ring
    _ ≤ K * q * (M * Q + 4 * (M * Q) + N * Q) := by
        exact mul_le_mul_of_nonneg_left (add_le_add (add_le_add (m1.trans (le_mul_of_one_le_right M0 Q1))
          (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right m0 (zero_le_one.trans Q1)) (by norm_num)))
          (mul_le_mul_of_nonneg_right m3 (zero_le_one.trans Q1))) (by positivity)
    _ = K * (5 * M + N) * (q * Q) := by ring
    _ ≤ K * (5 * M + N) * (B * t ^ 10 * Real.exp (-(δ / t))) := by gcongr
    _ = _ := by ring

end QOU.QCalculus.FiveTwoResurgence
