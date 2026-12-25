/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollCones

set_option autoImplicit false

/-!
# The perimeter coordinate of the plane, without angles

The unit circle of the `ℓ¹` norm is the square with corners `(1, 0), (0, 1), (-1, 0), (0, -1)`.
Walking around it at unit speed is the **perimeter parametrisation**

  `peri θ = (tri θ, tri (θ - 1))`,

where `tri` is the triangle wave of period `4` with `tri 0 = 1`, `tri 2 = -1`. It plays the
part of `(cos, sin)`, but it is piecewise linear, so everything about it is ring arithmetic and
the order. A quarter of the perimeter is a quarter turn: `peri (θ + 1)` is `peri θ` turned by
`J (x, y) = (-y, x)`, which keeps `det2`. So the turn from `peri a` to `peri (a + v)` can be read
off on the first edge, and it is positive exactly for `0 < v < 2`, the half-turn being `v = 2`
(`det2_peri_pos`, `det2_peri_nonneg`).

Every nonzero `x` is a positive multiple of one point of the square, at the coordinate
`pcoord x ∈ [0, 4)` (`eq_smul_peri_pcoord`).

We use `tri` on the bounded range `[-2, 18]` only, where it is `1` minus the distance to the
nearest of `0, 4, 8, 12, 16`; it is defined by that finite minimum, so it is visibly
continuous.

## What is a DEFINITION here

* `Bridge.tri θ` — the triangle wave on `[-2, 18]`.
* `Bridge.peri θ` — the perimeter parametrisation of the `ℓ¹` circle.
* `Bridge.pcoord x` — the perimeter coordinate of the ray of `x`.

## What is a THEOREM here

* `Bridge.peri_add_one`, `Bridge.peri_add_four` — the quarter turn and the period.
* `Bridge.det2_peri_nonneg`, `Bridge.det2_peri_pos` — **the turn from `peri a` to
  `peri (a + v)` is nonnegative for `0 ≤ v ≤ 2` and positive for `0 < v < 2`.**
* `Bridge.det2_peri_neg` — and negative for `2 < v < 4`.
* `Bridge.eq_smul_peri_pcoord` — every nonzero vector is a positive multiple of
  `peri (pcoord x)`.

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Bridge

/-- The triangle wave of period `4`, `tri 0 = 1`, `tri 2 = -1`, on the range `[-2, 18]`. -/
noncomputable def tri (θ : ℝ) : ℝ :=
  1 - min (min |θ| |θ - 4|) (min (min |θ - 8| |θ - 12|) |θ - 16|)

/-- **The perimeter parametrisation of the `ℓ¹` unit circle.** -/
noncomputable def peri (θ : ℝ) : ℝ × ℝ := (tri θ, tri (θ - 1))

lemma tri_of (k : ℕ) (hk : k ≤ 4) {θ : ℝ} (h1 : 4 * (k : ℝ) - 2 ≤ θ)
    (h2 : θ ≤ 4 * (k : ℝ) + 2) : tri θ = 1 - |θ - 4 * k| := by
  unfold tri
  congr 1
  have hk' : (k : ℝ) ≤ 4 := by exact_mod_cast hk
  have hb : |θ - 4 * k| ≤ 2 := abs_le.2 ⟨by linarith, by linarith⟩
  have far : ∀ j : ℕ, j ≠ k → 2 ≤ |θ - 4 * j| := by
    intro j hj
    rcases Nat.lt_or_gt_of_ne hj with h | h
    · have : (j : ℝ) + 1 ≤ k := by exact_mod_cast h
      rw [le_abs]; left; linarith
    · have : (k : ℝ) + 1 ≤ j := by exact_mod_cast h
      rw [le_abs]; right; linarith
  have e0 : |θ| = |θ - 4 * ((0 : ℕ) : ℝ)| := by simp
  have e1 : |θ - 4| = |θ - 4 * ((1 : ℕ) : ℝ)| := by norm_num
  have e2 : |θ - 8| = |θ - 4 * ((2 : ℕ) : ℝ)| := by norm_num
  have e3 : |θ - 12| = |θ - 4 * ((3 : ℕ) : ℝ)| := by norm_num
  have e4 : |θ - 16| = |θ - 4 * ((4 : ℕ) : ℝ)| := by norm_num
  have ge : ∀ j : ℕ, |θ - 4 * k| ≤ |θ - 4 * j| := by
    intro j
    by_cases hj : j = k
    · rw [hj]
    · exact hb.trans (far j hj)
  apply le_antisymm
  · interval_cases k
    · rw [e0]; exact (min_le_left _ _).trans (min_le_left _ _)
    · rw [e1]; exact (min_le_left _ _).trans (min_le_right _ _)
    · rw [e2]; exact (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_left _ _))
    · rw [e3]; exact (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_right _ _))
    · rw [e4]; exact (min_le_right _ _).trans (min_le_right _ _)
  · refine le_min (le_min ?_ ?_) (le_min (le_min ?_ ?_) ?_)
    · rw [e0]; exact ge 0
    · rw [e1]; exact ge 1
    · rw [e2]; exact ge 2
    · rw [e3]; exact ge 3
    · rw [e4]; exact ge 4

