import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Frame
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.Pointwise

/-!
# The ideal points of the edges are finite

The sum of the four vertices is a point of `H³`, up to a positive factor, on the inner side of all
truncating planes. The two ideal points of each edge line are points of `ℂ`: the point `∞` lies
beyond the first face.

Archimedean step: T3 edgePt_snd_pos
-/

set_option autoImplicit false

open QOU.FluidDynamics

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

theorem Bf_self (X : ℝ × ℂ × ℝ) : Bf X X = Q X := by simp only [Bf, Q_eq]; ring

theorem causal_of_Bf_pos {X M : ℝ × ℂ × ℝ} (hX : 0 ≤ Q X) (hM : Causal M) (h : 0 < Bf X M) :
    Causal X := by
  have hq := hX
  rw [Q_eq] at hq
  have hp : 0 ≤ X.1 * X.2.2 := by nlinarith [sq_nonneg X.2.1.re, sq_nonneg X.2.1.im]
  rcases mul_nonneg_iff.1 hp with h' | h'
  · exact ⟨hX, h'.1, h'.2⟩
  · exfalso
    have hn : Causal ((-1 : ℝ) • X) := ⟨by rw [Q_smul]; linarith, by simpa using h'.1,
      by simpa using h'.2⟩
    have := Bf_nonneg hn hM
    rw [Bf_smul_left] at this
    linarith

/-- The signs on which the construction rests. -/
structure Signs (x : Fin 6 → ℝ) : Prop where
  diag : ∀ i, gcof x i i < 0
  off : ∀ i j, i ≠ j → 0 < gcof x i j
  det : gdet x < 0
  pos : 0 < x 2 + x 3 * x 4
  sq : ∀ e, x e ^ 2 ≤ 1

theorem signs_cos {α : Fin 6 → ℝ} (h : IsAngles α) : Signs fun e => Real.cos (α e) := by
  obtain ⟨h1, h2, h3⟩ := gcof_signs h
  refine ⟨h1, h2, h3, ?_, fun e => Real.cos_sq_le_one _⟩
  have t3 : α 3 + α 4 + α 2 < Real.pi := by simpa [Fin.sum_univ_three, triple] using h.2 3
  have := sin_mul_sin_lt (h.1 2) (h.1 4) (h.1 3) (by linarith)
  have h5 := mul_nonneg (Real.sin_nonneg_of_nonneg_of_le_pi (h.1 4) (by linarith [h.1 2, h.1 3]))
    (Real.sin_nonneg_of_nonneg_of_le_pi (h.1 3) (by linarith [h.1 2, h.1 4]))
  linarith

variable {x : Fin 6 → ℝ}

/-- `cosh l - sinh l`, for the edge length `l`. -/
noncomputable def expNeg (x : Fin 6 → ℝ) (i j : Fin 4) : ℝ := coshL x i j - √(coshL x i j ^ 2 - 1)

theorem expNeg_symm (i j : Fin 4) : expNeg x i j = expNeg x j i := by
  rw [expNeg, expNeg, coshL_symm]

theorem one_le_coshL (h : Signs x) {i j : Fin 4} (hij : i ≠ j) : 1 ≤ coshL x i j := by
  have h1 : 0 ≤ coshL x i j ^ 2 - 1 := by
    rw [coshL_sq_sub_one h.diag h.det hij]
    exact div_nonneg (mul_nonneg (neg_nonneg.2 h.det.le) (sub_nonneg.2 (h.sq _)))
      (mul_pos_of_neg_of_neg (h.diag i) (h.diag j)).le
  have h2 : 0 < coshL x i j := div_pos (mul_pos (neg_pos.2 h.det) (h.off i j hij))
    (mul_pos (vnorm_pos h.diag h.det i) (vnorm_pos h.diag h.det j))
  nlinarith

theorem expNeg_eq (h : Signs x) {i j : Fin 4} (hij : i ≠ j) :
    0 < expNeg x i j ∧ expNeg x i j ≤ 1 ∧ expNeg x i j ^ 2 + 1 = 2 * expNeg x i j * coshL x i j := by
  have h1 := one_le_coshL h hij
  have h2 : √(coshL x i j ^ 2 - 1) ^ 2 = coshL x i j ^ 2 - 1 := Real.sq_sqrt (by nlinarith)
  have h3 := Real.sqrt_nonneg (coshL x i j ^ 2 - 1)
  have h4 : expNeg x i j ^ 2 + 1 = 2 * expNeg x i j * coshL x i j := by
    unfold expNeg; linear_combination h2
  have h5 : 0 < expNeg x i j := by unfold expNeg; nlinarith
  refine ⟨h5, ?_, h4⟩
  unfold expNeg
  nlinarith

