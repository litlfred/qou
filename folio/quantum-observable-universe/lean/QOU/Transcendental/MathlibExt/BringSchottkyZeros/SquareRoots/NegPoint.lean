import QOU.Transcendental.MathlibExt.BringSchottkyZeros.SquareRoots.SerUBox

/-!
# The sign of the first product at one point: `neg_point`

One step towards `no_holomorphic_root`: no holomorphic function gives the Schottky relation with
square roots on Bring's half-plane; see `SquareRoots/NoHolomorphicRoot.lean`.

Archimedean step: T2 `neg_point`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology MathlibExt.SingularModuli MathlibExt.BringSchottkyLine
open scoped Real ComplexConjugate

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- At one point of the line the first product is negative. -/
theorem neg_point {x : ℝ} (hx : x = 27 / 40) :
    let p := ser3 (I * (x ^ 5 : ℝ)) ^ 3 * ser3 (I * (x : ℝ))
    let u := ser3 (-(I * (x ^ 5 : ℝ))) ^ 2 * ser3 (I * (x ^ 5 : ℝ)) * ser3 (I * (x : ℝ))
    let r := 16 * x ^ 4 * (serU (I * (x ^ 5 : ℝ))).re ^ 3 * (serU (I * (x : ℝ))).re
    (4 * p.re ^ 2 - r ^ 2) * (2 * u.re) ^ 6 < 0 := by
  intro p u r
  have h0 : 0 ≤ x := by rw [hx]; norm_num
  have hy0 : 0 ≤ x ^ 5 := by positivity
  have hy1 : x ^ 5 < 1 := by rw [hx]; norm_num
  obtain ⟨a1, a2⟩ := ser3_box (e := 29 / 2500) h0 (by rw [hx]; norm_num) (by rw [hx]; norm_num)
  obtain ⟨b1, b2⟩ := ser3_box (e := 1 / 100000) hy0 hy1 (by rw [hx]; norm_num)
  have c1 := serU_box h0 (by rw [hx]; norm_num)
  have c2 := serU_box hy0 hy1
  have hA : ser3 (-(I * (x ^ 5 : ℝ))) = conj (ser3 (I * (x ^ 5 : ℝ))) := by
    rw [(conj_series _).1, map_mul, conj_I, conj_ofReal, neg_mul]
  simp only [p, u, r, hA]
  set a := ser3 (I * (x : ℝ))
  set A := ser3 (I * (x ^ 5 : ℝ))
  set U := (serU (I * (x : ℝ))).re
  set V := (serU (I * (x ^ 5 : ℝ))).re
  have ep : (A ^ 3 * a).re = (A.re ^ 3 - 3 * A.re * A.im ^ 2) * a.re -
      (3 * A.re ^ 2 * A.im - A.im ^ 3) * a.im := by
    simp only [pow_succ, pow_zero, one_mul, mul_re, mul_im]; ring
  have eu : (conj A ^ 2 * A * a).re = (A.re ^ 2 + A.im ^ 2) * (A.re * a.re + A.im * a.im) := by
    simp only [pow_succ, pow_zero, one_mul, mul_re, mul_im, conj_re, conj_im]; ring
  rw [ep, eu]
  rw [abs_le] at a1 a2 b1 b2
  have a3 : 1400 ≤ 1000 * a.re ∧ 1000 * a.re ≤ 1430 := by
    rw [hx] at a1; constructor <;> norm_num at a1 ⊢ <;> linarith
  have a4 : 1390 ≤ 1000 * a.im ∧ 1000 * a.im ≤ 1420 := by
    rw [hx] at a2; constructor <;> norm_num at a2 ⊢ <;> linarith
  have b3 : 1000 ≤ 1000 * A.re ∧ 1000 * A.re ≤ 1002 := by
    rw [hx] at b1; constructor <;> norm_num at b1 ⊢ <;> linarith
  have b4 : 280 ≤ 1000 * A.im ∧ 1000 * A.im ≤ 281 := by
    rw [hx] at b2; constructor <;> norm_num at b2 ⊢ <;> linarith
  have c3 : 2 / 5 ≤ U := by rw [hx] at c1; norm_num at c1 ⊢; linarith
  have c4 : 97 / 100 ≤ V := by rw [hx] at c2; norm_num at c2 ⊢; linarith
  clear_value a A U V
  generalize a.re = a5, a.im = a6, A.re = b5, A.im = b6 at *
  obtain ⟨f1, f3⟩ := box_bound a3 a4 b3 b4
  rw [show ((1000 * b5) ^ 3 - 3 * (1000 * b5) * (1000 * b6) ^ 2) * (1000 * a5) -
      (3 * (1000 * b5) ^ 2 * (1000 * b6) - (1000 * b6) ^ 3) * (1000 * a6) =
      10 ^ 12 * ((b5 ^ 3 - 3 * b5 * b6 ^ 2) * a5 - (3 * b5 ^ 2 * b6 - b6 ^ 3) * a6) by ring,
    abs_mul, abs_of_pos (show (0 : ℝ) < 10 ^ 12 by norm_num)] at f1
  rw [show ((1000 * b5) ^ 2 + (1000 * b6) ^ 2) * (1000 * b5 * (1000 * a5) +
      1000 * b6 * (1000 * a6)) = 10 ^ 12 * ((b5 ^ 2 + b6 ^ 2) * (b5 * a5 + b6 * a6)) by ring] at f3
  refine first_neg (by linarith) ?_ (pos_of_mul_pos_right f3 (by norm_num))
  have h1 : (97 / 100 : ℝ) ^ 3 ≤ V ^ 3 := pow_le_pow_left₀ (by norm_num) c4 3
  have h2 : (97 / 100 : ℝ) ^ 3 * (2 / 5) ≤ V ^ 3 * U :=
    mul_le_mul h1 c3 (by norm_num) (le_trans (by norm_num) h1)
  have h3 : 16 * x ^ 4 * ((97 / 100 : ℝ) ^ 3 * (2 / 5)) ≤ 16 * x ^ 4 * (V ^ 3 * U) :=
    mul_le_mul_of_nonneg_left h2 (by positivity)
  rw [mul_assoc]
  refine le_trans ?_ h3
  rw [hx]; norm_num

end

end MathlibExt.BringSchottkyZeros
