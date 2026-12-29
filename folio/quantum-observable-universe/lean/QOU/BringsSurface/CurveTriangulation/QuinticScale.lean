import QOU.BringsSurface.CurveTriangulation.QuinticSign

/-!
# Solutions with the same ratio of forms

Over an integral domain of characteristic zero in which every element has roots of all orders, two
nonzero solutions of the equations of Bring's curve with proportional values of `(P, Q)` differ by a
permutation of the coordinates and a common factor.
-/

set_option autoImplicit false

namespace QOU.Brings.QuinticRoots

open Finset Equiv

section Ring

variable {K L : Type*} [CommRing K] [CommRing L]

/-- A ring homomorphism maps solutions to solutions. -/
theorem IsB.map {v : Fin 5 → K} (h : IsB v) (f : K →+* L) : IsB fun i => f (v i) := by
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨?_, ?_, ?_⟩ <;> simp only [← map_pow, ← map_sum, h1, h2, h3, map_zero]

theorem formP_map (v : Fin 5 → K) (f : K →+* L) : formP (fun i => f (v i)) = f (formP v) := by
  simp only [formP, e4, map_mul, map_pow, map_add, map_neg, map_ofNat]

theorem formQ_map (v : Fin 5 → K) (f : K →+* L) : formQ (fun i => f (v i)) = f (formQ v) := by
  simp only [formQ, e5, map_mul, map_pow, map_ofNat]

/-- Powers of a permutation that rescales the coordinates. -/
theorem comp_pow {v : Fin 5 → K} {g : Perm (Fin 5)} {l : K} (hg : v ∘ g = l • v) (n : ℕ) :
    v ∘ (g ^ n : Perm (Fin 5)) = l ^ n • v := by
  induction n with
  | zero => simp
  | succ n ih =>
    funext i
    have h1 := congrFun ih (g i)
    have h2 := congrFun hg i
    simp only [Function.comp_apply, Pi.smul_apply, smul_eq_mul, pow_succ, Perm.mul_apply] at h1 h2 ⊢
    rw [h1, h2]; ring

end Ring

variable {K : Type*} [CommRing K] [IsDomain K] [CharZero K]

/-- A polynomial of degree at most four with five roots is zero. -/
theorem coeffs_eq_zero {s1 s2 s3 s4 s5 : K}
    (key : ∀ x : K, s1 * x ^ 4 - s2 * x ^ 3 + s3 * x ^ 2 + s4 * x + s5 = 0) :
    s1 = 0 ∧ s2 = 0 ∧ s3 = 0 ∧ s4 = 0 ∧ s5 = 0 := by
  have c : ∀ (n : ℕ) (a : K), n ≠ 0 → (n : K) * a = 0 → a = 0 := fun n a hn h =>
    (mul_eq_zero.1 h).resolve_left (Nat.cast_ne_zero.2 hn)
  have k0 := key 0
  have k1 := key 1
  have k2 := key (-1)
  have k3 := key 2
  have k4 := key (-2)
  have g5 : s5 = 0 := by linear_combination k0
  have g1 : s1 = 0 := c 24 _ (by norm_num) (by push_cast; linear_combination k3 + k4 - 4 * k1 - 4 * k2 + 6 * k0)
  have g3 : s3 = 0 := c 2 _ (by norm_num) (by push_cast; linear_combination k1 + k2 - 2 * k0 - 2 * g1)
  have g2 : s2 = 0 := c 12 _ (by norm_num) (by push_cast; linear_combination -(k3 - k4 - 2 * k1 + 2 * k2))
  have g4 : s4 = 0 := c 2 _ (by norm_num) (by push_cast; linear_combination k1 - k2 + 2 * g2)
  exact ⟨g1, g2, g3, g4, g5⟩

