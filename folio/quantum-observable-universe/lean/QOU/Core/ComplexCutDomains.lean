import Mathlib.Analysis.Complex.Basic

/-!
# The complex cut domains `notCut` and `rogersDomain`

**Algebraic part, moved out of `QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv` and
`QOU.Transcendental.QCalculus.ComplexRogersDilog`** (per-theorem transcendental strangler,
milestone `qou-tnz0`; `skills/local/qou-lean-rules.md` §7e). Names and namespace are kept.

`notCut = {w | Im w ≠ 0 ∨ Re w < 1}` is `ℂ ∖ [1,∞)` and `rogersDomain = slitPlane ∩ notCut`
removes both real cuts. Both are sets cut out by sign conditions on the real and imaginary
parts, so membership is decided by ordered-field arithmetic on `re` and `im`; nothing here
uses a logarithm, a limit or a topology. Openness and the dilogarithm stay in the
Transcendental modules.

-- Ref: [leitner2026] bean qou-tnz8
-/

namespace QOU.MathlibExt

open Complex

/-- The complement of the cut, as a predicate: `w.im ≠ 0 ∨ w.re < 1`. -/
def notCut : Set ℂ := {w : ℂ | w.im ≠ 0 ∨ w.re < 1}

theorem mem_notCut_iff {w : ℂ} : w ∈ notCut ↔ (w.im ≠ 0 ∨ w.re < 1) := Iff.rfl

/-- `1 − z ≠ 0` from `1 − z ∈ slitPlane`. -/
theorem one_sub_ne_zero_of_mem_slitPlane {z : ℂ} (h : (1 : ℂ) - z ∈ slitPlane) :
    (1 : ℂ) - z ≠ 0 :=
  Complex.slitPlane_ne_zero h

/-- `1 − z ∈ slitPlane ↔ z ∈ notCut` — both say `z ∉ [1,∞)`. -/
theorem one_sub_mem_slitPlane_iff {z : ℂ} : (1 : ℂ) - z ∈ slitPlane ↔ z ∈ notCut := by
  rw [Complex.mem_slitPlane_iff, mem_notCut_iff]
  simp only [Complex.sub_re, Complex.one_re, Complex.sub_im, Complex.one_im, zero_sub,
    neg_ne_zero, sub_pos]
  exact or_comm

/-- **The domain of `cRogersL`**: `ℂ` with both real cuts `(−∞,0]` and `[1,∞)`
removed. `slitPlane` handles `log z`, `notCut` handles both `cLiTwoExt` and
`log (1−z)`. -/
def rogersDomain : Set ℂ := Complex.slitPlane ∩ notCut

theorem ne_zero_of_mem_rogersDomain {z : ℂ} (hz : z ∈ rogersDomain) : z ≠ 0 :=
  Complex.slitPlane_ne_zero hz.1

theorem one_sub_ne_zero_of_mem_rogersDomain {z : ℂ} (hz : z ∈ rogersDomain) :
    (1 : ℂ) - z ≠ 0 :=
  Complex.slitPlane_ne_zero (one_sub_mem_slitPlane_iff.mpr hz.2)

/-- A real point of `(0,1)` is in the domain — the base region the pentagon is
continued from. -/
theorem ofReal_mem_rogersDomain {t : ℝ} (h0 : 0 < t) (h1 : t < 1) :
    (t : ℂ) ∈ rogersDomain :=
  ⟨Complex.ofReal_mem_slitPlane.2 h0, Or.inr (by simpa using h1)⟩

/-- `Im(p/q) > 0` for a positive real `p` and a `q` below the axis. -/
theorem im_div_ofReal_pos {p : ℝ} (hp : 0 < p) {q : ℂ} (hq : q ≠ 0) (hqim : q.im < 0) :
    0 < ((p : ℂ) / q).im := by
  have hns : 0 < Complex.normSq q := Complex.normSq_pos.2 hq
  rw [Complex.div_im]
  simp only [Complex.ofReal_im, Complex.ofReal_re, zero_mul, zero_div, zero_sub, neg_pos]
  exact div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg hp hqim) hns

/-- `Im(p/q) < 0` for a positive real `p` and a `q` above the axis. -/
theorem im_div_ofReal_neg {p : ℝ} (hp : 0 < p) {q : ℂ} (hq : q ≠ 0) (hqim : 0 < q.im) :
    ((p : ℂ) / q).im < 0 := by
  have hns : 0 < Complex.normSq q := Complex.normSq_pos.2 hq
  rw [Complex.div_im]
  simp only [Complex.ofReal_im, Complex.ofReal_re, zero_mul, zero_div, zero_sub,
    neg_lt_zero]
  exact div_pos (mul_pos hp hqim) hns

end QOU.MathlibExt
