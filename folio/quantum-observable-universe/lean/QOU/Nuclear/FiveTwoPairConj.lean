import QOU.Nuclear.FiveTwoRealRoot

/-!
# Conjugate pairs and the unit circle: the sign facts of the 5₂ pair

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` and
`QOU.Transcendental.Nuclear.FiveTwoPairSaddle`** (per-theorem transcendental strangler,
milestone `qou-tnz0`; `skills/local/qou-lean-rules.md` §7e). Names and namespace are kept.

In the source files these were stated at the concrete pair `(Ypair φ).1, (Ypair φ).2` on the
arc. All they use is that the two are complex conjugates with trace `−(t − 2c)`, that
`c ≤ 1` and `t > 0`, and (for the quotient signs) that `x` is on the unit circle. So each is
stated here for any such pair; the arc supplies the hypotheses through `Ypair_conj` and
`Ypair_vieta`.

On `|x| = 1`, `conj x = x⁻¹`, and conjugation swaps the two mixed arguments `1 − x·y` and
`1 − y/x`. These three facts are now proved without `field_simp`.

-- Ref: [leitner2026] bean qou-glbl
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex

theorem one_sub_im (z : ℂ) : ((1 : ℂ) - z).im = -z.im := by
  simp [Complex.sub_im]

theorem one_sub_re (z : ℂ) : ((1 : ℂ) - z).re = 1 - z.re := by
  simp [Complex.sub_re]

/-! ### A conjugate pair with trace `−(t − 2c)` -/

section Pair

variable {c t : ℝ} {y₂ y₃ : ℂ}

/-- The pair's common real part is `c − t/2`. -/
theorem re_Ypair_eq (hconj : (starRingEnd ℂ) y₂ = y₃)
    (hs : y₂ + y₃ = -((t : ℂ) - 2 * (c : ℂ))) :
    y₂.re = c - t / 2 ∧ y₃.re = c - t / 2 := by
  have h3 : y₃.re = y₂.re := by rw [← hconj, Complex.conj_re]
  have h := congrArg Complex.re hs
  simp only [Complex.add_re, Complex.neg_re, Complex.sub_re, Complex.mul_re,
    Complex.ofReal_re, Complex.ofReal_im, Complex.re_ofNat, Complex.im_ofNat] at h
  constructor <;> linarith

/-- **`Re y < 1` at the pair.** `c ≤ 1` and `t > 0`; nothing else is needed. -/
theorem re_Ypair_lt_one (hc : c ≤ 1) (ht : 0 < t) (hconj : (starRingEnd ℂ) y₂ = y₃)
    (hs : y₂ + y₃ = -((t : ℂ) - 2 * (c : ℂ))) : y₂.re < 1 ∧ y₃.re < 1 := by
  obtain ⟨h1, h2⟩ := re_Ypair_eq hconj hs
  exact ⟨by rw [h1]; linarith, by rw [h2]; linarith⟩

/-- **`1 − y` is off `log`'s cut at the pair**, which is `|arg(1−y)| < π/2`. -/
theorem one_sub_Ypair_mem_slitPlane (hc : c ≤ 1) (ht : 0 < t)
    (hconj : (starRingEnd ℂ) y₂ = y₃) (hs : y₂ + y₃ = -((t : ℂ) - 2 * (c : ℂ))) :
    (1 - y₂) ∈ Complex.slitPlane ∧ (1 - y₃) ∈ Complex.slitPlane := by
  obtain ⟨h1, h2⟩ := re_Ypair_lt_one hc ht hconj hs
  refine ⟨Or.inl ?_, Or.inl ?_⟩ <;> simp <;> linarith

end Pair

/-! ### The quotient signs, from the product signs by conjugation -/

section Quotient

variable {x y₂ y₃ : ℂ}

/-- **`logSumB`'s first sign fact**, from `Im(x·y₃) < 0` via conjugation. -/
theorem im_div_Ypair_fst_pos (hconj : (starRingEnd ℂ) y₂ = y₃)
    (hxnorm : x.re ^ 2 + x.im ^ 2 = 1) (h : (x * y₃).im < 0) : 0 < (y₂ / x).im := by
  rw [im_div_eq_neg_im_mul_conj hxnorm, hconj]
  exact neg_pos.mpr h

/-- **`logSumB`'s second sign fact**, likewise from `Im(x·y₂) < 0`. -/
theorem im_div_Ypair_snd_pos (hconj : (starRingEnd ℂ) y₂ = y₃)
    (hxnorm : x.re ^ 2 + x.im ^ 2 = 1) (h : (x * y₂).im < 0) : 0 < (y₃ / x).im := by
  have hconj' : (starRingEnd ℂ) y₃ = y₂ := by rw [← hconj]; simp
  rw [im_div_eq_neg_im_mul_conj hxnorm, hconj']
  exact neg_pos.mpr h

end Quotient

/-! ### Conjugation on the unit circle -/

theorem conj_eq_inv_of_unit {x : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) :
    (starRingEnd ℂ) x = x⁻¹ := by
  have hns : Complex.normSq x = 1 := by
    simp only [Complex.normSq_apply]
    nlinarith [hx]
  have h : x * (starRingEnd ℂ) x = 1 := by
    rw [Complex.mul_conj, hns]; simp
  exact eq_inv_of_mul_eq_one_right h

/-- On `|x| = 1`, conjugation **swaps** the two mixed arguments. This is the one
fact the second branch rests on, and it is why mirroring the inequalities
branch-by-branch fails. -/
theorem one_sub_mul_conj {x y : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) :
    (1 : ℂ) - x * (starRingEnd ℂ) y = (starRingEnd ℂ) ((1 : ℂ) - y / x) := by
  rw [map_sub, map_one, map_div₀, conj_eq_inv_of_unit hx, div_inv_eq_mul]
  ring

theorem one_sub_div_conj {x y : ℂ} (hx : x.re ^ 2 + x.im ^ 2 = 1) :
    (1 : ℂ) - (starRingEnd ℂ) y / x = (starRingEnd ℂ) ((1 : ℂ) - x * y) := by
  rw [map_sub, map_one, map_mul, conj_eq_inv_of_unit hx, div_eq_mul_inv]
  ring

end QOU.QBeta.FiveTwoDeformedSaddle
