/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Tactic
import QOU.QuantumGroup.CayleyBranchCuts

/-!
# Argument cuts as sign conditions on the Cayley pair, and the FiveTwo four-term wrap identity

Owner, 2026-12-07: *"See if we can do all the branch cuts etc."* Audit:
`docs/audits/2026-12-07-podles-bring-galois-connection.md` §2.

Everything here is algebra over an **abstract argument** `θ : ℂ → ℝ` with half-period `P`
(`ArgLike`): values in `(−P, P]`, the sign of `θ` is the sign of the imaginary part, the value `P`
is taken exactly on the negative reals, and `θ (x y) − θ x − θ y ∈ {0, ±2P}`. The single
archimedean step, that `Complex.arg` with `P = π` is `ArgLike`, is
`QOU/Transcendental/QuantumGroup/ArgLikeArg.lean`.

## Results

* `wrap`, `mul_eq_sub_wrap`: `θ (x y) = θ x + θ y − 2P · wrap x y`, `wrap ∈ {−1, 0, 1}`.
* `noWrap_iff_upper`: if `Im x > 0` and `Im y > 0`, no wrap **iff** `0 ≤ Im (x y)`; pair form
  `pair_noWrap_iff_upper`: iff `0 ≤ (mulC p p').1`, the first coordinate of the arctan law.
* `noWrap_iff_lower`: if `Im x < 0` and `Im y < 0`, no wrap **iff** `Im (x y) < 0`; pair form
  `pair_noWrap_iff_lower`.
* `noWrap_mixed`: opposite strict half planes never wrap.
* `eq_P_iff_pair`: the cut is `a = 0, b < 0`, the negative representative of the identity class
  `[0 : 1]`. Projectively the cut is not a locus; it is the sign of the representative.
* `four_term_wrap`: if `A (B C) = D D`, all nonzero, then
  `θ A + θ B + θ C − 2 θ D = 2P (wrap B C + wrap A (B C) − wrap D D)`.
* `fiveTwo_product`: on the 5₂ curve `x y³ − (x² + 1) y² + (x² + x + 1) y − x = 0`,
  `(1 − y)((1 − x y)(1 − y/x)) = (−y)(−y)`. So `argSum_eq_wraps`: the `argSum` of
  `FiveTwoPairSaddle` is `2P` times an integer sum of three wraps, each a sign condition on a
  pair product in the half-plane regimes.

No measured value enters.
-/

namespace QOU.QuantumGroup.CayleyBranchCuts

open Complex QOU.QuantumGroup.FormalProjectiveCayley

/-- An abstract argument with half-period `P`. -/
structure ArgLike (θ : ℂ → ℝ) (P : ℝ) : Prop where
  pos : 0 < P
  lower : ∀ z, -P < θ z
  upper : ∀ z, θ z ≤ P
  nonneg_iff : ∀ z, 0 ≤ θ z ↔ 0 ≤ z.im
  neg_iff : ∀ z, θ z < 0 ↔ z.im < 0
  pos_of_im_pos : ∀ z, 0 < z.im → 0 < θ z
  lt_of_im_ne : ∀ z, z.im ≠ 0 → θ z < P
  eq_P_iff : ∀ z, θ z = P ↔ z.re < 0 ∧ z.im = 0
  mul_cases : ∀ x y, x ≠ 0 → y ≠ 0 →
    θ (x * y) = θ x + θ y ∨ θ (x * y) = θ x + θ y - 2 * P ∨ θ (x * y) = θ x + θ y + 2 * P
  abs_lt_half_iff : ∀ z, z ≠ 0 → (|θ z| < P / 2 ↔ 0 < z.re)
  eq_zero_iff : ∀ z, θ z = 0 ↔ 0 ≤ z.re ∧ z.im = 0

variable {θ : ℂ → ℝ} {P : ℝ}

theorem ne_zero_of_im_ne {z : ℂ} (h : z.im ≠ 0) : z ≠ 0 := by
  rintro rfl; exact h rfl

