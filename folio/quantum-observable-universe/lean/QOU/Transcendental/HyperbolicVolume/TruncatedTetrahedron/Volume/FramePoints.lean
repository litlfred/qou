import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient

/-!
# Distances of the ideal points

The twelve ideal points are different, and the distances in the nearer and in the farther triangle
at a vertex are related through the edge lengths.

Archimedean step: T3 len_zpt
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

/-- The last coordinate of an ideal point of an edge. -/
noncomputable def height (x : Fin 6 → ℝ) (a : Fin 4 × Fin 4) : ℝ :=
  (edgePt (vert x) (expNeg x) a).2.2

theorem expNeg_lt_one (h : Signs x) {i j : Fin 4} (hij : i ≠ j) (hx : x (ev i j) ^ 2 < 1) :
    expNeg x i j < 1 := by
  obtain ⟨s0, s1, s2⟩ := expNeg_eq h hij
  refine lt_of_le_of_ne s1 fun h1 => ?_
  have h2 := coshL_sq_sub_one h.diag h.det hij
  have h3 : 0 < coshL x i j ^ 2 - 1 := by
    rw [h2]; exact div_pos (mul_pos (neg_pos.2 h.det) (sub_pos.2 hx))
      (mul_pos_of_neg_of_neg (h.diag i) (h.diag j))
  rw [h1] at s2
  rw [show coshL x i j = 1 by linarith] at h3
  norm_num at h3

theorem zpt_injective (h : Signs x) (hx : ∀ e, x e ^ 2 < 1) {a b : Fin 4 × Fin 4} (ha : a.1 ≠ a.2)
    (hb : b.1 ≠ b.2) (hab : a ≠ b) : zpt x a ≠ zpt x b := by
  intro hz
  obtain ⟨w, -, hw⟩ := exists_dual (det4_vert_ne_zero h)
  have ea := edgePt_eq h ha
  have eb := edgePt_eq h hb
  have ra : 0 < height x a := (edgePt_snd_pos h ha).2
  have rb : 0 < height x b := (edgePt_snd_pos h hb).2
  have hu : height x b • edgePt (vert x) (expNeg x) a = height x a • edgePt (vert x) (expNeg x) b := by
    rw [ea, eb, ← hz, smul_smul, smul_smul]
    exact congrArg (· • _) (mul_comm _ _)
  have sa := (expNeg_eq h ha).1
  have sb := (expNeg_eq h hb).1
  have hm : ∀ m, height x b * ((if a.1 = m then 1 else 0) + expNeg x a.1 a.2 *
      if a.2 = m then 1 else 0) = height x a * ((if b.1 = m then 1 else 0) + expNeg x b.1 b.2 *
        if b.2 = m then 1 else 0) := by
    intro m
    have := congrArg (lin (w m)) hu
    simpa only [lin_smul, edgePt, lin_add, hw] using this
  have m1 := hm a.1
  have m2 := hm a.2
  rw [if_pos rfl, if_neg ha.symm, mul_zero, add_zero, mul_one] at m1
  rw [if_neg ha, if_pos rfl, zero_add, mul_one] at m2
  by_cases h1 : b.1 = a.1
  · have h2 : b.1 ≠ a.2 := fun h2 => ha (h1.symm.trans h2)
    rw [if_neg h2, zero_add] at m2
    by_cases h3 : b.2 = a.2
    · exact hab (Prod.ext h1.symm h3.symm)
    · rw [if_neg h3, mul_zero, mul_zero] at m2
      exact (mul_pos rb sa).ne' m2
  · rw [if_neg h1, zero_add] at m1
    by_cases h3 : b.2 = a.1
    · rw [if_pos h3, mul_one] at m1
      have h4 : b.2 ≠ a.2 := fun h4 => ha (h3.symm.trans h4)
      rw [if_neg h4, mul_zero, add_zero] at m2
      by_cases h5 : b.1 = a.2
      · rw [if_pos h5, mul_one] at m2
        rw [h3, h5, expNeg_symm a.2 a.1] at m1
        have h6 := expNeg_lt_one h ha (hx _)
        rw [m1] at m2
        have : height x a * (1 - expNeg x a.1 a.2 ^ 2) = 0 := by linear_combination -m2
        exact (mul_pos ra (by nlinarith)).ne' this
      · rw [if_neg h5, mul_zero] at m2
        exact (mul_pos rb sa).ne' m2
    · rw [if_neg h3, mul_zero, mul_zero] at m1
      exact rb.ne' m1

theorem sq_dist_zpt (h : Signs x) {a b : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) (hb : b.1 ≠ b.2) :
    ‖zpt x a - zpt x b‖ ^ 2 * (height x a * height x b) =
      2 * Bf (edgePt (vert x) (expNeg x) a) (edgePt (vert x) (expNeg x) b) := by
  conv_rhs => rw [edgePt_eq h ha, edgePt_eq h hb, Bf_smul]
  have : 2 * Bf (liftB (some (zpt x a))) (liftB (some (zpt x b))) = ‖zpt x a - zpt x b‖ ^ 2 := by
    rw [Bf_liftB_some]
    simp only [liftB, Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im]
    ring
  rw [← this, height, height]
  ring

