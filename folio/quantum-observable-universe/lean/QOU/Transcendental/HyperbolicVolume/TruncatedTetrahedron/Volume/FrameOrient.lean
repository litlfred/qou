import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameBasis
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.PlaneTurn

/-!
# The dihedral angle seen from an ideal point

At the ideal point `zpt x (i, j)` of the edge `i j`, the normals of the two faces that meet in this
edge enclose the dihedral angle, and the direction of turning is that of the permutation
`i, j, oth i j`, times the orientation of the four vertices.

Archimedean step: T3 nu_mul_conj_nu
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

/-- The orientation of two circles at a common point `z`. -/
theorem d4_liftB (P P' : ℝ × ℂ × ℝ) (z w : ℂ) (h : Bf P (liftB (some z)) = 0)
    (h' : Bf P' (liftB (some z)) = 0) : d4 P P' (liftB (some z)) (liftB (some w)) =
      ((z.re - w.re) ^ 2 + (z.im - w.im) ^ 2) * (nu P z * conj (nu P' z)).im := by
  have h1 := Bf_liftB_some P z
  have h2 := Bf_liftB_some P' z
  rw [h] at h1
  rw [h'] at h2
  have e1 : P.1 = 2 * (P.2.1.re * z.re + P.2.1.im * z.im) - P.2.2 * (z.re ^ 2 + z.im ^ 2) := by
    linarith
  have e2 : P'.1 = 2 * (P'.2.1.re * z.re + P'.2.1.im * z.im) - P'.2.2 * (z.re ^ 2 + z.im ^ 2) := by
    linarith
  simp only [d4, nu, liftB, Complex.sq_norm, Complex.normSq_apply, Complex.mul_im, Complex.mul_re,
    Complex.sub_re, Complex.sub_im, Complex.conj_re, Complex.conj_im, Complex.ofReal_re,
    Complex.ofReal_im]
  rw [e1, e2]
  ring

theorem d4_pair (A B C D : ℝ × ℂ × ℝ) (a b c d a' b' c' d' s : ℝ) :
    d4 (a • A + b • B + c • C + d • D) (a' • A + b' • B + c' • C + d' • D) (C + s • D)
      (D + s • C) = (1 - s ^ 2) * (a * b' - b * a') * d4 A B C D := by
  simp only [d4, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
    Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im]
  ring

variable {x : Fin 6 → ℝ}

/-- The ideal point of the edge from `i` to `j`, nearer to `i`. -/
noncomputable def zpt (x : Fin 6 → ℝ) (a : Fin 4 × Fin 4) : ℂ :=
  (edgePt (vert x) (expNeg x) a).2.1 / ((edgePt (vert x) (expNeg x) a).2.2 : ℂ)

theorem edgePt_eq (h : Signs x) {a : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) :
    edgePt (vert x) (expNeg x) a =
      (edgePt (vert x) (expNeg x) a).2.2 • liftB (some (zpt x a)) := by
  obtain ⟨hQ, h0⟩ := edgePt_snd_pos h ha
  set u := edgePt (vert x) (expNeg x) a with hu
  have e : (u.2.2 : ℂ) * zpt x a = u.2.1 := by
    rw [zpt, ← hu, mul_div_cancel₀ _ (Complex.ofReal_ne_zero.2 h0.ne')]
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · show u.1 = u.2.2 * ‖zpt x a‖ ^ 2
    have : ‖u.2.1‖ ^ 2 = u.2.2 ^ 2 * ‖zpt x a‖ ^ 2 := by
      rw [← e, norm_mul, mul_pow, Complex.norm_real, Real.norm_eq_abs, sq_abs]
    rw [Q, Complex.normSq_eq_norm_sq, this] at hQ
    refine mul_left_cancel₀ h0.ne' ?_
    linarith
  · show u.2.1 = u.2.2 • zpt x a
    rw [Complex.real_smul, e]
  · show u.2.2 = u.2.2 * 1
    rw [mul_one]

theorem Bf_face_self (h : Signs x) (k : Fin 4) : Bf (face x k) (face x k) = -1 := by
  rw [Bf_face h.diag h.det h.pos]
  fin_cases k <;> rfl

/-- The ideal points of an edge lie on the two faces that meet in it. -/
theorem Bf_face_zpt (h : Signs x) {a : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) {l : Fin 4} (h1 : l ≠ a.1)
    (h2 : l ≠ a.2) : Bf (face x l) (liftB (some (zpt x a))) = 0 := by
  have e : Bf (edgePt (vert x) (expNeg x) a) (face x l) = 0 := by
    rw [edgePt, Bf_add_left, Bf_smul_left, Bf_vert_face h.diag h.det h.pos,
      Bf_vert_face h.diag h.det h.pos, if_neg h1.symm, if_neg h2.symm, mul_zero, add_zero]
  rw [edgePt_eq h ha, Bf_smul_left] at e
  rw [Bf_symm]
  exact (mul_eq_zero.1 e).resolve_left (edgePt_snd_pos h ha).2.ne'

/-- The sign of the orientation of the vertices. -/
noncomputable def orient (x : Fin 6 → ℝ) : ℝ := ((SignType.sign (det4 (vert x)) : SignType) : ℝ)

theorem orient_sq (h : Signs x) : orient x ^ 2 = 1 := by
  unfold orient
  rcases lt_or_gt_of_ne (det4_vert_ne_zero h) with h | h
  · rw [sign_neg h]; simp
  · rw [sign_pos h]; simp

theorem orient_mul (h : Signs x) : 0 < orient x * det4 (vert x) := by
  unfold orient
  rcases lt_or_gt_of_ne (det4_vert_ne_zero h) with h | h
  · rw [sign_neg h]; simp [h]
  · rw [sign_pos h]; simp [h]

theorem d4_oth (v : Fin 4 → ℝ × ℂ × ℝ) {i j : Fin 4} (hij : i ≠ j) :
    d4 (v (oth i j).1) (v (oth i j).2) (v i) (v j) = par i j * det4 v := by
  fin_cases i <;> fin_cases j
  · exact absurd rfl hij
  · show d4 (v 2) (v 3) (v 0) (v 1) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 1) (v 3) (v 0) (v 2) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 1) (v 2) (v 0) (v 3) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 2) (v 3) (v 1) (v 0) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · exact absurd rfl hij
  · show d4 (v 0) (v 3) (v 1) (v 2) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 0) (v 2) (v 1) (v 3) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 1) (v 3) (v 2) (v 0) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 0) (v 3) (v 2) (v 1) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · exact absurd rfl hij
  · show d4 (v 0) (v 1) (v 2) (v 3) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 1) (v 2) (v 3) (v 0) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 0) (v 2) (v 3) (v 1) = 1 * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · show d4 (v 0) (v 1) (v 3) (v 2) = (-1) * d4 (v 0) (v 1) (v 2) (v 3)
    unfold d4; ring
  · exact absurd rfl hij

