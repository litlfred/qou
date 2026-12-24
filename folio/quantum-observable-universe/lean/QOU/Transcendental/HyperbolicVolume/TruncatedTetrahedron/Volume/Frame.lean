import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.GramSign
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Reflect

/-!
# A tetrahedron with given angles

`face x i` are four unit vectors with the scalar products `x`, the cosines of the dihedral angles,
and `vert x i` are the four vertices. The formulas are the ones for the hyperbolic triangle in which
the plane of the fourth vertex cuts the first three faces.

Archimedean step: T3 Bf_vert_vert
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem Bf_add_left (X Y Z : ℝ × ℂ × ℝ) : Bf (X + Y) Z = Bf X Z + Bf Y Z := by
  simp only [Bf, Prod.fst_add, Prod.snd_add, Complex.add_re, Complex.add_im]; ring

theorem Bf_smul_left (r : ℝ) (X Z : ℝ × ℂ × ℝ) : Bf (r • X) Z = r * Bf X Z := by
  simp only [Bf, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]; ring

theorem Bf_symm (X Y : ℝ × ℂ × ℝ) : Bf X Y = Bf Y X := by simp only [Bf]; ring

/-- The vector with the coordinates `x, p, q, y`; the form is `-(x² + p q + y²)`. -/
noncomputable def vec (x p q y : ℝ) : ℝ × ℂ × ℝ :=
  (x + (q - p) / 2, ⟨(p + q) / 2, y⟩, -x + (q - p) / 2)

theorem Bf_vec (x p q y x' p' q' y' : ℝ) :
    Bf (vec x p q y) (vec x' p' q' y') = -(x * x' + (p * q' + q * p') / 2 + y * y') := by
  simp only [Bf, vec]; ring

/-- The number `cos α₁₂ + cos α₀₁ cos α₀₂` with a square root of the cofactor `-(3, 3)` added. -/
noncomputable def coordA (x : Fin 6 → ℝ) : ℝ := x 2 + x 3 * x 4 + √(-gcof x 3 3)

/-- The norm of a vertex. -/
noncomputable def vnorm (x : Fin 6 → ℝ) (i : Fin 4) : ℝ := √(gcof x i i * gdet x)

/-- The first three faces. -/
noncomputable def face₃ (x : Fin 6 → ℝ) : Fin 3 → ℝ × ℂ × ℝ :=
  ![vec 1 0 0 0, vec (-x 3) (-1) (-(1 - x 3 ^ 2)) 0,
    vec (-x 4) ((1 - x 4 ^ 2) / coordA x) (coordA x) 0]

/-- **The faces.** -/
noncomputable def face (x : Fin 6 → ℝ) : Fin 4 → ℝ × ℂ × ℝ :=
  ![face₃ x 0, face₃ x 1, face₃ x 2, (gcof x 3 3)⁻¹ • (vnorm x 3 • vec 0 0 0 1 +
    (-gcof x 3 0) • face₃ x 0 + (-gcof x 3 1) • face₃ x 1 + (-gcof x 3 2) • face₃ x 2)]

/-- **The vertices.** -/
noncomputable def vert (x : Fin 6 → ℝ) (i : Fin 4) : ℝ × ℂ × ℝ :=
  (vnorm x i)⁻¹ • (gcof x i 0 • face x 0 + gcof x i 1 • face x 1 + gcof x i 2 • face x 2 +
    gcof x i 3 • face x 3)

/-- The scalar products of the vertices. -/
noncomputable def coshL (x : Fin 6 → ℝ) (i j : Fin 4) : ℝ :=
  -gdet x * gcof x i j / (vnorm x i * vnorm x j)

variable {x : Fin 6 → ℝ}

theorem coordA_pos (h : ∀ i, gcof x i i < 0) (h2 : 0 < x 2 + x 3 * x 4) : 0 < coordA x :=
  add_pos h2 (Real.sqrt_pos.2 (neg_pos.2 (h 3)))