/-- The triangle wave changes sign over a half period. -/
lemma tri_add_two {y : ℝ} (h1 : -2 ≤ y) (h2 : y ≤ 14) : tri (y + 2) = - tri y := by
  -- `y` lies in `[4k - 2, 4k]` or `[4k, 4k + 2]` for some `k ≤ 3`
  obtain ⟨k, hk, hk1, hk2⟩ : ∃ k : ℕ, k ≤ 4 ∧ 4 * (k : ℝ) - 2 ≤ y ∧ y ≤ 4 * (k : ℝ) + 2 := by
    by_cases a : y ≤ 2
    · exact ⟨0, by norm_num, by push_cast; linarith, by push_cast; linarith⟩
    by_cases b : y ≤ 6
    · exact ⟨1, by norm_num, by push_cast; linarith, by push_cast; linarith⟩
    by_cases c : y ≤ 10
    · exact ⟨2, by norm_num, by push_cast; linarith, by push_cast; linarith⟩
    · exact ⟨3, by norm_num, by push_cast; linarith, by push_cast; linarith⟩
  have hk4 : (k : ℝ) ≤ 4 := by exact_mod_cast hk
  rcases le_total y (4 * k) with h | h
  · rw [tri_of k hk (by linarith) (by linarith), tri_of k hk hk1 hk2,
      abs_of_nonneg (by linarith : (0 : ℝ) ≤ y + 2 - 4 * k),
      abs_of_nonpos (by linarith : y - 4 * k ≤ 0)]
    ring
  · have hk3 : k + 1 ≤ 4 := by
      by_contra hc; push_neg at hc
      have : (4 : ℝ) ≤ k := by exact_mod_cast (show 4 ≤ k by omega)
      linarith
    rw [tri_of (k + 1) hk3 (by push_cast; linarith) (by push_cast; linarith),
      tri_of k hk hk1 hk2, abs_of_nonpos (by push_cast; linarith : y + 2 - 4 * ((k + 1 : ℕ) : ℝ) ≤ 0),
      abs_of_nonneg (by linarith : (0 : ℝ) ≤ y - 4 * k)]
    push_cast; ring

lemma tri_add_four {y : ℝ} (h1 : -2 ≤ y) (h2 : y ≤ 12) : tri (y + 4) = tri y := by
  rw [show y + 4 = (y + 2) + 2 by ring, tri_add_two (by linarith) (by linarith),
    tri_add_two h1 (by linarith), neg_neg]

/-- The quarter turn `J (x, y) = (-y, x)`. -/
def qturn (v : ℝ × ℝ) : ℝ × ℝ := (-v.2, v.1)

lemma det2_qturn (a b : ℝ × ℝ) : det2 (qturn a) (qturn b) = det2 a b := by
  unfold det2 qturn; ring

/-- **A quarter of the perimeter is a quarter turn.** -/
lemma peri_add_one {θ : ℝ} (h1 : -1 ≤ θ) (h2 : θ ≤ 15) : peri (θ + 1) = qturn (peri θ) := by
  unfold peri qturn
  have e : θ + 1 = (θ - 1) + 2 := by ring
  rw [e, tri_add_two (by linarith) (by linarith), show θ - 1 + 2 - 1 = θ by ring]