/-- The wrap number of a product. -/
noncomputable def wrap (θ : ℂ → ℝ) (P : ℝ) (x y : ℂ) : ℤ := by
  classical
  exact if P < θ x + θ y then 1 else if θ x + θ y ≤ -P then -1 else 0

theorem mul_eq_sub_wrap (hθ : ArgLike θ P) {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0) :
    θ (x * y) = θ x + θ y - 2 * P * wrap θ P x y := by
  have b1 := hθ.lower (x * y); have b2 := hθ.upper (x * y)
  have b3 := hθ.lower x; have b4 := hθ.upper x; have b5 := hθ.lower y; have b6 := hθ.upper y
  have pp := hθ.pos
  unfold wrap
  rcases hθ.mul_cases x y hx hy with e | e | e <;> split_ifs with h1 h2 <;> push_cast <;> linarith

/-- Upper half plane: no wrap iff `Im (x y) ≥ 0`. -/
theorem noWrap_iff_upper (hθ : ArgLike θ P) {x y : ℂ} (hx : 0 < x.im) (hy : 0 < y.im) :
    θ (x * y) = θ x + θ y ↔ 0 ≤ (x * y).im := by
  have hx1 := hθ.pos_of_im_pos x hx; have hx2 := hθ.lt_of_im_ne x hx.ne'
  have hy1 := hθ.pos_of_im_pos y hy; have hy2 := hθ.lt_of_im_ne y hy.ne'
  have b1 := hθ.lower (x * y); have b2 := hθ.upper (x * y); have pp := hθ.pos
  constructor
  · intro h; rw [← hθ.nonneg_iff, h]; linarith
  · intro h
    have h0 := (hθ.nonneg_iff _).2 h
    rcases hθ.mul_cases x y (ne_zero_of_im_ne hx.ne') (ne_zero_of_im_ne hy.ne') with e | e | e
    · exact e
    · exfalso; linarith
    · exfalso; linarith

/-- Lower half plane: no wrap iff `Im (x y) < 0`. -/
theorem noWrap_iff_lower (hθ : ArgLike θ P) {x y : ℂ} (hx : x.im < 0) (hy : y.im < 0) :
    θ (x * y) = θ x + θ y ↔ (x * y).im < 0 := by
  have hx1 := hθ.lower x; have hx2 := (hθ.neg_iff x).2 hx
  have hy1 := hθ.lower y; have hy2 := (hθ.neg_iff y).2 hy
  have b1 := hθ.lower (x * y); have b2 := hθ.upper (x * y); have pp := hθ.pos
  constructor
  · intro h; rw [← hθ.neg_iff, h]; linarith
  · intro h
    have h0 := (hθ.neg_iff _).2 h
    rcases hθ.mul_cases x y (ne_zero_of_im_ne hx.ne) (ne_zero_of_im_ne hy.ne) with e | e | e
    · exact e
    · exfalso; linarith
    · exfalso; linarith