/-- The sum of the four vertices. -/
noncomputable def center (x : Fin 6 → ℝ) : ℝ × ℂ × ℝ :=
  vert x 0 + vert x 1 + vert x 2 + vert x 3

theorem Bf_vert_center (h : Signs x) (i : Fin 4) : 0 < Bf (vert x i) (center x) := by
  have e : Bf (vert x i) (center x) = ∑ j, coshL x i j := by
    rw [Bf_symm, center, Bf_add_left, Bf_add_left, Bf_add_left, Fin.sum_univ_four]
    simp only [Bf_vert_vert h.diag h.det h.pos, coshL_symm _ i]
  rw [e, Fin.sum_univ_four]
  have hs := coshL_self h.diag h.det
  have hl := fun j (hj : i ≠ j) => one_le_coshL h hj
  fin_cases i
  · have := hs 0; have := hl 1 (by decide); have := hl 2 (by decide); have := hl 3 (by decide)
    simp only [Fin.zero_eta] at *; linarith
  · have := hs 1; have := hl 0 (by decide); have := hl 2 (by decide); have := hl 3 (by decide)
    simp only [Fin.mk_one] at *; linarith
  · have := hs 2; have := hl 1 (by decide); have := hl 0 (by decide); have := hl 3 (by decide)
    simp only [Fin.reduceFinMk] at *; linarith
  · have := hs 3; have := hl 1 (by decide); have := hl 2 (by decide); have := hl 0 (by decide)
    simp only [Fin.reduceFinMk] at *; linarith

theorem center_causal (h : Signs x) : Causal (center x) ∧ 0 < Q (center x) := by
  have hQ : 0 < Q (center x) := by
    rw [← Bf_self]
    conv_rhs => rw [center]
    rw [Bf_add_left, Bf_add_left, Bf_add_left]
    have := Bf_vert_center h
    exact add_pos (add_pos (add_pos (this 0) (this 1)) (this 2)) (this 3)
  set m : ℝ × ℂ × ℝ := vec 0 (-1) 0 0 with hm
  have hmc : Causal m := ⟨by rw [← Bf_self, hm, Bf_vec]; norm_num, by rw [hm, vec]; norm_num,
    by rw [hm, vec]; norm_num⟩
  have hC := (h.diag 3).ne
  have f0 : Bf (face x 0) m = 0 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have f1 : Bf (face x 1) m = -(1 - x 3 ^ 2) / 2 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have f2 : Bf (face x 2) m = coordA x / 2 := by
    show Bf (vec _ _ _ _) (vec _ _ _ _) = _; rw [Bf_vec]; ring
  have f3 : Bf (face x 3) m =
      -(gcof x 3 1 * Bf (face x 1) m + gcof x 3 2 * Bf (face x 2) m) / gcof x 3 3 := by
    show Bf ((gcof x 3 3)⁻¹ • _) m = _
    rw [Bf_smul_left, Bf_add_left, Bf_add_left, Bf_add_left, Bf_smul_left, Bf_smul_left,
      Bf_smul_left, Bf_smul_left, hm, Bf_vec, ← hm, show Bf (face₃ x 0) m = 0 from f0]
    show _ * (_ + _ * Bf (face x 1) m + _ * Bf (face x 2) m) = _
    ring
  have k3 : Bf (vert x 3) m = 0 := by
    rw [Bf_vert, Fin.sum_univ_four, f3, f0]; field_simp; ring
  have hA := coordA_pos h.diag h.pos
  have hR : √(-gcof x 3 3) ^ 2 = -(1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2) :=
    Real.sq_sqrt (neg_pos.2 (h.diag 3)).le
  have hR0 := Real.sqrt_pos.2 (neg_pos.2 (h.diag 3))
  have k1 : 0 < Bf (vert x 1) m := by
    rw [Bf_vert]
    refine mul_pos (inv_pos.2 (vnorm_pos h.diag h.det 1)) ?_
    have e : ∑ j, gcof x 1 j * Bf (face x j) m = gdet x / gcof x 3 3 *
        ((√(-gcof x 3 3) ^ 2 + (x 2 + x 3 * x 4) * √(-gcof x 3 3)) / 2) := by
      have j1 := gcof_jacobi x (show (1 : Fin 4) ≠ 3 by decide)
      have j2 := gcof_minor x
      have j3 : x (ev 1 3) = x 4 := rfl
      rw [j3] at j1
      rw [Fin.sum_univ_four, f3, f0, f1, f2, gcof_symm x 3 1, div_mul_eq_mul_div, eq_div_iff hC]
      field_simp
      unfold coordA
      linear_combination (-(1 - x 3 ^ 2)) * j1 + (x 2 + x 3 * x 4 + √(-gcof x 3 3)) * j2 -
        gdet x * hR
    rw [e]
    exact mul_pos (div_pos_of_neg_of_neg h.det (h.diag 3))
      (half_pos (add_pos (pow_pos hR0 2) (mul_pos h.pos hR0)))
  have hX : Causal (vert x 1 + vert x 3) := by
    refine causal_of_Bf_pos (M := m) ?_ hmc (by rw [Bf_add_left, k3, add_zero]; exact k1)
    rw [Q_add, ← Bf_self, ← Bf_self]
    simp only [Bf_vert_vert h.diag h.det h.pos, coshL_self h.diag h.det]
    linarith [one_le_coshL h (show (1 : Fin 4) ≠ 3 by decide)]
  refine ⟨causal_of_Bf_pos hQ.le hX ?_, hQ⟩
  rw [Bf_symm, Bf_add_left]
  exact add_pos (Bf_vert_center h 1) (Bf_vert_center h 3)