theorem Bf_face (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) (h2 : 0 < x 2 + x 3 * x 4)
    (i j : Fin 4) : Bf (face x i) (face x j) = mat x (-1) i j := by
  have hA := (coordA_pos h h2).ne'
  have hAA : coordA x ^ 2 - 2 * (x 2 + x 3 * x 4) * coordA x + (1 - x 3 ^ 2) * (1 - x 4 ^ 2) = 0 := by
    have h3 : √(-gcof x 3 3) ^ 2 = -(1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) :=
      Real.sq_sqrt (neg_pos.2 (h 3)).le
    unfold coordA
    linear_combination h3
  have hN : vnorm x 3 ^ 2 = gcof x 3 3 * gdet x :=
    Real.sq_sqrt (mul_nonneg_of_nonpos_of_nonpos (h 3).le hD.le)
  have hC := (h 3).ne
  have s0 := sum_gcof_mul x 3 0
  have s1 := sum_gcof_mul x 3 1
  have s2 := sum_gcof_mul x 3 2
  have s3 := sum_gcof_mul x 3 3
  rw [Fin.sum_univ_four] at s0 s1 s2 s3
  rw [if_neg (by decide)] at s0 s1 s2
  rw [if_pos rfl] at s3
  have r0 : gcof x 3 0 * -1 + gcof x 3 1 * x 3 + gcof x 3 2 * x 4 + gcof x 3 3 * x 5 = 0 := s0
  have r1 : gcof x 3 0 * x 3 + gcof x 3 1 * -1 + gcof x 3 2 * x 2 + gcof x 3 3 * x 1 = 0 := s1
  have r2 : gcof x 3 0 * x 4 + gcof x 3 1 * x 2 + gcof x 3 2 * -1 + gcof x 3 3 * x 0 = 0 := s2
  have r3 : gcof x 3 0 * x 5 + gcof x 3 1 * x 1 + gcof x 3 2 * x 0 + gcof x 3 3 * -1 = -gdet x := s3
  have b00 : Bf (face x 0) (face x 0) = -1 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have b01 : Bf (face x 0) (face x 1) = x 3 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have b02 : Bf (face x 0) (face x 2) = x 4 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have b11 : Bf (face x 1) (face x 1) = -1 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have b12 : Bf (face x 1) (face x 2) = x 2 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; field_simp; linear_combination hAA
  have b22 : Bf (face x 2) (face x 2) = -1 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; field_simp; ring
  have e3 : ∀ Y, Bf (face x 3) Y = (gcof x 3 3)⁻¹ * (vnorm x 3 * Bf (vec 0 0 0 1) Y -
      gcof x 3 0 * Bf (face x 0) Y - gcof x 3 1 * Bf (face x 1) Y - gcof x 3 2 * Bf (face x 2) Y) := by
    intro Y
    show Bf ((gcof x 3 3)⁻¹ • _) Y = _
    rw [Bf_smul_left, Bf_add_left, Bf_add_left, Bf_add_left, Bf_smul_left, Bf_smul_left,
      Bf_smul_left, Bf_smul_left]
    show _ = (gcof x 3 3)⁻¹ * (_ - _ * Bf (face₃ x 0) Y - _ * Bf (face₃ x 1) Y - _ * Bf (face₃ x 2) Y)
    ring
  have v0 : Bf (vec 0 0 0 1) (face x 0) = 0 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have v1 : Bf (vec 0 0 0 1) (face x 1) = 0 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have v2 : Bf (vec 0 0 0 1) (face x 2) = 0 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have v3 : Bf (vec 0 0 0 1) (face x 3) = -((gcof x 3 3)⁻¹ * vnorm x 3) := by
    rw [Bf_symm, e3, Bf_symm (face x 0), Bf_symm (face x 1), Bf_symm (face x 2), v0, v1, v2, Bf_vec]
    ring
  have b30 : Bf (face x 3) (face x 0) = x 5 := by
    rw [e3, v0, b00, Bf_symm (face x 1), Bf_symm (face x 2), b01, b02, inv_mul_eq_iff_eq_mul₀ hC]
    linear_combination -r0
  have b31 : Bf (face x 3) (face x 1) = x 1 := by
    rw [e3, v1, b01, b11, Bf_symm (face x 2), b12, inv_mul_eq_iff_eq_mul₀ hC]
    linear_combination -r1
  have b32 : Bf (face x 3) (face x 2) = x 0 := by
    rw [e3, v2, b02, b12, b22, inv_mul_eq_iff_eq_mul₀ hC]
    linear_combination -r2
  have b33 : Bf (face x 3) (face x 3) = -1 := by
    rw [e3, v3, Bf_symm (face x 0), Bf_symm (face x 1), Bf_symm (face x 2), b30, b31, b32,
      inv_mul_eq_iff_eq_mul₀ hC]
    have : vnorm x 3 * -((gcof x 3 3)⁻¹ * vnorm x 3) = -gdet x := by
      field_simp; linear_combination -hN
    rw [this]
    linear_combination -r3
  fin_cases i <;> fin_cases j
  · exact b00
  · exact b01
  · exact b02
  · exact (Bf_symm _ _).trans b30
  · exact (Bf_symm _ _).trans b01
  · exact b11
  · exact b12
  · exact (Bf_symm _ _).trans b31
  · exact (Bf_symm _ _).trans b02
  · exact (Bf_symm _ _).trans b12
  · exact b22
  · exact (Bf_symm _ _).trans b32
  · exact b30
  · exact b31
  · exact b32
  · exact b33

