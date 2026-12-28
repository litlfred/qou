import Mathlib.Analysis.Complex.UpperHalfPlane.Metric
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs

/-!
# Geodesics of the upper half-plane as linear forms, and the reflections in them

A triple `(u, v, w)` with `v² - u w = 1` is a geodesic with a chosen side: the wall function
`(u |z|² - 2 v x + w) / y` vanishes on the geodesic and is positive on that side.
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane
open scoped MatrixGroups

/-- The matrix with given entries. -/
noncomputable def ofEntries (a b c d : ℝ) (h : a * d - b * c ≠ 0) : GL (Fin 2) ℝ :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero !![a, b; c, d] (by rwa [Matrix.det_fin_two_of])

/-- The entries of `ofEntries`. -/
theorem ofEntries_apply (a b c d : ℝ) (h : a * d - b * c ≠ 0) :
    ofEntries a b c d h 0 0 = a ∧ ofEntries a b c d h 0 1 = b ∧ ofEntries a b c d h 1 0 = c ∧
      ofEntries a b c d h 1 1 = d := by
  simp [ofEntries, Matrix.GeneralLinearGroup.mkOfDetNeZero]

/-- The determinant in terms of the entries. -/
theorem det_val (g : GL (Fin 2) ℝ) : g.det.val = g 0 0 * g 1 1 - g 0 1 * g 1 0 := by
  rw [Matrix.GeneralLinearGroup.val_det_apply, Matrix.det_fin_two]

/-- The entries of a product. -/
theorem mul_apply (g h : GL (Fin 2) ℝ) (i j : Fin 2) :
    (g * h) i j = g i 0 * h 0 j + g i 1 * h 1 j := by
  rw [Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two]

/-- A triple of real numbers. -/
structure Form where
  u : ℝ
  v : ℝ
  w : ℝ

/-- The bilinear form whose quadratic form is `v² - u w`. -/
noncomputable def Form.pair (m n : Form) : ℝ := m.v * n.v - (m.u * n.w + n.u * m.w) / 2

/-- The wall function of a triple. -/
noncomputable def wall (n : Form) (z : ℍ) : ℝ :=
  (n.u * (z.re ^ 2 + z.im ^ 2) - 2 * n.v * z.re + n.w) / z.im

/-- The reflection in the geodesic of a triple, as a matrix of determinant `-1`. -/
noncomputable def refl (n : Form) (hn : n.pair n = 1) : GL (Fin 2) ℝ :=
  ofEntries n.v (-n.w) n.u (-n.v) (by simp only [Form.pair] at hn; intro h; linarith)

