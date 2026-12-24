import QOU.Core.HyperbolicVolume.SixJSymbol
import QOU.Core.HyperbolicVolume.TruncatedGram
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The signs of the cofactors

For dihedral angles `α` whose sum at each vertex is less than `π`, the cofactors of the Gram matrix
are negative on the diagonal and positive outside it, and the determinant is negative. So the four
vertices lie beyond infinity.

Archimedean step: T3 gcof_signs
-/

set_option autoImplicit false

open Real

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain

/-- **The angles of a truncated tetrahedron**: they are nonnegative, and at each vertex their sum is
less than `π`. -/
def IsAngles (α : Fin 6 → ℝ) : Prop :=
  (∀ e, 0 ≤ α e) ∧ ∀ i, ∑ j, α (triple i j) < π

theorem sin_mul_sin_lt {a b g : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hg : 0 ≤ g) (h : a + b + g < π) :
    sin b * sin g < cos a + cos g * cos b := by
  have h1 : cos (π - (b + g)) < cos a :=
    cos_lt_cos_of_nonneg_of_le_pi ha (by linarith) (by linarith)
  rw [cos_pi_sub, cos_add] at h1
  linarith

theorem neg_sin_mul_sin_lt {b c d : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (h : b + c + d < π) :
    -(sin b * sin c) < cos b * cos c + cos d := by
  have h1 : cos (π - d) < cos (b - c) := by
    rw [← cos_abs (b - c)]
    refine cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith) ?_
    rw [abs_lt]; constructor <;> linarith
  rw [cos_pi_sub, cos_sub] at h1
  linarith

/-- The sign of a cofactor on the diagonal. -/
theorem diag_neg {a b g : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hg : 0 ≤ g) (h : a + b + g < π) :
    1 - cos a ^ 2 - cos b ^ 2 - cos g ^ 2 - 2 * cos a * cos b * cos g < 0 := by
  have h1 := sin_mul_sin_lt ha hb hg h
  have h2 : 0 ≤ sin b * sin g :=
    mul_nonneg (sin_nonneg_of_nonneg_of_le_pi hb (by linarith))
      (sin_nonneg_of_nonneg_of_le_pi hg (by linarith))
  have h3 : (sin b * sin g) ^ 2 = (1 - cos b ^ 2) * (1 - cos g ^ 2) := by
    rw [mul_pow, sin_sq, sin_sq]
  nlinarith [mul_pos (sub_pos.2 h1) (add_pos_of_nonneg_of_pos h2 (h2.trans_lt h1))]

theorem minor_lt {A B σ τ c : ℝ} (hσ : 0 ≤ σ) (hτ : 0 ≤ τ) (hA : σ < A) (hB : τ < B) :
    (-(σ * τ) ≤ c → 0 < A * B + c) ∧
      (-(σ * τ) < c → (σ ^ 2 - A ^ 2) * (τ ^ 2 - B ^ 2) < (A * B + c) ^ 2) := by
  have h : 0 < A * B - σ * τ := by
    linear_combination mul_pos (sub_pos.2 hA) (hτ.trans_lt hB) + mul_nonneg hσ (sub_pos.2 hB).le
  refine ⟨fun hc => by linarith, fun hc => ?_⟩
  calc (σ ^ 2 - A ^ 2) * (τ ^ 2 - B ^ 2) ≤ (A * B - σ * τ) ^ 2 := by
        linear_combination sq_nonneg (A * τ - B * σ)
    _ < _ := pow_lt_pow_left₀ (by linarith) h.le two_ne_zero