theorem vnorm_pos (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) (i : Fin 4) : 0 < vnorm x i :=
  Real.sqrt_pos.2 (mul_pos_of_neg_of_neg (h i) hD)

theorem Bf_vert (Y : ℝ × ℂ × ℝ) (i : Fin 4) :
    Bf (vert x i) Y = (vnorm x i)⁻¹ * ∑ j, gcof x i j * Bf (face x j) Y := by
  rw [Fin.sum_univ_four, vert, Bf_smul_left, Bf_add_left, Bf_add_left, Bf_add_left, Bf_smul_left,
    Bf_smul_left, Bf_smul_left, Bf_smul_left]

theorem Bf_vert_face (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) (h2 : 0 < x 2 + x 3 * x 4)
    (i k : Fin 4) : Bf (vert x i) (face x k) = if i = k then -gdet x / vnorm x i else 0 := by
  rw [Bf_vert, Finset.sum_congr rfl fun j _ => by rw [Bf_face h hD h2 j k], sum_gcof_mul]
  split_ifs
  · rw [div_eq_inv_mul]
  · rw [mul_zero]

/-- **The scalar products of the vertices.** -/
theorem Bf_vert_vert (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) (h2 : 0 < x 2 + x 3 * x 4)
    (i j : Fin 4) : Bf (vert x i) (vert x j) = coshL x i j := by
  rw [Bf_vert, Finset.sum_congr rfl fun k _ => by rw [Bf_symm (face x k), Bf_vert_face h hD h2]]
  simp only [mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rw [coshL, div_eq_mul_inv, div_eq_mul_inv, mul_inv]
  ring

theorem coshL_self (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) (i : Fin 4) : coshL x i i = -1 := by
  have hN : vnorm x i * vnorm x i = gcof x i i * gdet x :=
    Real.mul_self_sqrt (mul_nonneg_of_nonpos_of_nonpos (h i).le hD.le)
  rw [coshL, hN, div_eq_iff (mul_pos_of_neg_of_neg (h i) hD).ne']; ring

theorem coshL_symm (i j : Fin 4) : coshL x i j = coshL x j i := by
  rw [coshL, coshL, gcof_symm, mul_comm (vnorm x i)]

/-- The square of the hyperbolic sine of an edge length. -/
theorem coshL_sq_sub_one (h : ∀ i, gcof x i i < 0) (hD : gdet x < 0) {i j : Fin 4} (hij : i ≠ j) :
    coshL x i j ^ 2 - 1 = -gdet x * (1 - x (ev i j) ^ 2) / (gcof x i i * gcof x j j) := by
  have hN : ∀ i, vnorm x i ^ 2 = gcof x i i * gdet x := fun i =>
    Real.sq_sqrt (mul_nonneg_of_nonpos_of_nonpos (h i).le hD.le)
  have hi := (h i).ne
  have hj := (h j).ne
  have hd := hD.ne
  have hJ := gcof_jacobi x hij
  rw [coshL, div_pow, mul_pow (vnorm x i), hN, hN]
  field_simp
  linear_combination -hJ

end QOU.HyperbolicVolume.TruncatedTetrahedron
