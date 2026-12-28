import MathlibExt.HyperbolicReflection.Wall
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Triangles in the upper half-plane as cones of positive quadratic forms

The coordinates `|z|² / y`, `x / y`, `1 / y` identify the upper half-plane with the quadratic forms
of discriminant `1`, and wall functions with linear forms in these coordinates. The vertices of a
triangle are the dual basis of the wall functions of its sides, up to positive factors.
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane

/-- `n i` is the side opposite to the vertex `P i`. -/
structure IsTriangle (n : Fin 3 → Form) (P : Fin 3 → ℍ) : Prop where
  zero : ∀ i j, i ≠ j → wall (n i) (P j) = 0
  pos : ∀ i, 0 < wall (n i) (P i)

/-- The coordinates of a point. -/
noncomputable def qa (z : ℍ) : ℝ := (z.re ^ 2 + z.im ^ 2) / z.im
/-- The coordinate `x / y`. -/
noncomputable def qb (z : ℍ) : ℝ := z.re / z.im
/-- The coordinate `1 / y`. -/
noncomputable def qc (z : ℍ) : ℝ := z.im⁻¹

/-- The coordinate `1 / y` is positive. -/
theorem qc_pos (z : ℍ) : 0 < qc z := inv_pos.2 z.im_pos

/-- The quadratic form of a point has discriminant `1`. -/
theorem disc_eq (z : ℍ) : qa z * qc z - qb z ^ 2 = 1 := by
  have := z.im_pos
  simp only [qa, qb, qc]
  linear_combination (z.im * z.im⁻¹ + 1) * mul_inv_cancel₀ this.ne'

/-- A wall function is a linear form in the coordinates. -/
theorem wall_eq (n : Form) (z : ℍ) : wall n z = n.u * qa z - 2 * n.v * qb z + n.w * qc z := by
  simp only [wall, qa, qb, qc]; ring