/-- Opposite strict half planes never wrap. -/
theorem noWrap_mixed (hθ : ArgLike θ P) {x y : ℂ} (hx : 0 < x.im) (hy : y.im < 0) :
    θ (x * y) = θ x + θ y := by
  have hx1 := hθ.pos_of_im_pos x hx; have hx2 := hθ.lt_of_im_ne x hx.ne'
  have hy1 := hθ.lower y; have hy2 := (hθ.neg_iff y).2 hy
  have b1 := hθ.lower (x * y); have b2 := hθ.upper (x * y); have pp := hθ.pos
  rcases hθ.mul_cases x y (ne_zero_of_im_ne hx.ne') (ne_zero_of_im_ne hy.ne) with e | e | e
  · exact e
  · exfalso; linarith
  · exfalso; linarith

/-- Pair form, upper: no wrap iff the first coordinate of the arctan law is `≥ 0`. -/
theorem pair_noWrap_iff_upper (hθ : ArgLike θ P) {p p' : ℝ × ℝ} (hp : 0 < p.1) (hp' : 0 < p'.1) :
    θ (toC (mulC p p')) = θ (toC p) + θ (toC p') ↔ 0 ≤ (mulC p p').1 := by
  rw [toC_mulC, mulC_fst_eq_im]; exact noWrap_iff_upper hθ hp hp'

/-- Pair form, lower: no wrap iff the first coordinate of the arctan law is `< 0`. -/
theorem pair_noWrap_iff_lower (hθ : ArgLike θ P) {p p' : ℝ × ℝ} (hp : p.1 < 0) (hp' : p'.1 < 0) :
    θ (toC (mulC p p')) = θ (toC p) + θ (toC p') ↔ (mulC p p').1 < 0 := by
  rw [toC_mulC, mulC_fst_eq_im]; exact noWrap_iff_lower hθ hp hp'

/-- The cut in pair coordinates: `a = 0` and `b < 0`. -/
theorem eq_P_iff_pair (hθ : ArgLike θ P) (p : ℝ × ℝ) : θ (toC p) = P ↔ p.2 < 0 ∧ p.1 = 0 := by
  rw [hθ.eq_P_iff]; rfl

/-- The four-term identity: if `A (B C) = D D`, the argument defect is `2P` times three wraps. -/
theorem four_term_wrap (hθ : ArgLike θ P) {A B C D : ℂ} (hA : A ≠ 0) (hB : B ≠ 0) (hC : C ≠ 0)
    (hD : D ≠ 0) (h : A * (B * C) = D * D) :
    θ A + θ B + θ C - 2 * θ D =
      2 * P * (wrap θ P B C + wrap θ P A (B * C) - wrap θ P D D) := by
  have e1 := mul_eq_sub_wrap hθ hB hC
  have e2 := mul_eq_sub_wrap hθ hA (mul_ne_zero hB hC)
  have e3 := mul_eq_sub_wrap hθ hD hD
  rw [h] at e2
  linarith

/-- On the 5₂ curve the three factors multiply to `(−y)²`. -/
theorem fiveTwo_product {x y : ℂ} (hx : x ≠ 0)
    (hc : x * y ^ 3 - (x ^ 2 + 1) * y ^ 2 + (x ^ 2 + x + 1) * y - x = 0) :
    (1 - y) * ((1 - x * y) * (1 - y / x)) = (-y) * (-y) := by
  have hinv : x * x⁻¹ = 1 := mul_inv_cancel₀ hx
  rw [div_eq_mul_inv]
  linear_combination (-x⁻¹) * hc + (-x * y ^ 2 + x * y + y ^ 2 + y - 1) * hinv

/-- `argSum x y` of `FiveTwoPairSaddle`, written out, is `2P` times a sum of three wraps. -/
theorem argSum_eq_wraps (hθ : ArgLike θ P) {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0)
    (h1 : (1 : ℂ) - y ≠ 0) (h2 : (1 : ℂ) - x * y ≠ 0) (h3 : (1 : ℂ) - y / x ≠ 0)
    (hc : x * y ^ 3 - (x ^ 2 + 1) * y ^ 2 + (x ^ 2 + x + 1) * y - x = 0) :
    θ (1 - y) + θ (1 - x * y) + θ (1 - y / x) - 2 * θ (-y) =
      2 * P * (wrap θ P (1 - x * y) (1 - y / x) + wrap θ P (1 - y) ((1 - x * y) * (1 - y / x))
        - wrap θ P (-y) (-y)) :=
  four_term_wrap hθ h1 h2 h3 (neg_ne_zero.2 hy) (fiveTwo_product hx hc)

/-! ### Each wrap is a sign decision (round 2, preregistration P5) -/

theorem wrap_eq_zero_iff (hθ : ArgLike θ P) {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0) :
    wrap θ P x y = 0 ↔ θ (x * y) = θ x + θ y := by
  rw [mul_eq_sub_wrap hθ hx hy]
  have pp := hθ.pos
  constructor
  · intro h; rw [h]; simp
  · intro h
    have : 2 * P * (wrap θ P x y : ℝ) = 0 := by linarith
    have hw : (wrap θ P x y : ℝ) = 0 := by
      rcases mul_eq_zero.1 this with h0 | h0
      · linarith
      · exact h0
    exact_mod_cast hw

/-- Upper half plane: the wrap is `0` if `Im (x y) ≥ 0` and `1` otherwise. -/
theorem wrap_upper (hθ : ArgLike θ P) {x y : ℂ} (hx : 0 < x.im) (hy : 0 < y.im) :
    wrap θ P x y = if 0 ≤ (x * y).im then 0 else 1 := by
  have hx1 := hθ.pos_of_im_pos x hx; have hy1 := hθ.pos_of_im_pos y hy
  have hx0 := ne_zero_of_im_ne hx.ne'; have hy0 := ne_zero_of_im_ne hy.ne'
  split_ifs with h
  · exact (wrap_eq_zero_iff hθ hx0 hy0).2 ((noWrap_iff_upper hθ hx hy).2 h)
  · have hne : wrap θ P x y ≠ 0 := fun h0 =>
      h ((noWrap_iff_upper hθ hx hy).1 ((wrap_eq_zero_iff hθ hx0 hy0).1 h0))
    unfold wrap at hne ⊢
    split_ifs at hne ⊢ with h1 h2
    · rfl
    · exfalso; linarith [hθ.pos]
    · exact absurd rfl hne

/-- Lower half plane: the wrap is `0` if `Im (x y) < 0` and `−1` otherwise. -/
theorem wrap_lower (hθ : ArgLike θ P) {x y : ℂ} (hx : x.im < 0) (hy : y.im < 0) :
    wrap θ P x y = if (x * y).im < 0 then 0 else -1 := by
  have hx1 := (hθ.neg_iff x).2 hx; have hy1 := (hθ.neg_iff y).2 hy
  have hx0 := ne_zero_of_im_ne hx.ne; have hy0 := ne_zero_of_im_ne hy.ne
  split_ifs with h
  · exact (wrap_eq_zero_iff hθ hx0 hy0).2 ((noWrap_iff_lower hθ hx hy).2 h)
  · have hne : wrap θ P x y ≠ 0 := fun h0 =>
      h ((noWrap_iff_lower hθ hx hy).1 ((wrap_eq_zero_iff hθ hx0 hy0).1 h0))
    unfold wrap at hne ⊢
    split_ifs at hne ⊢ with h1 h2
    · exfalso; linarith [hθ.pos]
    · rfl
    · exact absurd rfl hne

/-- Opposite strict half planes: the wrap is `0`. -/
theorem wrap_mixed (hθ : ArgLike θ P) {x y : ℂ} (hx : 0 < x.im) (hy : y.im < 0) :
    wrap θ P x y = 0 :=
  (wrap_eq_zero_iff hθ (ne_zero_of_im_ne hx.ne') (ne_zero_of_im_ne hy.ne)).2
    (noWrap_mixed hθ hx hy)

/-- An integer multiple of `2P` is smaller than `2P` in absolute value iff the integer is `0`.
With `argSum_eq_wraps`, the bound `|argSum| < 2π` that `FiveTwoPairSaddle` proves regime by
regime is exactly the cancellation of the three wraps. -/
theorem abs_lt_iff_eq_zero (hθ : ArgLike θ P) (k : ℤ) :
    |2 * P * (k : ℝ)| < 2 * P ↔ k = 0 := by
  have pp := hθ.pos
  constructor
  · intro h
    by_contra hk
    have h1 : (1 : ℝ) ≤ |(k : ℝ)| := by
      have : (1 : ℤ) ≤ |k| := Int.one_le_abs hk
      calc (1 : ℝ) ≤ ((|k| : ℤ) : ℝ) := by exact_mod_cast this
        _ = |(k : ℝ)| := by push_cast; rfl
    rw [abs_mul, abs_of_pos (by linarith : (0 : ℝ) < 2 * P)] at h
    nlinarith
  · rintro rfl; simp; linarith

/-! ### The FiveTwo regime bounds over the abstract argument (owner card 2026-12-07, "Yes,
retire to fsh-guts and rewire")

These replace the four analytic regime bounds of `FiveTwoPairSaddle`. They are order arithmetic
on `θ`; each conclusion `|argSumθ| < 2P` is, by `argSum_eq_wraps` and `abs_lt_iff_eq_zero`,
exactly the cancellation of the three wraps (`wraps_cancel_of_bound`). -/

/-- The FiveTwo argument sum for an abstract argument. With `θ = arg`, `P = π` it is
`FiveTwoPairSaddle.argSum` by definition. -/
noncomputable def argSumθ (θ : ℂ → ℝ) (x y : ℂ) : ℝ :=
  θ (1 - y) + θ (1 - x * y) + θ (1 - y / x) - 2 * θ (-y)

theorem one_sub_im' (w : ℂ) : (1 - w).im = -w.im := by simp
theorem one_sub_re' (w : ℂ) : (1 - w).re = 1 - w.re := by simp

theorem mem_neg (hθ : ArgLike θ P) {z : ℂ} (h : z.im < 0) : -P < θ z ∧ θ z < 0 :=
  ⟨hθ.lower z, (hθ.neg_iff z).2 h⟩

theorem mem_nonneg (hθ : ArgLike θ P) {z : ℂ} (h : 0 ≤ z.im) : 0 ≤ θ z ∧ θ z ≤ P :=
  ⟨(hθ.nonneg_iff z).2 h, hθ.upper z⟩

theorem mem_pos (hθ : ArgLike θ P) {z : ℂ} (h : 0 < z.im) : 0 < θ z ∧ θ z ≤ P :=
  ⟨hθ.pos_of_im_pos z h, hθ.upper z⟩

theorem abs_lt_of_re_pos (hθ : ArgLike θ P) {z : ℂ} (h : 0 < z.re) : |θ z| < P / 2 :=
  (hθ.abs_lt_half_iff z (fun hz => by rw [hz] at h; simp at h)).2 h

theorem one_sub_mem (hθ : ArgLike θ P) {y : ℂ} (hre : y.re < 1) (him : 0 < y.im) :
    -(P / 2) < θ (1 - y) ∧ θ (1 - y) < 0 := by
  have h1 := abs_lt_of_re_pos hθ (z := 1 - y) (by rw [one_sub_re']; linarith)
  rw [abs_lt] at h1
  exact ⟨h1.1, (hθ.neg_iff _).2 (by rw [one_sub_im']; linarith)⟩

theorem mem_Ioo_of_re_pos (hθ : ArgLike θ P) {y : ℂ} (hre : 0 < y.re) (him : 0 < y.im) :
    0 < θ y ∧ θ y < P / 2 := by
  have := abs_lt_of_re_pos hθ hre
  rw [abs_lt] at this
  exact ⟨hθ.pos_of_im_pos y him, this.2⟩

theorem mem_Ico_of_re_nonpos (hθ : ArgLike θ P) {y : ℂ} (hre : y.re ≤ 0) (him : 0 < y.im) :
    P / 2 ≤ θ y ∧ θ y < P := by
  refine ⟨?_, hθ.lt_of_im_ne y him.ne'⟩
  by_contra h
  push_neg at h
  have hy0 : y ≠ 0 := ne_zero_of_im_ne him.ne'
  have hpos := hθ.pos_of_im_pos y him
  have : |θ y| < P / 2 := by rw [abs_lt]; constructor <;> linarith
  have := (hθ.abs_lt_half_iff y hy0).1 this
  linarith

/-- `θ(−y) = θ y − P` on the upper half plane. -/
theorem neg_of_im_pos (hθ : ArgLike θ P) {y : ℂ} (him : 0 < y.im) : θ (-y) = θ y - P := by
  have hy0 : y ≠ 0 := ne_zero_of_im_ne him.ne'
  have hm1 : θ (-1) = P := (hθ.eq_P_iff _).2 ⟨by simp, by simp⟩
  have hpos := hθ.pos_of_im_pos y him
  have hlt := hθ.lt_of_im_ne y him.ne'
  have hneg : θ (-y) < 0 := (hθ.neg_iff _).2 (by simp; linarith)
  have b1 := hθ.lower (-y)
  have pp := hθ.pos
  have e : -y = -1 * y := by ring
  rcases hθ.mul_cases (-1) y (by norm_num) hy0 with h | h | h <;> rw [← e, hm1] at h <;>
    linarith

/-- Regime 1, `Re y > 0`. -/
theorem argSumθ_bound_re_pos (hθ : ArgLike θ P) {x y : ℂ} (hy1 : y.re < 1) (hyim : 0 < y.im)
    (hyre : 0 < y.re) (hmul : 0 < (x * y).im) (hdiv : 0 < (y / x).im) :
    |argSumθ θ x y| < 2 * P := by
  obtain ⟨hA1, hA2⟩ := one_sub_mem hθ hy1 hyim
  obtain ⟨ha11, ha12⟩ := mem_neg hθ (z := 1 - x * y) (by rw [one_sub_im']; linarith)
  obtain ⟨ha21, ha22⟩ := mem_neg hθ (z := 1 - y / x) (by rw [one_sub_im']; linarith)
  obtain ⟨hy1', hy2'⟩ := mem_Ioo_of_re_pos hθ hyre hyim
  have hC := neg_of_im_pos hθ hyim
  have pp := hθ.pos
  rw [abs_lt]
  constructor <;> · simp only [argSumθ]; linarith

/-- Regime 2, `Re y ≤ 0` and `Im(x y) ≤ 0`. -/
theorem argSumθ_bound_im_mul_nonpos (hθ : ArgLike θ P) {x y : ℂ} (hy1 : y.re < 1)
    (hyim : 0 < y.im) (hyre : y.re ≤ 0) (hmul : (x * y).im ≤ 0) (hdiv : 0 < (y / x).im) :
    |argSumθ θ x y| < 2 * P := by
  obtain ⟨hA1, hA2⟩ := one_sub_mem hθ hy1 hyim
  obtain ⟨ha11, ha12⟩ := mem_nonneg hθ (z := 1 - x * y) (by rw [one_sub_im']; linarith)
  obtain ⟨ha21, ha22⟩ := mem_neg hθ (z := 1 - y / x) (by rw [one_sub_im']; linarith)
  obtain ⟨hy1', hy2'⟩ := mem_Ico_of_re_nonpos hθ hyre hyim
  have hC := neg_of_im_pos hθ hyim
  have pp := hθ.pos
  rw [abs_lt]
  constructor <;> · simp only [argSumθ]; linarith

/-- Regime 3a, `Re(x y) ≤ 0`. -/
theorem argSumθ_bound_re_mul_nonpos (hθ : ArgLike θ P) {x y : ℂ} (hy1 : y.re < 1)
    (hyim : 0 < y.im) (hyre : y.re ≤ 0) (hmul : (x * y).re ≤ 0) (hdiv : 0 < (y / x).im) :
    |argSumθ θ x y| < 2 * P := by
  obtain ⟨hA1, hA2⟩ := one_sub_mem hθ hy1 hyim
  have ha1 := abs_lt_of_re_pos hθ (z := 1 - x * y) (by rw [one_sub_re']; linarith)
  rw [abs_lt] at ha1
  obtain ⟨ha11, ha12⟩ := ha1
  obtain ⟨ha21, ha22⟩ := mem_neg hθ (z := 1 - y / x) (by rw [one_sub_im']; linarith)
  obtain ⟨hy1', hy2'⟩ := mem_Ico_of_re_nonpos hθ hyre hyim
  have hC := neg_of_im_pos hθ hyim
  have pp := hθ.pos
  rw [abs_lt]
  constructor <;> · simp only [argSumθ]; linarith

/-- Regime 3b, `Re(y/x) ≤ 0`. -/
theorem argSumθ_bound_re_div_nonpos (hθ : ArgLike θ P) {x y : ℂ} (hy1 : y.re < 1)
    (hyim : 0 < y.im) (hyre : y.re ≤ 0) (hdivre : (y / x).re ≤ 0) (hdiv : 0 < (y / x).im) :
    |argSumθ θ x y| < 2 * P := by
  obtain ⟨hA1, hA2⟩ := one_sub_mem hθ hy1 hyim
  have ha11 := hθ.lower (1 - x * y)
  have ha12 := hθ.upper (1 - x * y)
  have ha2 := abs_lt_of_re_pos hθ (z := 1 - y / x) (by rw [one_sub_re']; linarith)
  rw [abs_lt] at ha2
  obtain ⟨ha21, _⟩ := ha2
  have ha22 := (mem_neg hθ (z := 1 - y / x) (by rw [one_sub_im']; linarith)).2
  obtain ⟨hy1', hy2'⟩ := mem_Ico_of_re_nonpos hθ hyre hyim
  have hC := neg_of_im_pos hθ hyim
  have pp := hθ.pos
  rw [abs_lt]
  constructor <;> · simp only [argSumθ]; linarith

/-- Regime 3, as one statement. -/
theorem argSumθ_bound_re_mul_or_div_nonpos (hθ : ArgLike θ P) {x y : ℂ} (hy1 : y.re < 1)
    (hyim : 0 < y.im) (hyre : y.re ≤ 0) (hor : (x * y).re ≤ 0 ∨ (y / x).re ≤ 0)
    (hdiv : 0 < (y / x).im) : |argSumθ θ x y| < 2 * P := by
  rcases hor with h | h
  · exact argSumθ_bound_re_mul_nonpos hθ hy1 hyim hyre h hdiv
  · exact argSumθ_bound_re_div_nonpos hθ hy1 hyim hyre h hdiv

/-- Regime 4, the real pair: both roots negative. -/
theorem argSumθ_bound_real_neg (hθ : ArgLike θ P) {x y : ℂ} (hyim : y.im = 0) (hyre : y.re < 0)
    (hmul : (x * y).im < 0) (hdiv : 0 < (y / x).im) :
    |argSumθ θ x y| < 2 * P := by
  have hA : θ (1 - y) = 0 := (hθ.eq_zero_iff _).2
    ⟨by rw [one_sub_re']; linarith, by rw [one_sub_im', hyim]; ring⟩
  have hC : θ (-y) = 0 := (hθ.eq_zero_iff _).2 ⟨by simp; linarith, by simp [hyim]⟩
  obtain ⟨ha11, ha12⟩ := mem_pos hθ (z := 1 - x * y) (by rw [one_sub_im']; linarith)
  obtain ⟨ha21, ha22⟩ := mem_neg hθ (z := 1 - y / x) (by rw [one_sub_im']; linarith)
  have pp := hθ.pos
  rw [abs_lt]
  constructor <;> · simp only [argSumθ, hA, hC]; linarith

/-- On the 5₂ curve, the bound `|argSumθ| < 2P` is exactly the cancellation of the three wraps. -/
theorem wraps_cancel_iff_bound (hθ : ArgLike θ P) {x y : ℂ} (hx : x ≠ 0) (hy : y ≠ 0)
    (h1 : (1 : ℂ) - y ≠ 0) (h2 : (1 : ℂ) - x * y ≠ 0) (h3 : (1 : ℂ) - y / x ≠ 0)
    (hc : x * y ^ 3 - (x ^ 2 + 1) * y ^ 2 + (x ^ 2 + x + 1) * y - x = 0) :
    |argSumθ θ x y| < 2 * P ↔
      wrap θ P (1 - x * y) (1 - y / x) + wrap θ P (1 - y) ((1 - x * y) * (1 - y / x))
        - wrap θ P (-y) (-y) = 0 := by
  have e := argSum_eq_wraps hθ hx hy h1 h2 h3 hc
  rw [show argSumθ θ x y = _ from e]
  have := abs_lt_iff_eq_zero hθ
    (wrap θ P (1 - x * y) (1 - y / x) + wrap θ P (1 - y) ((1 - x * y) * (1 - y / x))
      - wrap θ P (-y) (-y))
  push_cast at this ⊢
  exact this

end QOU.QuantumGroup.CayleyBranchCuts