theorem d4_faces (h : Signs x) {i j : Fin 4} (hij : i ≠ j) :
    d4 (face x (oth i j).1) (face x (oth i j).2) (edgePt (vert x) (expNeg x) (i, j))
      (edgePt (vert x) (expNeg x) (j, i)) = (1 - expNeg x i j ^ 2) * ((1 - x (ev i j) ^ 2) *
        (vnorm x (oth i j).1 * vnorm x (oth i j).2 / gdet x ^ 2)) * (par i j * det4 (vert x)) := by
  have hd := h.det.ne
  have key : ∀ k l i j : Fin 4, ∀ e : Fin 6, mat x (-1) k k = -1 → mat x (-1) l l = -1 →
      mat x (-1) k l = x e → mat x (-1) l k = x e →
      (∀ f : Fin 4 → ℝ × ℂ × ℝ, ∑ m, f m = f k + f l + f i + f j) →
      d4 (face x k) (face x l) (edgePt (vert x) (expNeg x) (i, j))
        (edgePt (vert x) (expNeg x) (j, i)) = (1 - expNeg x i j ^ 2) * ((1 - x e ^ 2) *
          (vnorm x k * vnorm x l / gdet x ^ 2)) * d4 (vert x k) (vert x l) (vert x i) (vert x j) := by
    intro k l i j e h1 h2 h3 h4 hs
    rw [face_eq_sum h k, face_eq_sum h l, hs, hs, edgePt, edgePt]
    dsimp only
    rw [expNeg_symm j i, d4_pair, h1, h2, h3, h4]
    field_simp
  have hu : ∀ i j : Fin 4, i ≠ j → (Finset.univ : Finset (Fin 4)) = {(oth i j).1, (oth i j).2, i, j} ∧
      (oth i j).1 ∉ ({(oth i j).2, i, j} : Finset (Fin 4)) ∧
      (oth i j).2 ∉ ({i, j} : Finset (Fin 4)) ∧ i ∉ ({j} : Finset (Fin 4)) := by decide
  have hs : ∀ i j : Fin 4, i ≠ j → ∀ f : Fin 4 → ℝ × ℂ × ℝ,
      ∑ m, f m = f (oth i j).1 + f (oth i j).2 + f i + f j := by
    intro i j hij f
    obtain ⟨h1, h2, h3, h4⟩ := hu i j hij
    rw [h1, Finset.sum_insert h2, Finset.sum_insert h3, Finset.sum_insert h4, Finset.sum_singleton,
      ← add_assoc, ← add_assoc]
  have hm : ∀ i j : Fin 4, i ≠ j → mat x (-1) (oth i j).1 (oth i j).1 = -1 ∧
      mat x (-1) (oth i j).2 (oth i j).2 = -1 ∧ mat x (-1) (oth i j).1 (oth i j).2 = x (ev i j) ∧
      mat x (-1) (oth i j).2 (oth i j).1 = x (ev i j) := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl hij
      | exact ⟨rfl, rfl, rfl, rfl⟩
  obtain ⟨m1, m2, m3, m4⟩ := hm i j hij
  rw [key _ _ i j (ev i j) m1 m2 m3 m4 (hs i j hij), d4_oth _ hij]