/-- A point is determined by its last two coordinates. -/
theorem ext_q {z z' : ℍ} (hb : qb z = qb z') (hc : qc z = qc z') : z = z' := by
  have h1 : z.im = z'.im := inv_injective hc
  have h2 : z.re = z'.re := by
    simp only [qb, h1] at hb
    exact (div_left_inj' z'.im_pos.ne').1 hb
  exact UpperHalfPlane.ext (Complex.ext h2 h1)

/-- The geodesic through two points, up to a factor. -/
noncomputable def cross (z z' : ℍ) : Form where
  u := qb z * qc z' - qc z * qb z'
  v := (qa z * qc z' - qc z * qa z') / 2
  w := qa z * qb z' - qb z * qa z'

/-- The determinant of the coordinates of three points. -/
noncomputable def det3 (x y z : ℍ) : ℝ :=
  (cross y z).u * qa x - 2 * (cross y z).v * qb x + (cross y z).w * qc x

/-- The determinant is invariant under cyclic permutations. -/
theorem det3_rotate (x y z : ℍ) : det3 y z x = det3 x y z := by
  simp only [det3, cross]; ring

variable {n : Fin 3 → Form} {P : Fin 3 → ℍ} (h : IsTriangle n P)
include h

/-- The vertices are the dual basis of the wall functions, up to positive factors. -/
theorem IsTriangle.repr (a b c : ℝ) :
    ∃ t : Fin 3 → ℝ, (∀ i, t i = ((n i).u * a - 2 * (n i).v * b + (n i).w * c) /
        wall (n i) (P i)) ∧ a = ∑ i, t i * qa (P i) ∧ b = ∑ i, t i * qb (P i) ∧
        c = ∑ i, t i * qc (P i) := by
  refine ⟨_, fun i => rfl, ?_⟩
  let L : Module.End ℝ (Fin 3 → ℝ) :=
    { toFun := fun x i => ((n i).u * x 0 - 2 * (n i).v * x 1 + (n i).w * x 2) / wall (n i) (P i)
      map_add' := fun x y => by ext i; simp only [Pi.add_apply]; ring
      map_smul' := fun r x => by
        ext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring }
  let Q : Module.End ℝ (Fin 3 → ℝ) :=
    { toFun := fun t => ![∑ i, t i * qa (P i), ∑ i, t i * qb (P i), ∑ i, t i * qc (P i)]
      map_add' := fun x y => by
        ext i; fin_cases i <;> simp [add_mul, Finset.sum_add_distrib]
      map_smul' := fun r x => by
        ext i; fin_cases i <;> simp [mul_assoc, Finset.mul_sum] }
  have h1 : L * Q = 1 := by
    refine LinearMap.ext fun t => funext fun i => ?_
    have h2 : L (Q t) i = (∑ j, t j * wall (n i) (P j)) / wall (n i) (P i) := by
      refine congrArg (· / wall (n i) (P i)) ?_
      simp only [Q, LinearMap.coe_mk, AddHom.coe_mk, Fin.sum_univ_three, Matrix.cons_val, wall_eq]
      ring
    rw [Module.End.mul_apply, h2, Finset.sum_eq_single i, mul_div_cancel_right₀ _ (h.pos i).ne',
      Module.End.one_apply]
    · intro j _ hij; rw [h.zero i j hij.symm, mul_zero]
    · intro hi; exact absurd (Finset.mem_univ i) hi
  have h3 : Q (L ![a, b, c]) = ![a, b, c] :=
    LinearMap.congr_fun (LinearMap.mul_eq_one_comm.1 h1) _
  exact ⟨(congrFun h3 0).symm, (congrFun h3 1).symm, (congrFun h3 2).symm⟩

/-- Every point is the combination of the vertices with its wall functions as coefficients. -/
theorem IsTriangle.repr_point (z : ℍ) : ∃ t : Fin 3 → ℝ,
    (∀ i, t i = wall (n i) z / wall (n i) (P i)) ∧ qa z = ∑ i, t i * qa (P i) ∧
      qb z = ∑ i, t i * qb (P i) ∧ qc z = ∑ i, t i * qc (P i) := by
  obtain ⟨t, h1, h2⟩ := h.repr (qa z) (qb z) (qc z)
  exact ⟨t, fun i => by rw [h1, wall_eq (n i) z], h2⟩

/-- A point is determined by its wall functions up to a positive factor. -/
theorem IsTriangle.eq_of_wall_eq {z z' : ℍ} {r : ℝ} (hr : 0 < r)
    (hw : ∀ i, wall (n i) z = r * wall (n i) z') : z = z' := by
  obtain ⟨t, h1, h2, h3, h4⟩ := h.repr_point z
  obtain ⟨t', k1, k2, k3, k4⟩ := h.repr_point z'
  have e : ∀ i, t i = r * t' i := by intro i; rw [h1, k1, hw, mul_div_assoc]
  simp only [e, mul_assoc, ← Finset.mul_sum] at h2 h3 h4
  rw [← k2] at h2; rw [← k3] at h3; rw [← k4] at h4
  have d1 := disc_eq z
  have d2 := disc_eq z'
  rw [h2, h3, h4] at d1
  have d3 : r ^ 2 = 1 := by linear_combination d1 - r ^ 2 * d2
  have d4 : r = 1 := by nlinarith
  rw [d4, one_mul] at h3 h4
  exact ext_q h3 h4

/-- The wall functions do not vanish together on the triangle. -/
theorem IsTriangle.sum_pos {z : ℍ} (hz : z ∈ {z | ∀ i, 0 ≤ wall (n i) z}) :
    0 < wall (n 0) z + wall (n 1) z + wall (n 2) z := by
  have h0 := hz 0
  have h1 := hz 1
  have h2 := hz 2
  by_contra! h3
  have e : ∀ i, wall (n i) z = 0 := by intro i; fin_cases i <;> simp <;> linarith
  obtain ⟨t, k1, -, -, k4⟩ := h.repr_point z
  have := qc_pos z
  simp [k1, e] at k4
  linarith

omit h in
/-- The bilinear form of two points is positive. It is twice the hyperbolic cosine of their
distance. -/
theorem form_nonneg (z z' : ℍ) : 0 ≤ qa z * qc z' + qa z' * qc z - 2 * qb z * qb z' := by
  have h1 := z.im_pos
  have h2 := z'.im_pos
  have : qa z * qc z' + qa z' * qc z - 2 * qb z * qb z' =
      ((z.re - z'.re) ^ 2 + z.im ^ 2 + z'.im ^ 2) / (z.im * z'.im) := by
    simp only [qa, qb, qc]
    rw [eq_div_iff (mul_pos h1 h2).ne']
    linear_combination ((z.re ^ 2 + z.im ^ 2 + z'.re ^ 2 + z'.im ^ 2 - 2 * z.re * z'.re) *
      (z.im * z.im⁻¹)) * mul_inv_cancel₀ h2.ne' + (z.re ^ 2 + z.im ^ 2 + z'.re ^ 2 + z'.im ^ 2 -
        2 * z.re * z'.re) * mul_inv_cancel₀ h1.ne'
  rw [this]; positivity

omit h in
/-- A non-negative combination of points lies in the cone over the upper half-plane. -/
theorem combine_pos {t : Fin 3 → ℝ} (ht : ∀ i, 0 ≤ t i) (P : Fin 3 → ℍ) (i : Fin 3) :
    t i ^ 2 ≤ (∑ i, t i * qa (P i)) * (∑ i, t i * qc (P i)) - (∑ i, t i * qb (P i)) ^ 2 := by
  let f : Fin 3 → Fin 3 → ℝ := fun i j =>
    qa (P i) * qc (P j) + qa (P j) * qc (P i) - 2 * qb (P i) * qb (P j)
  have key : (∑ i, t i * qa (P i)) * (∑ i, t i * qc (P i)) - (∑ i, t i * qb (P i)) ^ 2 =
      t 0 ^ 2 + t 1 ^ 2 + t 2 ^ 2 +
        (t 0 * t 1 * f 0 1 + t 0 * t 2 * f 0 2 + t 1 * t 2 * f 1 2) := by
    simp only [Fin.sum_univ_three, f]
    linear_combination t 0 ^ 2 * disc_eq (P 0) + t 1 ^ 2 * disc_eq (P 1) +
      t 2 ^ 2 * disc_eq (P 2)
  rw [key]
  have k1 := mul_nonneg (mul_nonneg (ht 0) (ht 1)) (form_nonneg (P 0) (P 1))
  have k2 := mul_nonneg (mul_nonneg (ht 0) (ht 2)) (form_nonneg (P 0) (P 2))
  have k3 := mul_nonneg (mul_nonneg (ht 1) (ht 2)) (form_nonneg (P 1) (P 2))
  have s0 := sq_nonneg (t 0)
  have s1 := sq_nonneg (t 1)
  have s2 := sq_nonneg (t 2)
  fin_cases i <;> simp <;> linarith

end MathlibExt.UpperHalfPlaneWall