/-- The automorphy factor does not vanish. -/
theorem normSq_pos (g : GL (Fin 2) ℝ) (z : ℍ) :
    0 < (g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2 := by
  have := Complex.normSq_pos.2 (denom_ne_zero g z)
  simpa [denom, Complex.normSq_apply, sq] using this

/-- Coordinates of the image of a point under a matrix of determinant `1` or `-1`. -/
theorem re_im_smul (g : GL (Fin 2) ℝ) (hg : |g 0 0 * g 1 1 - g 0 1 * g 1 0| = 1) (z : ℍ) :
    (g • z).re = (g 0 0 * g 1 0 * (z.re ^ 2 + z.im ^ 2) + (g 0 0 * g 1 1 + g 0 1 * g 1 0) * z.re +
        g 0 1 * g 1 1) / ((g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2) ∧
      (g • z).im = z.im / ((g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2) := by
  have h1 : Complex.normSq (denom g z) = (g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2 := by
    simp [denom, Complex.normSq_apply, sq]
  constructor
  · rw [re_smul, Complex.div_re, h1, ← add_div]
    congr 1
    simp [num, denom]
    ring
  · rw [im_smul_eq_div_normSq, h1, det_val, hg, one_mul]

/-- The absolute value of the image of a point under a matrix of determinant `1` or `-1`. -/
theorem sq_smul (g : GL (Fin 2) ℝ) (hg : |g 0 0 * g 1 1 - g 0 1 * g 1 0| = 1) (z : ℍ) :
    (g • z).re ^ 2 + (g • z).im ^ 2 = ((g 0 0 * z.re + g 0 1) ^ 2 + (g 0 0 * z.im) ^ 2) /
      ((g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2) := by
  obtain ⟨h1, h2⟩ := re_im_smul g hg z
  have hN := normSq_pos g z
  have h3 : (g 0 0 * g 1 1 - g 0 1 * g 1 0) ^ 2 = 1 := by rw [← sq_abs, hg, one_pow]
  rw [h1, h2, div_pow, div_pow, ← add_div, div_eq_div_iff (by positivity) hN.ne']
  linear_combination (-(z.im ^ 2) * ((g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2)) * h3

/-- The pullback of a triple under a matrix. -/
def Form.comp (m : Form) (g : GL (Fin 2) ℝ) : Form where
  u := m.u * g 0 0 ^ 2 - 2 * m.v * (g 0 0 * g 1 0) + m.w * g 1 0 ^ 2
  v := -(m.u * (g 0 0 * g 0 1)) + m.v * (g 0 0 * g 1 1 + g 0 1 * g 1 0) - m.w * (g 1 0 * g 1 1)
  w := m.u * g 0 1 ^ 2 - 2 * m.v * (g 0 1 * g 1 1) + m.w * g 1 1 ^ 2

/-- The wall function of a geodesic at the image of a point is that of the pulled back geodesic. -/
theorem wall_smul (m : Form) (g : GL (Fin 2) ℝ) (hg : |g 0 0 * g 1 1 - g 0 1 * g 1 0| = 1)
    (z : ℍ) : wall m (g • z) = wall (m.comp g) z := by
  have h1 := re_im_smul g hg z
  have hN := normSq_pos g z
  have hy := z.im_pos
  rw [wall, sq_smul g hg, h1.1, h1.2, wall]
  set N := (g 1 0 * z.re + g 1 1) ^ 2 + (g 1 0 * z.im) ^ 2 with hN'
  rw [div_eq_div_iff (by positivity) hy.ne', ← mul_div_assoc, ← mul_div_assoc,
    ← sub_div, mul_div_assoc', eq_div_iff hN.ne', div_add' _ _ _ hN.ne', div_mul_eq_mul_div,
    div_mul_cancel₀ _ hN.ne', hN']
  simp only [Form.comp]
  ring

/-- The pullback preserves the bilinear form. -/
theorem pair_comp (m n : Form) (g : GL (Fin 2) ℝ) (hg : |g 0 0 * g 1 1 - g 0 1 * g 1 0| = 1) :
    (m.comp g).pair (n.comp g) = m.pair n := by
  have h3 : (g 0 0 * g 1 1 - g 0 1 * g 1 0) ^ 2 = 1 := by rw [← sq_abs, hg, one_pow]
  simp only [Form.comp, Form.pair]
  linear_combination (m.v * n.v - (m.u * n.w + n.u * m.w) / 2) * h3

/-- The entries of the matrix of a reflection. -/
theorem refl_entries (n : Form) (hn : n.pair n = 1) : refl n hn 0 0 = n.v ∧
    refl n hn 0 1 = -n.w ∧ refl n hn 1 0 = n.u ∧ refl n hn 1 1 = -n.v :=
  ofEntries_apply _ _ _ _ _

/-- A reflection has determinant `-1`. -/
theorem refl_det (n : Form) (hn : n.pair n = 1) :
    refl n hn 0 0 * refl n hn 1 1 - refl n hn 0 1 * refl n hn 1 0 = -1 := by
  obtain ⟨h1, h2, h3, h4⟩ := refl_entries n hn
  rw [h1, h2, h3, h4]
  simp only [Form.pair] at hn; linarith

/-- The determinant of a reflection has absolute value `1`. -/
theorem refl_abs (n : Form) (hn : n.pair n = 1) :
    |refl n hn 0 0 * refl n hn 1 1 - refl n hn 0 1 * refl n hn 1 0| = 1 := by
  rw [refl_det, abs_neg, abs_one]

/-- The matrix of a reflection is an involution. -/
theorem refl_mul_self (n : Form) (hn : n.pair n = 1) : refl n hn * refl n hn = 1 := by
  obtain ⟨h1, h2, h3, h4⟩ := refl_entries n hn
  simp only [Form.pair] at hn
  ext i j
  rw [mul_apply]
  fin_cases i <;> fin_cases j <;> simp [h1, h2, h3, h4] <;> linarith

/-- The square of the product of two reflections, up to sign. -/
theorem neg_refl_mul_refl_sq (m n : Form) (hm : m.pair m = 1) (hn : n.pair n = 1) :
    (-(refl m hm * refl n hn)).val * (-(refl m hm * refl n hn)).val =
      (-(2 * m.pair n)) • (-(refl m hm * refl n hn)).val - 1 := by
  obtain ⟨a1, a2, a3, a4⟩ := refl_entries m hm
  obtain ⟨b1, b2, b3, b4⟩ := refl_entries n hn
  have e := mul_apply (refl m hm) (refl n hn)
  set g := refl m hm * refl n hn with hg
  have hdet : g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 := by
    rw [e, e, e, e]
    linear_combination (refl m hm 0 0 * refl m hm 1 1 - refl m hm 0 1 * refl m hm 1 0) *
      refl_det n hn - refl_det m hm
  have htr : g 0 0 + g 1 1 = 2 * m.pair n := by
    rw [e, e, a1, a2, a3, a4, b1, b2, b3, b4]; simp only [Form.pair]; ring
  ext i j
  rw [← Units.val_mul, neg_mul_neg, mul_apply, ← htr]
  fin_cases i <;> fin_cases j <;> simp
  · linear_combination -hdet
  · ring
  · ring
  · linear_combination -hdet

/-- The reflection in `n` acts on the wall functions as the reflection in a root acts on vectors. -/
theorem wall_refl (m n : Form) (hn : n.pair n = 1) (z : ℍ) :
    wall m (refl n hn • z) = wall m z - 2 * m.pair n * wall n z := by
  obtain ⟨h1, h2, h3, h4⟩ := refl_entries n hn
  have hy := z.im_pos
  rw [wall_smul _ _ (refl_abs n hn), wall, wall, wall, mul_div_assoc', ← sub_div]
  congr 1
  simp only [Form.comp, Form.pair, h1, h2, h3, h4] at hn ⊢
  linear_combination (m.u * (z.re ^ 2 + z.im ^ 2) - 2 * m.v * z.re + m.w) * hn

/-- Points on a geodesic are fixed by the reflection in it. -/
theorem refl_smul_eq (n : Form) (hn : n.pair n = 1) (z : ℍ) (hz : wall n z = 0) :
    refl n hn • z = z := by
  obtain ⟨h1, h2, h3, h4⟩ := refl_entries n hn
  have hy := z.im_pos
  obtain ⟨e1, e2⟩ := re_im_smul (refl n hn) (refl_abs n hn) z
  rw [wall, div_eq_zero_iff, or_iff_left hy.ne'] at hz
  simp only [Form.pair] at hn
  rw [h1, h2, h3, h4] at e1
  rw [h3, h4] at e2
  have hN : (n.u * z.re + -n.v) ^ 2 + (n.u * z.im) ^ 2 = 1 := by
    linear_combination n.u * hz + hn
  rw [hN, div_one] at e1 e2
  refine UpperHalfPlane.ext (Complex.ext ?_ ?_)
  · rw [coe_re, coe_re, e1]; linear_combination n.v * hz + z.re * hn
  · rw [coe_im, coe_im, e2]

/-- The non-negative side of a geodesic, without denominators. -/
theorem mem_wall_iff {n : Form} {z : ℍ} :
    0 ≤ wall n z ↔ 0 ≤ n.u * (z.re ^ 2 + z.im ^ 2) - 2 * n.v * z.re + n.w := by
  rw [wall, le_div_iff₀ z.im_pos, zero_mul]

/-- Every geodesic is the image of the imaginary axis. -/
theorem exists_comp_eq (n : Form) (hn : n.pair n = 1) : ∃ g : GL (Fin 2) ℝ,
    |g 0 0 * g 1 1 - g 0 1 * g 1 0| = 1 ∧ n.comp g = ⟨0, -1, 0⟩ := by
  obtain ⟨u, v, w⟩ := n
  simp only [Form.pair] at hn
  have mk : ∀ a b c d : ℝ, |a * d - b * c| = 1 → ∃ g : GL (Fin 2) ℝ, g 0 0 = a ∧ g 0 1 = b ∧
      g 1 0 = c ∧ g 1 1 = d := by
    intro a b c d h
    exact ⟨ofEntries a b c d fun h' => by rw [h', abs_zero] at h; exact zero_ne_one h,
      ofEntries_apply _ _ _ _ _⟩
  have key : ∀ a b c d : ℝ, a * d - b * c = 1 ∨ a * d - b * c = -1 →
      u * a ^ 2 - 2 * v * (a * c) + w * c ^ 2 = 0 →
      -(u * (a * b)) + v * (a * d + b * c) - w * (c * d) = -1 →
      u * b ^ 2 - 2 * v * (b * d) + w * d ^ 2 = 0 → ∃ g : GL (Fin 2) ℝ,
        |g 0 0 * g 1 1 - g 0 1 * g 1 0| = 1 ∧ Form.comp ⟨u, v, w⟩ g = ⟨0, -1, 0⟩ := by
    intro a b c d h h1 h2 h3
    have h' := (abs_eq zero_le_one).2 h
    obtain ⟨g, g1, g2, g3, g4⟩ := mk a b c d h'
    refine ⟨g, by rw [g1, g2, g3, g4]; exact h', ?_⟩
    simp only [Form.comp, g1, g2, g3, g4, h1, h2, h3]
  by_cases hu : u = 0
  · subst hu
    have hv : (v - 1) * (v + 1) = 0 := by linear_combination hn
    rcases mul_eq_zero.1 hv with h | h
    · have : v = 1 := by linarith
      subst this
      exact key 1 (-w / 2) 0 (-1) (by norm_num) (by ring) (by ring) (by ring)
    · have : v = -1 := by linarith
      subst this
      exact key 1 (-w / 2) 0 1 (by norm_num) (by ring) (by ring) (by ring)
  · refine key ((v + 1) / u) (-(v - 1) / 2) 1 (-u / 2) (Or.inr ?_) ?_ ?_ ?_
    · linear_combination (-(v + 1) / 2) * mul_inv_cancel₀ hu
    · linear_combination ((v + 1) ^ 2 * u⁻¹ - w) * mul_inv_cancel₀ hu - u⁻¹ * hn
    · linear_combination (-(v + 1) / 2) * mul_inv_cancel₀ hu - hn / 2
    · linear_combination (-u / 4) * hn

/-- An element of `SL(2, ℝ)` with a fixed point is determined, as a map, by the square of its
automorphy factor there. -/
theorem smul_eq_of_factor {g : SL(2, ℝ)} {A : ℍ}
    (hg : g • A = A) {a b c d : ℝ}
    (hA : (a * A + b : ℂ) = A * (c * A + d))
    (hj : ((g 1 0 : ℂ) * A + g 1 1) ^ 2 = (c * A + d : ℂ) ^ 2) (z : ℍ) :
    ((g • z : ℍ) : ℂ) = (a * z + b) / (c * z + d) := by
  have h1 : ∀ z : ℍ, ((g • z : ℍ) : ℂ) = ((g 0 0 : ℂ) * z + g 0 1) / ((g 1 0 : ℂ) * z + g 1 1) :=
    fun z => coe_specialLinearGroup_apply g z
  have h0 : ((g 1 0 : ℂ) * A + g 1 1) ≠ 0 := by
    have := denom_ne_zero (g : GL (Fin 2) ℝ) A
    simpa [denom] using this
  have h2 := h1 A
  rw [hg, eq_div_iff h0] at h2
  have him : (A : ℂ).im ≠ 0 := A.im_ne_zero
  have real : ∀ s t s' t' : ℝ, (s * A + t : ℂ) = s' * A + t' → s = s' ∧ t = t' := by
    intro s t s' t' h
    have i1 := congrArg Complex.im h
    simp at i1
    have i2 : s = s' := i1.resolve_right A.im_ne_zero
    subst i2
    exact ⟨rfl, by exact_mod_cast add_left_cancel h⟩
  rw [h1]
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 hj with h | h
  · obtain ⟨r1, r2⟩ := real _ _ _ _ h
    obtain ⟨r3, r4⟩ := real (g 0 0) (g 0 1) a b (by rw [← h2, hA, h])
    rw [r1, r2, r3, r4]
  · obtain ⟨r1, r2⟩ := real (g 1 0) (g 1 1) (-c) (-d) (by rw [h]; push_cast; ring)
    obtain ⟨r3, r4⟩ := real (g 0 0) (g 0 1) (-a) (-b) (by
      rw [← h2, h]; push_cast; linear_combination hA)
    rw [r1, r2, r3, r4]
    push_cast
    rw [← neg_div_neg_eq]
    congr 1 <;> ring

end MathlibExt.UpperHalfPlaneWall