/-- **The dihedral angle at an ideal point.** -/
theorem nu_mul_conj_nu (h : Signs x) {i j : Fin 4} (hij : i ≠ j) {S : ℝ} (hS : 0 ≤ S)
    (hS2 : S ^ 2 = 1 - x (ev i j) ^ 2) :
    nu (face x (oth i j).1) (zpt x (i, j)) * conj (nu (face x (oth i j).2) (zpt x (i, j))) =
      -(x (ev i j) : ℂ) + Complex.I * ((orient x * par i j * S : ℝ) : ℂ) := by
  have hoth : ∀ i j : Fin 4, i ≠ j → (oth i j).1 ≠ i ∧ (oth i j).1 ≠ j ∧ (oth i j).2 ≠ i ∧
      (oth i j).2 ≠ j ∧ ev j i = ev i j := by decide
  obtain ⟨o1, o2, o3, o4, o5⟩ := hoth i j hij
  have hpar : ∀ i j : Fin 4, i ≠ j → (par i j : ℝ) ^ 2 = 1 := by
    intro i j h
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl h
      | exact one_pow 2
      | exact neg_one_sq
  have hm : ∀ i j : Fin 4, i ≠ j → mat x (-1) (oth i j).1 (oth i j).2 = x (ev i j) := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | rfl
  have p1 := Bf_face_zpt h (a := (i, j)) hij o1 o2
  have p2 := Bf_face_zpt h (a := (i, j)) hij o3 o4
  have q1 := Bf_face_zpt h (a := (j, i)) hij.symm o2 o1
  have q2 := Bf_face_zpt h (a := (j, i)) hij.symm o4 o3
  have hre := nu_mul_conj_re p1 p2
  rw [Bf_face h.diag h.det h.pos, hm i j hij] at hre
  have hf := Bf_face_self h
  have n1 := nu_mul_conj_self (hf _) p1
  have n2 := nu_mul_conj_self (hf _) p2
  have hd := d4_faces h hij
  rw [edgePt_eq h (a := (i, j)) hij, edgePt_eq h (a := (j, i)) hij.symm] at hd
  have hsm : ∀ (A B C D : ℝ × ℂ × ℝ) (r r' : ℝ), d4 A B (r • C) (r' • D) = r * r' * d4 A B C D := by
    intro A B C D r r'
    simp only [d4, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
    ring
  rw [hsm, d4_liftB _ _ _ _ p1 p2] at hd
  set w := nu (face x (oth i j).1) (zpt x (i, j)) * conj (nu (face x (oth i j).2) (zpt x (i, j)))
    with hw
  have hnorm : w.re ^ 2 + w.im ^ 2 = 1 := by
    have : w * conj w = 1 := by
      rw [hw, map_mul, Complex.conj_conj]
      linear_combination conj (nu (face x (oth i j).2) (zpt x (i, j))) *
        nu (face x (oth i j).2) (zpt x (i, j)) * n1 + n2
    have := congrArg Complex.re this
    simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.one_re] at this
    linarith
  have him : w.im ^ 2 = S ^ 2 := by rw [hre] at hnorm; linarith
  have hε := orient_sq h
  have hp := hpar i j hij
  have hκ := orient_mul h
  have ρ1 := (edgePt_snd_pos h (a := (i, j)) hij).2
  have ρ2 := (edgePt_snd_pos h (a := (j, i)) hij.symm).2
  have goal : w.im = orient x * par i j * S := by
    rcases hS.eq_or_lt with h0 | h0
    · rw [← h0, mul_zero]
      rw [← h0] at him
      exact pow_eq_zero_iff two_ne_zero |>.1 (by rw [him]; ring)
    · have hx : 0 < 1 - x (ev i j) ^ 2 := by rw [← hS2]; exact pow_pos h0 2
      obtain ⟨s0, s1, s2⟩ := expNeg_eq h hij
      have hs : 0 < 1 - expNeg x i j ^ 2 := by
        have h2 := coshL_sq_sub_one h.diag h.det hij
        have h3 : 0 < coshL x i j ^ 2 - 1 := by
          rw [h2]; exact div_pos (mul_pos (neg_pos.2 h.det) hx)
            (mul_pos_of_neg_of_neg (h.diag i) (h.diag j))
        have : expNeg x i j ≠ 1 := fun h1 => by
          rw [h1] at s2
          have : coshL x i j = 1 := by linarith
          rw [this] at h3; norm_num at h3
        have := lt_of_le_of_ne s1 this
        nlinarith
      have hN : 0 < vnorm x (oth i j).1 * vnorm x (oth i j).2 / gdet x ^ 2 :=
        div_pos (mul_pos (vnorm_pos h.diag h.det _) (vnorm_pos h.diag h.det _))
          (sq_pos_of_neg h.det)
      have hpos : 0 < orient x * par i j * w.im := by
        have h4 := mul_pos (mul_pos hs (mul_pos hx hN)) hκ
        have h5 := congrArg (fun r => orient x * par i j * r) hd
        beta_reduce at h5
        have h6 : orient x * par i j * ((1 - expNeg x i j ^ 2) * ((1 - x (ev i j) ^ 2) *
            (vnorm x (oth i j).1 * vnorm x (oth i j).2 / gdet x ^ 2)) *
              (par i j * det4 (vert x))) = (1 - expNeg x i j ^ 2) * ((1 - x (ev i j) ^ 2) *
            (vnorm x (oth i j).1 * vnorm x (oth i j).2 / gdet x ^ 2)) *
              (orient x * det4 (vert x)) := by
          linear_combination ((1 - expNeg x i j ^ 2) * ((1 - x (ev i j) ^ 2) *
            (vnorm x (oth i j).1 * vnorm x (oth i j).2 / gdet x ^ 2)) *
              (orient x * det4 (vert x))) * hp
        rw [h6] at h5
        rw [← h5] at h4
        have h7 := mul_nonneg (mul_pos ρ1 ρ2).le (add_nonneg
          (sq_nonneg ((zpt x (i, j)).re - (zpt x (j, i)).re))
          (sq_nonneg ((zpt x (i, j)).im - (zpt x (j, i)).im)))
        by_contra hn
        have := mul_nonneg h7 (neg_nonneg.2 (not_lt.1 hn))
        linarith
      have h8 : (orient x * par i j * w.im) ^ 2 = S ^ 2 := by
        rw [mul_pow, mul_pow, hε, hp, him]; ring
      have h9 := (pow_left_inj₀ hpos.le h0.le two_ne_zero).1 h8
      rw [← h9]
      linear_combination (-w.im * par i j ^ 2) * hε - w.im * hp
  apply Complex.ext
  · rw [hre]; simp
  · rw [goal]; simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