/-- **The period.** -/
lemma peri_add_four {θ : ℝ} (h1 : -1 ≤ θ) (h2 : θ ≤ 12) : peri (θ + 4) = peri θ := by
  unfold peri
  rw [tri_add_four (by linarith) (by linarith), show θ + 4 - 1 = (θ - 1) + 4 by ring,
    tri_add_four (by linarith) (by linarith)]

lemma peri_e0 {θ : ℝ} (h1 : 0 ≤ θ) (h2 : θ ≤ 1) : peri θ = (1 - θ, θ) := by
  unfold peri
  rw [tri_of 0 (by norm_num) (by norm_num; linarith) (by norm_num; linarith),
    tri_of 0 (by norm_num) (by norm_num; linarith) (by norm_num; linarith)]
  simp only [Nat.cast_zero, mul_zero, sub_zero]
  rw [abs_of_nonneg h1, abs_of_nonpos (by linarith : θ - 1 ≤ 0)]
  ext <;> simp <;> ring

lemma peri_e1 {θ : ℝ} (h1 : 1 ≤ θ) (h2 : θ ≤ 2) : peri θ = (1 - θ, 2 - θ) := by
  unfold peri
  rw [tri_of 0 (by norm_num) (by norm_num; linarith) (by norm_num; linarith),
    tri_of 0 (by norm_num) (by norm_num; linarith) (by norm_num; linarith)]
  simp only [Nat.cast_zero, mul_zero, sub_zero]
  rw [abs_of_nonneg (by linarith : (0 : ℝ) ≤ θ), abs_of_nonneg (by linarith : (0 : ℝ) ≤ θ - 1)]
  ext <;> simp <;> ring

lemma peri_e2 {θ : ℝ} (h1 : 2 ≤ θ) (h2 : θ ≤ 3) : peri θ = (θ - 3, 2 - θ) := by
  unfold peri
  rw [tri_of 1 (by norm_num) (by norm_num; linarith) (by norm_num; linarith),
    tri_of 0 (by norm_num) (by norm_num; linarith) (by norm_num; linarith)]
  simp only [Nat.cast_zero, Nat.cast_one, mul_zero, mul_one, sub_zero]
  rw [abs_of_nonpos (by linarith : θ - 4 ≤ 0), abs_of_nonneg (by linarith : (0 : ℝ) ≤ θ - 1)]
  ext <;> simp <;> ring

lemma peri_e3 {θ : ℝ} (h1 : 3 ≤ θ) (h2 : θ ≤ 4) : peri θ = (θ - 3, θ - 4) := by
  unfold peri
  rw [tri_of 1 (by norm_num) (by norm_num; linarith) (by norm_num; linarith),
    tri_of 1 (by norm_num) (by norm_num; linarith) (by norm_num; linarith)]
  simp only [Nat.cast_one, mul_one]
  rw [abs_of_nonpos (by linarith : θ - 4 ≤ 0), abs_of_nonpos (by linarith : θ - 1 - 4 ≤ 0)]
  ext <;> simp <;> ring

/-- The turn on the first edge. -/
lemma det2_peri_base {a v : ℝ} (ha0 : 0 ≤ a) (ha1 : a < 1) (hv0 : 0 ≤ v) (hv2 : v ≤ 2) :
    0 ≤ det2 (peri a) (peri (a + v)) ∧ (0 < v → v < 2 → 0 < det2 (peri a) (peri (a + v))) := by
  rw [peri_e0 ha0 ha1.le]
  set b := a + v with hb
  rcases le_total b 1 with h1 | h1
  · rw [peri_e0 (by linarith) h1]
    unfold det2; dsimp only
    constructor
    · nlinarith
    · intro h _; nlinarith
  rcases le_total b 2 with h2 | h2
  · rw [peri_e1 h1 h2]
    unfold det2; dsimp only
    constructor
    · nlinarith [mul_nonneg (sub_nonneg.2 h2) (sub_nonneg.2 ha1.le), mul_nonneg ha0 (sub_nonneg.2 h1)]
    · intro h h'
      rcases eq_or_lt_of_le ha0 with ha | ha
      · subst ha; nlinarith
      · nlinarith [mul_nonneg (sub_nonneg.2 h2) (sub_nonneg.2 ha1.le), mul_pos ha (show (0:ℝ) < 1 - a by linarith),
          mul_nonneg ha.le (sub_nonneg.2 h1)]
  · rw [peri_e2 h2 (by linarith)]
    unfold det2; dsimp only
    constructor
    · nlinarith [mul_nonneg ha0 (show (0:ℝ) ≤ 1 - a by linarith)]
    · intro _ h'
      nlinarith [mul_nonneg ha0 (show (0:ℝ) ≤ 1 - a by linarith),
        mul_pos (show (0:ℝ) < 1 - a by linarith) (show (0 : ℝ) < 2 - v by linarith)]

