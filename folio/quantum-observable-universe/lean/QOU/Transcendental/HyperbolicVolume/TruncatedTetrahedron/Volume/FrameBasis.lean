import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameFuture

/-!
# The faces and the vertices are bases

Archimedean step: T3 face_eq_sum
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem d4_comb (A B C E : ℝ × ℂ × ℝ) (r n a b c : ℝ) :
    d4 A B C (r • (n • E + a • A + b • B + c • C)) = r * n * d4 A B C E := by
  simp only [d4, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
    Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
  ring

theorem d4_vec (p q p' q' x x' : ℝ) : d4 (vec 1 0 0 0) (vec x p q 0) (vec x' p' q' 0) (vec 0 0 0 1) =
    p' * q - p * q' := by
  simp only [d4, vec]; ring

variable {x : Fin 6 → ℝ}

theorem det4_face_ne_zero (h : Signs x) : det4 (face x) ≠ 0 := by
  have hA := coordA_pos h.diag h.pos
  have hR0 := Real.sqrt_pos.2 (neg_pos.2 (h.diag 3))
  have hR : √(-gcof x 3 3) ^ 2 = -(1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) :=
    Real.sq_sqrt (neg_pos.2 (h.diag 3)).le
  have e : det4 (face x) = (gcof x 3 3)⁻¹ * vnorm x 3 *
      ((1 - x 4 ^ 2) / coordA x * -(1 - x 3 ^ 2) - -1 * coordA x) := by
    rw [← d4_vec (-1) (-(1 - x 3 ^ 2)) ((1 - x 4 ^ 2) / coordA x) (coordA x) (-x 3) (-x 4)]
    exact d4_comb _ _ _ _ _ _ _ _ _
  have e2 : (1 - x 4 ^ 2) / coordA x * -(1 - x 3 ^ 2) - -1 * coordA x = 2 * √(-gcof x 3 3) := by
    field_simp
    unfold coordA
    linear_combination -hR
  rw [e, e2]
  exact mul_ne_zero (mul_ne_zero (inv_ne_zero (h.diag 3).ne) (vnorm_pos h.diag h.det 3).ne')
    (mul_ne_zero (by norm_num) hR0.ne')

theorem eq_zero_of_Bf {Z : ℝ × ℂ × ℝ} (h : ∀ Y, Bf Z Y = 0) : Z = 0 := by
  have h1 := h (0, 0, 1)
  have h2 := h (1, 0, 0)
  have h3 := h (0, 1, 0)
  have h4 := h (0, Complex.I, 0)
  simp only [Bf, Complex.zero_re, Complex.zero_im, Complex.one_re, Complex.one_im, Complex.I_re,
    Complex.I_im] at h1 h2 h3 h4
  refine prod_ext ?_ ?_ ?_ ?_
  · show Z.1 = 0; linarith
  · show Z.2.1.re = 0; linarith
  · show Z.2.1.im = 0; linarith
  · show Z.2.2 = 0; linarith

theorem Bf_fsum (Z : ℝ × ℂ × ℝ) (c : Fin 4 → ℝ) (X : Fin 4 → ℝ × ℂ × ℝ) :
    Bf Z (∑ i, c i • X i) = ∑ i, c i * Bf Z (X i) := by
  rw [Fin.sum_univ_four, Fin.sum_univ_four, Bf_symm, Bf_add_left, Bf_add_left, Bf_add_left]
  simp only [Bf_smul_left, Bf_symm Z]

/-- A vector is determined by its scalar products with the faces. -/
theorem eq_of_Bf_face (h : Signs x) {Y Z : ℝ × ℂ × ℝ} (hYZ : ∀ k, Bf Y (face x k) = Bf Z (face x k)) :
    Y = Z := by
  have h0 : Y + (-1 : ℝ) • Z = 0 := by
    refine eq_zero_of_Bf fun W => ?_
    obtain ⟨c, hc⟩ := exists_coords_of_det4_ne_zero (det4_face_ne_zero h) W
    rw [← hc, Bf_fsum]
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [Bf_add_left, Bf_smul_left, hYZ]; ring
  rw [neg_one_smul, ← sub_eq_add_neg] at h0
  exact sub_eq_zero.1 h0

/-- **The faces in terms of the vertices.** -/
theorem face_eq_sum (h : Signs x) (k : Fin 4) :
    face x k = ∑ m, (mat x (-1) k m * (vnorm x m / -gdet x)) • vert x m := by
  refine eq_of_Bf_face h fun n => ?_
  rw [Bf_symm (∑ m, _), Bf_fsum, Bf_face h.diag h.det h.pos]
  simp only [Bf_symm (face x n), Bf_vert_face h.diag h.det h.pos, mul_ite, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true]
  have := h.det.ne
  have := (vnorm_pos h.diag h.det n).ne'
  field_simp

theorem det4_vert_ne_zero (h : Signs x) : det4 (vert x) ≠ 0 := by
  intro h0
  obtain ⟨v, hv, hk⟩ := exists_lin_kill h0
  refine hv ?_
  have e : ∀ Y, lin v Y = 0 := by
    intro Y
    obtain ⟨c, hc⟩ := exists_coords_of_det4_ne_zero (det4_face_ne_zero h) Y
    rw [← hc, lin_sum]
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [face_eq_sum h, lin_sum, Finset.sum_eq_zero fun m _ => by rw [hk, mul_zero], mul_zero]
  have h1 := e (1, 0, 0)
  have h2 := e (0, 1, 0)
  have h3 := e (0, Complex.I, 0)
  have h4 := e (0, 0, 1)
  simp [lin] at h1 h2 h3 h4
  funext i
  fin_cases i
  exacts [h1, h2, h3, h4]

end QOU.HyperbolicVolume.TruncatedTetrahedron