/-- **The ideal points of the edges are finite.** -/
theorem edgePt_snd_pos (h : Signs x) {a : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) :
    Q (edgePt (vert x) (expNeg x) a) = 0 ∧ 0 < (edgePt (vert x) (expNeg x) a).2.2 := by
  obtain ⟨s0, -, s2⟩ := expNeg_eq h ha
  set u := edgePt (vert x) (expNeg x) a with hu
  have hQ : Q u = 0 := by
    rw [hu, edgePt, Q_add, Q_smul, ← Bf_self, ← Bf_self, Bf_symm (vert x a.1) (_ • _),
      Bf_smul_left]
    simp only [Bf_vert_vert h.diag h.det h.pos, coshL_self h.diag h.det]
    rw [coshL_symm]
    linear_combination -s2
  have hc : 0 < Bf u (center x) := by
    rw [hu, edgePt, Bf_add_left, Bf_smul_left]
    exact add_pos (Bf_vert_center h _) (mul_pos s0 (Bf_vert_center h _))
  have hcau := causal_of_Bf_pos hQ.ge (center_causal h).1 hc
  refine ⟨hQ, lt_of_le_of_ne hcau.2.2 fun h0 => ?_⟩
  have hf : 0 ≤ Bf u (face x 0) := by
    rw [hu, edgePt, Bf_add_left, Bf_smul_left, Bf_vert_face h.diag h.det h.pos,
      Bf_vert_face h.diag h.det h.pos]
    have hp := fun i => div_pos (neg_pos.2 h.det) (vnorm_pos h.diag h.det i)
    refine add_nonneg ?_ (mul_nonneg s0.le ?_) <;> split_ifs
    exacts [(hp _).le, le_rfl, (hp _).le, le_rfl]
  have hf' : Bf u (face x 0) = (u.2.2 - u.1) / 2 := by
    show Bf u (vec _ _ _ _) = _; simp only [Bf, vec]; ring
  rw [Q_eq, ← h0] at hQ
  rw [hf', ← h0] at hf
  have h1 : u.1 = 0 := le_antisymm (by linarith) hcau.2.1
  have h2 : u.2.1.re = 0 := by nlinarith [sq_nonneg u.2.1.re, sq_nonneg u.2.1.im]
  have h3 : u.2.1.im = 0 := by nlinarith [sq_nonneg u.2.1.re, sq_nonneg u.2.1.im]
  have : Bf u (center x) = 0 := by simp only [Bf, h1, h2, h3, ← h0]; ring
  exact hc.ne' this

end QOU.HyperbolicVolume.TruncatedTetrahedron