/-- The roots of a quintic `x⁵ + a x - b` solve the three equations. -/
theorem isB_of_prod_sub {a b : K} {v : Fin 5 → K} (hv : ∀ x, ∏ i, (x - v i) = x ^ 5 + a * x - b) :
    IsB v ∧ e4 v = a ∧ e5 v = b := by
  have key : ∀ x : K, (v 0 + v 1 + v 2 + v 3 + v 4) * x ^ 4 -
      (v 0 * v 1 + v 0 * v 2 + v 0 * v 3 + v 0 * v 4 + v 1 * v 2 + v 1 * v 3 + v 1 * v 4 + v 2 * v 3 +
        v 2 * v 4 + v 3 * v 4) * x ^ 3 +
      (v 0 * v 1 * v 2 + v 0 * v 1 * v 3 + v 0 * v 1 * v 4 + v 0 * v 2 * v 3 + v 0 * v 2 * v 4 +
        v 0 * v 3 * v 4 + v 1 * v 2 * v 3 + v 1 * v 2 * v 4 + v 1 * v 3 * v 4 + v 2 * v 3 * v 4) * x ^ 2 +
      (a - e4 v) * x + (e5 v - b) = 0 := by
    intro x
    have := hv x
    rw [Fin.prod_univ_five] at this
    rw [e4, e5]; linear_combination -this
  obtain ⟨h1, h2, h3, g4, g5⟩ := coeffs_eq_zero key
  refine ⟨⟨?_, ?_, ?_⟩, (sub_eq_zero.1 g4).symm, sub_eq_zero.1 g5⟩ <;> simp only [Fin.sum_univ_five]
  · exact h1
  · linear_combination (v 0 + v 1 + v 2 + v 3 + v 4) * h1 - 2 * h2
  · linear_combination 3 * h3 - (v 0 + v 1 + v 2 + v 3 + v 4) * h2 + (v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 +
      v 3 ^ 2 + v 4 ^ 2) * h1

theorem formP_eq_zero {v : Fin 5 → K} : formP v = 0 ↔ e4 v = 0 := by simp [formP]

theorem formQ_eq_zero {v : Fin 5 → K} : formQ v = 0 ↔ e5 v = 0 := by simp [formQ]

/-- The two forms have no common zero on the curve. -/
theorem IsB.forms_ne {v : Fin 5 → K} (h : IsB v) (hv : v ≠ 0) : formP v ≠ 0 ∨ formQ v ≠ 0 := by
  by_contra hn
  push_neg at hn
  exact hv (h.eq_zero (formP_eq_zero.1 hn.1) (formQ_eq_zero.1 hn.2))

