import Mathlib.Tactic
/-!
# The Jordan form has no chiral crossing

On two letters there are, up to a change of basis over an algebraically closed field, the forms
`x ⊗ y - q y ⊗ x` and one more, the Jordan form `x ⊗ y - y ⊗ x + y ⊗ y`.

`jordan_crossing_sq`: let `2 ≠ 0` in a domain. A crossing that slides past the pairing of the Jordan form,
has the pairing as an eigenvector and satisfies the braid relation is its own inverse. So a strand of degree two
with chirality (W3) does not have this form.

The sliding rules are linear in the crossing and its inverse. They leave three unknown coefficients `u`, `v`,
`t`; inverse crossings give `u = v` and `u² = 1`, and the braid relation gives `t = u`.
-/

set_option autoImplicit false
namespace MathlibExt.ClosingForms
variable {K : Type*} [CommRing K] [IsDomain K]

/-- The Jordan form: the pairing dual to `x ⊗ y - y ⊗ x + y ⊗ y`. -/
def jordan : Fin 2 → Fin 2 → K := ![![1, -1], ![1, 0]]

/-- **No crossing of Jordan type is chiral.** `B` and `D` are inverse to each other (`B a b i j` is the
coefficient of `e_a ⊗ e_b` in the image of `e_i ⊗ e_j`), a strand slides past the pairing, the pairing is an
eigenvector, and the braid relation holds. If `2 ≠ 0`, then `B` is its own inverse. -/
theorem jordan_crossing_sq (h2 : (2 : K) ≠ 0) (B D : Fin 2 → Fin 2 → Fin 2 → Fin 2 → K) (c : K)
    (hBD : ∀ a b i j, ∑ x, ∑ y, B a b x y * D x y i j = if a = i ∧ b = j then 1 else 0)
    (h1 : ∀ z i j k, ∑ x, jordan i x * B x z j k = ∑ y, jordan y k * D z y i j)
    (h1' : ∀ z i j k, ∑ x, jordan x k * B z x i j = ∑ y, jordan i y * D y z j k)
    (hc : ∀ i j, ∑ x, ∑ y, jordan x y * B x y i j = c * jordan i j)
    (hY : ∀ a b d i j k, ∑ x, ∑ y, ∑ z, B a b x y * B y d z k * B x z i j =
      ∑ x, ∑ y, ∑ z, B b d x y * B a x i z * B z y j k) (a b i j : Fin 2) :
    ∑ x, ∑ y, B a b x y * B x y i j = if a = i ∧ b = j then 1 else 0 := by
  have h4 : (4 : K) ≠ 0 := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact mul_ne_zero h2 h2
  simp only [jordan, Fin.sum_univ_two] at hBD h1 h1' hc hY ⊢
  have p0 := h1 0 0 0 0
  have p1 := h1 0 0 0 1
  have p2 := h1 0 0 1 0
  have p3 := h1 0 0 1 1
  have p4 := h1 0 1 0 0
  have p5 := h1 0 1 0 1
  have p6 := h1 0 1 1 0
  have p7 := h1 0 1 1 1
  have p8 := h1 1 0 0 0
  have p9 := h1 1 0 0 1
  have p10 := h1 1 0 1 0
  have p11 := h1 1 0 1 1
  have p12 := h1 1 1 0 0
  have p13 := h1 1 1 0 1
  have p14 := h1 1 1 1 0
  have p15 := h1 1 1 1 1
  have p16 := h1' 0 0 0 0
  have p17 := h1' 0 0 0 1
  have p18 := h1' 0 0 1 0
  have p19 := h1' 0 0 1 1
  have p20 := h1' 0 1 0 0
  have p21 := h1' 0 1 0 1
  have p22 := h1' 0 1 1 0
  have p23 := h1' 1 0 0 0
  have p24 := h1' 1 0 0 1
  have p25 := h1' 1 0 1 0
  have p26 := h1' 1 0 1 1
  have p27 := h1' 1 1 0 0
  have p28 := hc 0 0
  have p29 := hc 0 1
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one]
    at p0 p1 p2 p3 p4 p5 p6 p7 p8 p9 p10 p11 p12 p13 p14
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one]
    at p15 p16 p17 p18 p19 p20 p21 p22 p23 p24 p25 p26 p27 p28 p29
  generalize hu : B 0 0 0 0 = u at *
  generalize hv : D 0 0 0 0 = v at *
  generalize ht : D 1 1 0 0 = t at *
  have qb1 : B 0 0 0 1 = 0 := mul_left_cancel₀ h2 (by linear_combination (1) * p5 + (-1) * p13 +
      (1) * p18)
  have qb2 : B 0 0 1 0 = 0 := mul_left_cancel₀ h2 (by linear_combination (1) * p1 + (-1) * p5 +
      (1) * p6 + (1) * p13 + (-1) * p14 + (-1) * p18 + (-1) * p19 + (1) * p20 + (-1) * p26)
  have qb3 : B 0 0 1 1 = 0 := mul_left_cancel₀ h2 (by linear_combination (1) * p5 + (1) * p7 +
      (-1) * p15 + (1) * p19 + (1) * p22)
  have qb4 : B 0 1 0 0 = v := mul_left_cancel₀ h4 (by linear_combination (-1) * p0 + (-3) * p1 +
      (1) * p4 + (3) * p5 + (1) * p8 + (-1) * p9 + (-1) * p12 + (-3) * p13 + (2) * p16 +
      (2) * p18 + (1) * p23 + (-1) * p25 + (-2) * p28 + (-2) * p29)
  have qb5 : B 0 1 0 1 = u - v := mul_left_cancel₀ h2 (by linear_combination (1) * p1 +
      (-1) * p4 + (-1) * p5 + (1) * p9 + (1) * p12 + (1) * p13 + (-1) * p16 + (1) * p25)
  have qb6 : B 0 1 1 0 = v := mul_left_cancel₀ h2 (by linear_combination (-1) * p1 + (1) * p5 +
      (-1) * p6 + (-1) * p13 + (1) * p14 + (1) * p18 + (1) * p19 + (1) * p20 + (1) * p26)
  have qb7 : B 0 1 1 1 = 0 := mul_left_cancel₀ h2 (by linear_combination (-1) * p7 + (1) * p13 +
      (1) * p15 + (-1) * p18 + (-1) * p19 + (1) * p22)
  have qb8 : B 1 0 0 0 = -v := mul_left_cancel₀ h4 (by linear_combination (-1) * p0 + (3) * p1 +
      (-1) * p4 + (-3) * p5 + (1) * p8 + (1) * p9 + (1) * p12 + (3) * p13 + (-2) * p18 +
      (1) * p23 + (1) * p25 + (2) * p28 + (2) * p29)
  have qb9 : B 1 0 0 1 = v := mul_left_cancel₀ h2 (by linear_combination (-2) * p1 + (1) * p5 +
      (-1) * p13 + (1) * p18)
  have qb10 : B 1 0 1 0 = u - v := mul_left_cancel₀ h2 (by linear_combination (-1) * p0 +
      (1) * p1 + (-1) * p2 + (-1) * p5 + (1) * p6 + (1) * p10 + (1) * p13 + (-1) * p14 +
      (1) * p17 + (-1) * p18 + (-1) * p19 + (1) * p24 + (-1) * p26 + (1) * p27)
  have qb11 : B 1 0 1 1 = 0 := mul_left_cancel₀ h2 (by linear_combination (-1) * p1 +
      (-2) * p3 + (2) * p5 + (-1) * p6 + (1) * p7 + (-1) * p13 + (1) * p14 + (-1) * p15 +
      (1) * p18 + (2) * p19 + (-1) * p20 + (-2) * p21 + (1) * p22 + (1) * p26)
  have qb12 : B 1 1 0 0 = u + v - t := mul_left_cancel₀ h2 (by linear_combination (-1) * p0 +
      (-3) * p1 + (1) * p4 + (3) * p5 + (-1) * p8 + (-1) * p9 + (-1) * p12 + (-3) * p13 +
      (2) * p18 + (1) * p23 + (-1) * p25 + (-2) * p28 + (-2) * p29)
  have qb13 : B 1 1 0 1 = -v := mul_left_cancel₀ h4 (by linear_combination (1) * p0 + (5) * p1 +
      (-3) * p4 + (-5) * p5 + (-1) * p8 + (-1) * p9 + (3) * p12 + (5) * p13 + (-2) * p18 +
      (-1) * p23 + (3) * p25 + (2) * p28 + (2) * p29)
  have qb14 : B 1 1 1 0 = v := mul_left_cancel₀ h4 (by linear_combination (-1) * p0 +
      (-5) * p1 + (2) * p2 + (1) * p4 + (5) * p5 + (-2) * p6 + (-1) * p8 + (-1) * p9 +
      (-2) * p10 + (-1) * p12 + (-5) * p13 + (2) * p14 + (-2) * p17 + (4) * p18 + (2) * p19 +
      (-1) * p23 + (-2) * p24 + (-1) * p25 + (2) * p26 + (2) * p27 + (-2) * p28 + (-2) * p29)
  have qb15 : B 1 1 1 1 = u := mul_left_cancel₀ h2 (by linear_combination (-1) * p1 + (1) * p5 +
      (-1) * p6 + (-1) * p7 + (-2) * p11 + (1) * p14 + (1) * p15 + (2) * p17 + (-1) * p20 +
      (-2) * p21 + (1) * p22 + (1) * p26)
  have qd4 : D 0 1 0 0 = u := mul_left_cancel₀ h4 (by linear_combination (-3) * p0 + (-3) * p1 +
      (1) * p4 + (3) * p5 + (-1) * p8 + (-1) * p9 + (-1) * p12 + (-3) * p13 + (2) * p18 +
      (-1) * p23 + (-1) * p25 + (-2) * p28 + (-2) * p29)
  have qd8 : D 1 0 0 0 = -u := mul_left_cancel₀ h4 (by linear_combination (1) * p0 + (3) * p1 +
      (-1) * p4 + (-3) * p5 + (-1) * p8 + (1) * p9 + (1) * p12 + (3) * p13 + (2) * p16 +
      (-2) * p18 + (-1) * p23 + (1) * p25 + (2) * p28 + (2) * p29)
  have r1 := hBD 0 0 0 0
  have r2 := hBD 0 1 0 0
  have r3 := hY 1 1 1 0 0 0
  simp only [hu, hv, ht, qb1, qb2, qb3, qb4, qb5, qb6, qb7, qb8, qb9, qb12, qb13, qb14,
      qb15, qd4, qd8] at r1 r2 r3
  simp at r1 r2
  have huv : v = u := by
    have : (u - v) ^ 2 = 0 := by linear_combination r2
    exact (sub_eq_zero.1 (pow_eq_zero_iff (two_ne_zero) |>.1 this)).symm
  subst huv
  have hv0 : v ≠ 0 := by rintro rfl; simp at r1
  have htv : t = v := by
    have : 4 * v ^ 2 * (t - v) = 0 := by linear_combination -r3
    have := (mul_eq_zero.1 this).resolve_left (mul_ne_zero h4 (pow_ne_zero 2 hv0))
    exact sub_eq_zero.1 this
  subst htv
  fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
    simp [hu, qb1, qb2, qb3, qb4, qb5, qb6, qb7, qb8, qb9, qb10, qb11, qb12, qb13, qb14, qb15] <;>
    linear_combination r1

end MathlibExt.ClosingForms