/-- The sign of a cofactor outside the diagonal, and of a minor. -/
theorem offdiag {a b c d g e : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (hg : 0 ≤ g)
    (he : 0 ≤ e) (h1 : a + b + g < π) (h2 : c + d + g < π) (h3 : b + d + e < π) :
    0 < (cos a + cos g * cos b) * (cos c + cos g * cos d) +
      (1 - cos g ^ 2) * (cos b * cos d + cos e) ∧
    (g ≠ 0 → (1 - cos a ^ 2 - cos b ^ 2 - cos g ^ 2 - 2 * cos a * cos b * cos g) *
      (1 - cos c ^ 2 - cos d ^ 2 - cos g ^ 2 - 2 * cos c * cos d * cos g) <
        ((cos a + cos g * cos b) * (cos c + cos g * cos d) +
          (1 - cos g ^ 2) * (cos b * cos d + cos e)) ^ 2) := by
  have p1 := sin_mul_sin_lt ha hb hg h1
  have p2 := sin_mul_sin_lt hc hd hg h2
  have p3 := neg_sin_mul_sin_lt hb hd he h3
  have sg : 0 ≤ sin g := sin_nonneg_of_nonneg_of_le_pi hg (by linarith)
  have sb : 0 ≤ sin b := sin_nonneg_of_nonneg_of_le_pi hb (by linarith)
  have sd : 0 ≤ sin d := sin_nonneg_of_nonneg_of_le_pi hd (by linarith)
  have qg := sin_sq_add_cos_sq g
  have qb := sin_sq_add_cos_sq b
  have qd := sin_sq_add_cos_sq d
  set A := cos a + cos g * cos b with hA
  set B := cos c + cos g * cos d with hB
  have e1 : 1 - cos a ^ 2 - cos b ^ 2 - cos g ^ 2 - 2 * cos a * cos b * cos g =
      (sin b * sin g) ^ 2 - A ^ 2 := by
    rw [mul_pow, sin_sq, sin_sq, hA]; ring
  have e2 : 1 - cos c ^ 2 - cos d ^ 2 - cos g ^ 2 - 2 * cos c * cos d * cos g =
      (sin d * sin g) ^ 2 - B ^ 2 := by
    rw [mul_pow, sin_sq, sin_sq, hB]; ring
  have e3 : 1 - cos g ^ 2 = sin g ^ 2 := by rw [sin_sq]
  have hσ := mul_nonneg sb sg
  have hτ := mul_nonneg sd sg
  have h := minor_lt hσ hτ p1 p2 (c := sin g ^ 2 * (cos b * cos d + cos e))
  rw [e1, e2, e3]
  refine ⟨h.1 ?_, fun h0 => h.2 ?_⟩
  · have := mul_nonneg (sq_nonneg (sin g)) (by linarith : 0 ≤ cos b * cos d + cos e + sin b * sin d)
    linear_combination this
  · have sg' : 0 < sin g := sin_pos_of_pos_of_lt_pi (lt_of_le_of_ne hg h0.symm) (by linarith)
    have := mul_pos (pow_pos sg' 2) (by linarith : 0 < cos b * cos d + cos e + sin b * sin d)
    linear_combination this

/-- **The signs of the cofactors and of the determinant.** -/
theorem gcof_signs {α : Fin 6 → ℝ} (h : IsAngles α) :
    (∀ i, gcof (fun e => cos (α e)) i i < 0) ∧
    (∀ i j, i ≠ j → 0 < gcof (fun e => cos (α e)) i j) ∧ gdet (fun e => cos (α e)) < 0 := by
  obtain ⟨h0, h1⟩ := h
  have t0 : α 0 + α 1 + α 2 < π := by simpa [Fin.sum_univ_three, triple] using h1 0
  have t1 : α 0 + α 4 + α 5 < π := by simpa [Fin.sum_univ_three, triple] using h1 1
  have t2 : α 3 + α 1 + α 5 < π := by simpa [Fin.sum_univ_three, triple] using h1 2
  have t3 : α 3 + α 4 + α 2 < π := by simpa [Fin.sum_univ_three, triple] using h1 3
  set x : Fin 6 → ℝ := fun e => cos (α e) with hx
  have key : ∀ a b c d g e : Fin 6, α a + α b + α g < π → α c + α d + α g < π →
      α b + α d + α e < π → ∀ u v w : ℝ,
      1 - x a ^ 2 - x b ^ 2 - x g ^ 2 - 2 * x a * x b * x g = v →
      1 - x c ^ 2 - x d ^ 2 - x g ^ 2 - 2 * x c * x d * x g = u →
      (x a + x g * x b) * (x c + x g * x d) + (1 - x g ^ 2) * (x b * x d + x e) = w →
      0 < w ∧ (α g ≠ 0 → u * v < w ^ 2) := by
    intro a b c d g e s1 s2 s3 u v w hv hu hw
    rw [← hv, ← hu, ← hw, mul_comm (1 - x c ^ 2 - x d ^ 2 - _ - _)]
    exact offdiag (h0 a) (h0 b) (h0 c) (h0 d) (h0 g) (h0 e) s1 s2 s3
  have hlt : ∀ i j, i < j → 0 < gcof x i j ∧
      (α (ev i j) ≠ 0 → gcof x i i * gcof x j j < gcof x i j ^ 2) := by
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd hij (by decide)
    · exact key 4 5 2 1 0 3 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0 by ring)
        (show _ = 1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0 by ring) rfl
    · exact key 3 5 2 0 1 4 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1 by ring)
        (show _ = 1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0 by ring) rfl
    · exact key 3 4 1 0 2 5 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2 by ring)
        (show _ = 1 - x 2 ^ 2 - x 1 ^ 2 - x 0 ^ 2 - 2 * x 2 * x 1 * x 0 by ring) rfl
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
    · exact key 3 1 4 0 5 2 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1 by ring)
        (show _ = 1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0 by ring) rfl
    · exact key 3 2 5 0 4 1 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2 by ring)
        (show _ = 1 - x 4 ^ 2 - x 5 ^ 2 - x 0 ^ 2 - 2 * x 4 * x 5 * x 0 by ring) rfl
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
    · exact key 4 2 5 1 3 0 (by linarith) (by linarith) (by linarith) _ _ _
        (show _ = 1 - x 3 ^ 2 - x 4 ^ 2 - x 2 ^ 2 - 2 * x 3 * x 4 * x 2 by ring)
        (show _ = 1 - x 3 ^ 2 - x 5 ^ 2 - x 1 ^ 2 - 2 * x 3 * x 5 * x 1 by ring) rfl
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
    · exact absurd hij (by decide)
  have evs : ∀ i j, ev j i = ev i j := by decide
  have hoff : ∀ i j, i ≠ j → 0 < gcof x i j ∧
      (α (ev i j) ≠ 0 → gcof x i i * gcof x j j < gcof x i j ^ 2) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact hlt i j h
    · have := hlt j i h
      rwa [gcof_symm, mul_comm, evs i j] at this
  refine ⟨fun i => ?_, fun i j hij => (hoff i j hij).1, ?_⟩
  · fin_cases i
    · exact diag_neg (h0 2) (h0 1) (h0 0) (by linarith)
    · exact diag_neg (h0 4) (h0 5) (h0 0) (by linarith)
    · exact diag_neg (h0 3) (h0 5) (h0 1) (by linarith)
    · exact diag_neg (h0 3) (h0 4) (h0 2) (by linarith)
  · by_cases hall : ∀ e, α e = 0
    · have : x = fun _ => 1 := funext fun e => by simp [hx, hall e]
      rw [this]; norm_num [gdet]
    · push_neg at hall
      obtain ⟨e, he⟩ := hall
      obtain ⟨i, j, hij, rfl⟩ : ∃ i j, i ≠ j ∧ ev i j = e :=
        (by decide : ∀ e, ∃ i j, i ≠ j ∧ ev i j = e) e
      have h2 := (hoff i j hij).2 he
      have h3 := gcof_jacobi x hij
      have h4 : 0 < 1 - x (ev i j) ^ 2 := by
        have hle : ∀ e, α e < π := by
          intro e
          have := h0 0; have := h0 1; have := h0 2; have := h0 3; have := h0 4; have := h0 5
          fin_cases e <;> simp <;> linarith
        have := sin_pos_of_pos_of_lt_pi (lt_of_le_of_ne (h0 _) (Ne.symm he)) (hle _)
        have h5 := sin_sq_add_cos_sq (α (ev i j))
        have := pow_pos this 2
        simp only [hx]; linarith
      by_contra hD
      have := mul_nonneg (not_lt.1 hD) h4.le
      linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