/-- The reflection in the truncating plane at `i`, for the scalar products. -/
theorem Bf_edgePt (h : Signs x) {i j k : Fin 4} (hij : i ≠ j) (hik : i ≠ k) :
    Bf (edgePt (vert x) (expNeg x) (i, j)) (edgePt (vert x) (expNeg x) (i, k)) =
      expNeg x i j * expNeg x i k *
        Bf (edgePt (vert x) (expNeg x) (j, i)) (edgePt (vert x) (expNeg x) (k, i)) := by
  obtain ⟨-, -, s2⟩ := expNeg_eq h hij
  obtain ⟨-, -, s2'⟩ := expNeg_eq h hik
  have hr : ∀ A B C D : ℝ × ℂ × ℝ, ∀ r r' : ℝ, Bf (A + r • B) (C + r' • D) =
      Bf A C + r' * Bf A D + r * Bf B C + r * r' * Bf B D := by
    intro A B C D r r'
    rw [Bf_add_left, Bf_smul_left, Bf_symm A, Bf_symm B, Bf_add_left, Bf_add_left, Bf_smul_left,
      Bf_smul_left, Bf_symm C, Bf_symm D, Bf_symm C, Bf_symm D]
    ring
  simp only [edgePt, hr, Bf_vert_vert h.diag h.det h.pos, coshL_self h.diag h.det]
  rw [expNeg_symm j i, expNeg_symm k i, coshL_symm j i]
  linear_combination (-(1 - expNeg x i k ^ 2) / 2) * s2 - (1 - expNeg x i j ^ 2) / 2 * s2'

/-- The difference of the logarithms of the distances. -/
noncomputable def gap (x : Fin 6 → ℝ) (i j : Fin 4) : ℝ :=
  Real.log (expNeg x i j * height x (j, i) / height x (i, j)) / 2

theorem gap_add_gap (h : Signs x) {i j : Fin 4} (hij : i ≠ j) :
    gap x i j + gap x j i = Real.log (expNeg x i j) := by
  have s0 := (expNeg_eq h hij).1.ne'
  have r1 : height x (i, j) ≠ 0 := (edgePt_snd_pos h (a := (i, j)) hij).2.ne'
  have r2 : height x (j, i) ≠ 0 := (edgePt_snd_pos h (a := (j, i)) hij.symm).2.ne'
  rw [gap, gap, expNeg_symm j i, Real.log_div (mul_ne_zero s0 r2) r1,
    Real.log_div (mul_ne_zero s0 r1) r2, Real.log_mul s0 r2, Real.log_mul s0 r1]
  ring

/-- **The distances in the nearer and in the farther triangle.** -/
theorem len_zpt (h : Signs x) (hx : ∀ e, x e ^ 2 < 1) {i j k : Fin 4} (hij : i ≠ j) (hik : i ≠ k)
    (hjk : j ≠ k) : len (zpt x (i, j)) (zpt x (i, k)) =
      len (zpt x (j, i)) (zpt x (k, i)) + gap x i j + gap x i k := by
  have s0 := (expNeg_eq h hij).1.ne'
  have s0' := (expNeg_eq h hik).1.ne'
  have r1 : height x (i, j) ≠ 0 := (edgePt_snd_pos h (a := (i, j)) hij).2.ne'
  have r2 : height x (j, i) ≠ 0 := (edgePt_snd_pos h (a := (j, i)) hij.symm).2.ne'
  have r3 : height x (i, k) ≠ 0 := (edgePt_snd_pos h (a := (i, k)) hik).2.ne'
  have r4 : height x (k, i) ≠ 0 := (edgePt_snd_pos h (a := (k, i)) hik.symm).2.ne'
  have n1 := norm_ne_zero_iff.2 (sub_ne_zero.2 (zpt_injective h hx (a := (i, j)) (b := (i, k)) hij hik
    fun e => hjk (congrArg Prod.snd e)))
  have n2 := norm_ne_zero_iff.2 (sub_ne_zero.2 (zpt_injective h hx (a := (j, i)) (b := (k, i))
    hij.symm hik.symm fun e => hjk (congrArg Prod.fst e)))
  have e1 := sq_dist_zpt h (a := (i, j)) (b := (i, k)) hij hik
  have e2 := sq_dist_zpt h (a := (j, i)) (b := (k, i)) hij.symm hik.symm
  rw [Bf_edgePt h hij hik] at e1
  have e3 : ‖zpt x (i, j) - zpt x (i, k)‖ ^ 2 * (height x (i, j) * height x (i, k)) =
      expNeg x i j * expNeg x i k * (‖zpt x (j, i) - zpt x (k, i)‖ ^ 2 *
        (height x (j, i) * height x (k, i))) := by
    rw [e1, e2]; ring
  have e4 := congrArg Real.log e3
  rw [Real.log_mul (pow_ne_zero 2 n1) (mul_ne_zero r1 r3), Real.log_mul r1 r3,
    Real.log_mul (mul_ne_zero s0 s0') (mul_ne_zero (pow_ne_zero 2 n2) (mul_ne_zero r2 r4)),
    Real.log_mul s0 s0', Real.log_mul (pow_ne_zero 2 n2) (mul_ne_zero r2 r4), Real.log_mul r2 r4,
    Real.log_pow, Real.log_pow] at e4
  rw [gap, gap, Real.log_div (mul_ne_zero s0 r2) r1, Real.log_div (mul_ne_zero s0' r4) r3,
    Real.log_mul s0 r2, Real.log_mul s0' r4, len, len]
  push_cast at e4
  linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