lemma det2_peri_aux (N : ℕ) : ∀ a v : ℝ, 0 ≤ a → a < N + 1 → N ≤ 12 → 0 ≤ v → v ≤ 2 →
    0 ≤ det2 (peri a) (peri (a + v)) ∧ (0 < v → v < 2 → 0 < det2 (peri a) (peri (a + v))) := by
  induction N with
  | zero => intro a v ha0 ha1 _ hv0 hv2; exact det2_peri_base ha0 (by simpa using ha1) hv0 hv2
  | succ N ih =>
    intro a v ha0 ha1 hN hv0 hv2
    push_cast at ha1
    by_cases h : a < N + 1
    · exact ih a v ha0 h (by omega) hv0 hv2
    · push_neg at h
      have hN' : (N : ℝ) ≤ 11 := by exact_mod_cast (show N ≤ 11 by omega)
      have e1 : peri a = qturn (peri (a - 1)) := by
        rw [← peri_add_one (by linarith) (by linarith), sub_add_cancel]
      have e2 : peri (a + v) = qturn (peri (a - 1 + v)) := by
        rw [← peri_add_one (by linarith) (by linarith)]; congr 1; ring
      rw [e1, e2, det2_qturn]
      exact ih (a - 1) v (by linarith) (by linarith) (by omega) hv0 hv2

/-- **The turn from `peri a` to `peri (a + v)` is nonnegative for `0 ≤ v ≤ 2`.** -/
theorem det2_peri_nonneg {a v : ℝ} (ha0 : 0 ≤ a) (ha1 : a ≤ 12) (hv0 : 0 ≤ v) (hv2 : v ≤ 2) :
    0 ≤ det2 (peri a) (peri (a + v)) :=
  (det2_peri_aux 12 a v ha0 (by push_cast; linarith) le_rfl hv0 hv2).1

/-- **The turn from `peri a` to `peri (a + v)` is positive for `0 < v < 2`.** -/
theorem det2_peri_pos {a v : ℝ} (ha0 : 0 ≤ a) (ha1 : a ≤ 12) (hv0 : 0 < v) (hv2 : v < 2) :
    0 < det2 (peri a) (peri (a + v)) :=
  (det2_peri_aux 12 a v ha0 (by push_cast; linarith) le_rfl hv0.le hv2.le).2 hv0 hv2

/-- **The turn from `peri a` to `peri (a + v)` is negative for `2 < v < 4`.** -/
theorem det2_peri_neg {a v : ℝ} (ha0 : 0 ≤ a) (ha1 : a ≤ 8) (hv0 : 2 < v) (hv2 : v < 4) :
    det2 (peri a) (peri (a + v)) < 0 := by
  have h := det2_peri_pos (a := a + v) (v := 4 - v) (by linarith) (by linarith) (by linarith)
    (by linarith)
  rw [show a + v + (4 - v) = a + 4 by ring, peri_add_four (by linarith) (by linarith),
    det2_swap] at h
  linarith

/-! ## The perimeter coordinate of a ray -/

/-- **The perimeter coordinate of the ray of `x`**, in `[0, 4)`. -/
noncomputable def pcoord (x : ℝ × ℝ) : ℝ :=
  if 0 < x.1 ∧ 0 ≤ x.2 then x.2 / (|x.1| + |x.2|)
  else if x.1 ≤ 0 ∧ 0 < x.2 then 1 - x.1 / (|x.1| + |x.2|)
  else if x.1 < 0 ∧ x.2 ≤ 0 then 2 - x.2 / (|x.1| + |x.2|)
  else 3 + x.1 / (|x.1| + |x.2|)