/-- **Points with the same ratio of forms differ by a permutation and a scalar.** -/
theorem IsB.exists_scale [DecidableEq K] (hroot : ∀ n : ℕ, 0 < n → ∀ a : K, ∃ z, z ^ n = a)
    {v w : Fin 5 → K} (h : IsB v) (h' : IsB w) (hv : v ≠ 0) (c : K) (hc : c ≠ 0)
    (hP : formP w = c * formP v) (hQ : formQ w = c * formQ v) :
    ∃ (l m : K) (g : Perm (Fin 5)), l ≠ 0 ∧ m ≠ 0 ∧ m • w = l • (v ∘ g) := by
  have hP' : e4 w ^ 5 = c * e4 v ^ 5 := by
    simp only [formP] at hP
    exact mul_left_cancel₀ (a := (-256 : K)) (by norm_num) (by linear_combination hP)
  have hQ' : e5 w ^ 4 = c * e5 v ^ 4 := by
    simp only [formQ] at hQ
    exact mul_left_cancel₀ (a := (3125 : K)) (by norm_num) (by linear_combination hQ)
  obtain ⟨l, m, hl, hm, h4, h5⟩ : ∃ l m : K, l ≠ 0 ∧ m ≠ 0 ∧ m ^ 4 * e4 w = l ^ 4 * e4 v ∧
      m ^ 5 * e5 w = l ^ 5 * e5 v := by
    by_cases h4 : e4 v = 0
    · have h5 : e5 v ≠ 0 := fun h5 => hv (h.eq_zero h4 h5)
      have h4' : e4 w = 0 := by
        rw [h4] at hP'; exact pow_eq_zero_iff (n := 5) (by norm_num) |>.1 (by linear_combination hP')
      have h5' : e5 w ≠ 0 := by
        intro h0; rw [h0] at hQ'
        exact mul_ne_zero hc (pow_ne_zero 4 h5) (by linear_combination -hQ')
      obtain ⟨l, hl⟩ := hroot 5 (by norm_num) (e5 w * e5 v ^ 4)
      refine ⟨l, e5 v, ?_, h5, by rw [h4, h4', mul_zero, mul_zero], by rw [hl]; ring⟩
      rintro rfl
      exact mul_ne_zero h5' (pow_ne_zero 4 h5) (by rw [← hl]; norm_num)
    · have h4' : e4 w ≠ 0 := by
        intro h0; rw [h0] at hP'
        exact mul_ne_zero hc (pow_ne_zero 5 h4) (by linear_combination -hP')
      obtain ⟨z, hz⟩ := hroot 4 (by norm_num) (e4 w * e4 v ^ 3)
      have hz0 : z ≠ 0 := by
        rintro rfl
        exact mul_ne_zero h4' (pow_ne_zero 3 h4) (by rw [← hz]; norm_num)
      by_cases h5 : e5 v = 0
      · refine ⟨z, e4 v, hz0, h4, by rw [hz]; ring, ?_⟩
        rw [h5] at hQ' ⊢
        have : e5 w = 0 := pow_eq_zero_iff (n := 4) (by norm_num) |>.1 (by linear_combination hQ')
        rw [this, mul_zero, mul_zero]
      have h5' : e5 w ≠ 0 := by
        intro h0; rw [h0] at hQ'
        exact mul_ne_zero hc (pow_ne_zero 4 h5) (by linear_combination -hQ')
      -- the factor `z / e₄` fits `e₄` and misses `e₅` by a fourth root of unity
      have hc20 : z ^ 20 = c * e4 v ^ 20 := by
        calc z ^ 20 = (z ^ 4) ^ 5 := by ring
          _ = e4 w ^ 5 * e4 v ^ 15 := by rw [hz]; ring
          _ = _ := by rw [hP']; ring
      have ho : (e5 w * e4 v ^ 5) ^ 4 = (z ^ 5 * e5 v) ^ 4 := by
        calc _ = e5 w ^ 4 * e4 v ^ 20 := by ring
          _ = z ^ 20 * e5 v ^ 4 := by rw [hQ', hc20]; ring
          _ = _ := by ring
      refine ⟨z * (e5 w * e4 v ^ 5), e4 v * (z ^ 5 * e5 v), mul_ne_zero hz0 (mul_ne_zero h5' (pow_ne_zero 5 h4)),
        mul_ne_zero h4 (mul_ne_zero (pow_ne_zero 5 hz0) h5), ?_, ?_⟩
      · rw [mul_pow, mul_pow z, ho, hz]; ring
      · calc _ = (z ^ 5 * e5 v) ^ 4 * (z ^ 5 * e5 v) * (e5 w * e4 v ^ 5) := by ring
          _ = _ := by rw [← ho]; ring
  obtain ⟨g, hg⟩ := (h.smul l).exists_perm (h'.smul m) (by rw [e4_smul, h4, e4_smul]) (by rw [e5_smul, h5, e5_smul])
  exact ⟨l, m, g, hl, hm, hg⟩

/-- The scalar of a permutation that rescales a solution with `P ≠ 0` is a fourth root of unity. -/
theorem IsB.pow_four {v : Fin 5 → K} (h : IsB v) {g : Perm (Fin 5)} {l : K} (hg : v ∘ g = l • v)
    (h4 : e4 v ≠ 0) : l ^ 4 = 1 := by
  have := congrArg e4 hg
  rw [h.e4_comp, e4_smul] at this
  exact mul_right_cancel₀ h4 (by rw [one_mul]; exact this.symm)

omit [CharZero K] in
/-- The scalar of a permutation that rescales a point with `Q ≠ 0` is a fifth root of unity. -/
theorem pow_five {v : Fin 5 → K} {g : Perm (Fin 5)} {l : K} (hg : v ∘ g = l • v)
    (h5 : e5 v ≠ 0) : l ^ 5 = 1 := by
  have := congrArg e5 hg
  rw [e5_comp, e5_smul] at this
  exact mul_right_cancel₀ h5 (by rw [one_mul]; exact this.symm)

/-- A permutation that rescales a solution with `P Q ≠ 0` fixes it. -/
theorem comp_eq_of_both {v : Fin 5 → K} (h : IsB v) {g : Perm (Fin 5)} {l : K} (hg : v ∘ g = l • v)
    (h4 : e4 v ≠ 0) (h5 : e5 v ≠ 0) : v ∘ g = v := by
  have hl : l = 1 := by
    have a := h.pow_four hg h4
    have b := pow_five hg h5
    linear_combination b - l * a
  rw [hg, hl, one_smul]

end QOU.Brings.QuinticRoots