/-- **Every nonzero vector is a positive multiple of a point of the square**, at its perimeter
coordinate, which lies in `[0, 4)`. -/
theorem eq_smul_peri_pcoord {x : ℝ × ℝ} (hx : x ≠ 0) :
    0 ≤ pcoord x ∧ pcoord x < 4 ∧ x = (|x.1| + |x.2|) • peri (pcoord x) := by
  have hl := l1_pos hx
  set l := |x.1| + |x.2| with hldef
  have hl0 : l ≠ 0 := hl.ne'
  have key : ∀ a b : ℝ, a = x.1 / l → b = x.2 / l → x = l • (a, b) := by
    intro a b ha hb
    ext
    · simp only [Prod.smul_fst, smul_eq_mul, ha]; rw [mul_div_cancel₀ _ hl0]
    · simp only [Prod.smul_snd, smul_eq_mul, hb]; rw [mul_div_cancel₀ _ hl0]
  have hsum : |x.1| / l + |x.2| / l = 1 := by rw [← add_div, div_self hl0]
  unfold pcoord
  split_ifs with h1 h2 h3
  · obtain ⟨h1a, h1b⟩ := h1
    have e1 : |x.1| = x.1 := abs_of_pos h1a
    have e2 : |x.2| = x.2 := abs_of_nonneg h1b
    have hb0 : 0 ≤ x.2 / l := div_nonneg h1b hl.le
    have ha0 : 0 < x.1 / l := div_pos h1a hl
    rw [e1, e2] at hsum
    refine ⟨hb0, by linarith, ?_⟩
    rw [peri_e0 hb0 (by linarith)]
    exact key _ _ (by linarith) rfl
  · obtain ⟨h2a, h2b⟩ := h2
    have e1 : |x.1| = -x.1 := abs_of_nonpos h2a
    have e2 : |x.2| = x.2 := abs_of_pos h2b
    have hb0 : 0 < x.2 / l := div_pos h2b hl
    have ha0 : x.1 / l ≤ 0 := div_nonpos_of_nonpos_of_nonneg h2a hl.le
    rw [e1, e2, neg_div] at hsum
    refine ⟨by linarith, by linarith, ?_⟩
    rw [peri_e1 (by linarith) (by linarith)]
    exact key _ _ (by ring) (by linarith)
  · obtain ⟨h3a, h3b⟩ := h3
    have e1 : |x.1| = -x.1 := abs_of_neg h3a
    have e2 : |x.2| = -x.2 := abs_of_nonpos h3b
    have ha0 : x.1 / l < 0 := div_neg_of_neg_of_pos h3a hl
    have hb0 : x.2 / l ≤ 0 := div_nonpos_of_nonpos_of_nonneg h3b hl.le
    rw [e1, e2, neg_div, neg_div] at hsum
    refine ⟨by linarith, by linarith, ?_⟩
    rw [peri_e2 (by linarith) (by linarith)]
    exact key _ _ (by linarith) (by ring)
  · -- the remaining case: `x.1 ≥ 0`, `x.2 < 0`
    have h4a : 0 ≤ x.1 := by
      by_contra hc; push_neg at hc
      exact h3 ⟨hc, by by_contra hd; push_neg at hd; exact h2 ⟨hc.le, hd⟩⟩
    have h4b : x.2 < 0 := by
      by_contra hd; push_neg at hd
      rcases eq_or_lt_of_le h4a with he | he
      · rcases eq_or_lt_of_le hd with hf | hf
        · exact hx (Prod.ext he.symm hf.symm)
        · exact h2 ⟨he.symm.le, hf⟩
      · exact h1 ⟨he, hd⟩
    have e1 : |x.1| = x.1 := abs_of_nonneg h4a
    have e2 : |x.2| = -x.2 := abs_of_neg h4b
    have ha0 : 0 ≤ x.1 / l := div_nonneg h4a hl.le
    have hb0 : x.2 / l < 0 := div_neg_of_neg_of_pos h4b hl
    rw [e1, e2, neg_div] at hsum
    refine ⟨by linarith, by linarith, ?_⟩
    rw [peri_e3 (by linarith) (by linarith)]
    exact key _ _ (by ring) (by linarith)

end Bridge

end QOU.MathlibExt.PL
