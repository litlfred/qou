import QOU.Core.ComplexCutDomains
import QOU.Core.DilogArgumentMaps
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Complex.Convex

/-!
# Cut domains of the complex dilogarithm: membership and connectedness

**Algebraic part, moved out of four Transcendental modules** (per-theorem transcendental
strangler, milestone `qou-tnz0`, bean `qou-tnz8`; `skills/local/qou-lean-rules.md` §7e):
`QOU.Transcendental.QCalculus.ComplexDilogarithmUnique`,
`QOU.Transcendental.QCalculus.ComplexDilogarithmInversion`,
`QOU.Transcendental.QCalculus.ComplexDilogarithmLanden` and
`QOU.Transcendental.MassTheory.ComplexDilogReflectionExt`. Names, namespaces and statements
are kept, and each of those modules imports this one, so importers are unchanged.

The three domains are `notCut = ℂ ∖ [1,∞)` (the cut of `Li₂`), `invDomain = ℂ ∖ [0,∞)`
(the inversion formula) and `reflDomain = ℂ ∖ ((−∞,0] ∪ [1,∞))` (the reflection formula).
Each is cut out by sign conditions on the real and imaginary parts, so membership is
ordered-field arithmetic on `re` and `im`. Each is star-convex about one point (`0`, `−1`,
`½`), hence preconnected: that is the convexity argument the identity theorem needs, and
it uses no dilogarithm, logarithm or limit. Openness and the dilogarithm stay in the
Transcendental modules.

-- Ref: [leitner2026] beans qou-tnz8, qou-ph1k, qou-gkco
-/

namespace QOU.MathlibExt

open Complex Set

/-! ## `ℂ ∖ [1,∞)` is star-convex about `0`, hence connected -/

/-- `ℂ ∖ [1,∞)` is the image of Mathlib's slit plane under `w ↦ 1 − w`.

Recorded because it explains why the star centre here is `0` where Mathlib's is
`1`: the two sets are exchanged by that involution, which sends `1 ↦ 0`. -/
theorem notCut_eq_preimage_slitPlane :
    notCut = (fun w : ℂ => 1 - w) ⁻¹' slitPlane := by
  ext w
  simp only [notCut, mem_preimage, mem_setOf_eq, mem_slitPlane_iff,
    Complex.sub_re, Complex.sub_im, Complex.one_re, Complex.one_im]
  constructor
  · rintro (h | h)
    · exact Or.inr (by simpa using neg_ne_zero.mpr h)
    · exact Or.inl (by linarith)
  · rintro (h | h)
    · exact Or.inr (by linarith)
    · refine Or.inl ?_
      simpa using fun hc => h (by simp [hc])

/-- **`0 ∈ ℂ ∖ [1,∞)`.** -/
theorem zero_mem_notCut : (0 : ℂ) ∈ notCut := Or.inr (by norm_num)

/-- **`ℂ ∖ [1,∞)` is star-convex about `0`** — the piece Mathlib does not have.

If `b·w` were on the cut for some `b ∈ (0,1]`, it would be real and `≥ 1`, hence
`w` real with `w = (b·w)/b ≥ 1/b ≥ 1`: `w` was on the cut to begin with. -/
theorem starConvex_zero_notCut : StarConvex ℝ 0 notCut := by
  intro w hw a b _ha hb hab
  have hb1 : b ≤ 1 := by linarith
  simp only [smul_zero, zero_add, Complex.real_smul]
  rcases hw with him | hre
  · -- `w` off the real axis: `b·w` is too, unless `b = 0`, and then it is `0`
    rcases eq_or_lt_of_le hb with rfl | hbpos
    · exact Or.inr (by simp)
    · refine Or.inl ?_
      simp only [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, zero_mul, add_zero]
      exact mul_ne_zero (ne_of_gt hbpos) him
  · -- `Re w < 1`: scaling by `b ∈ [0,1]` cannot push the real part up to `1`
    refine Or.inr ?_
    simp only [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
    rcases le_or_gt w.re 0 with h | h
    · nlinarith
    · nlinarith

/-- **`ℂ ∖ [1,∞)` is path-connected.** -/
theorem isPathConnected_notCut : IsPathConnected notCut :=
  starConvex_zero_notCut.isPathConnected zero_mem_notCut

/-- **`ℂ ∖ [1,∞)` is preconnected** — the hypothesis the identity theorem wants. -/
theorem isPreconnected_notCut : IsPreconnected notCut :=
  isPathConnected_notCut.isConnected.isPreconnected

/-! ## The domain `ℂ ∖ [0,∞)` of the inversion formula -/

/-- **`ℂ ∖ [0,∞)`**, the domain of the inversion formula: the slit plane
reflected through the origin. Taking it as `-slitPlane` rather than as a raw
`setOf` is what makes `starConvex_one_slitPlane.neg` apply, and connectedness is
the only nontrivial thing needed of it. -/
def invDomain : Set ℂ := -Complex.slitPlane

theorem mem_invDomain_iff {w : ℂ} : w ∈ invDomain ↔ (w.re < 0 ∨ w.im ≠ 0) := by
  simp only [invDomain, Set.mem_neg, Complex.mem_slitPlane_iff, Complex.neg_re,
    Complex.neg_im, neg_pos, neg_ne_zero]

/-- A point off the real axis is in `invDomain`. -/
theorem mem_invDomain_of_im_ne_zero {z : ℂ} (h : z.im ≠ 0) : z ∈ invDomain :=
  mem_invDomain_iff.mpr (Or.inr h)

theorem neg_mem_slitPlane_of_mem_invDomain {w : ℂ} (hw : w ∈ invDomain) :
    -w ∈ Complex.slitPlane := hw

theorem neg_one_mem_invDomain : (-1 : ℂ) ∈ invDomain := by
  rw [mem_invDomain_iff]
  norm_num

/-- **`ℂ ∖ [0,∞)` is connected.** It is star-shaped about `−1`, being the image
of the slit plane — star-shaped about `1` — under negation. This is what lets
the constant be pinned at an *interior* point; on a half plane the only base
point where `invCombo` is computable sits on the boundary, and the constant
would have to be recovered by a limit. -/
theorem isPreconnected_invDomain : IsPreconnected invDomain :=
  ((Complex.starConvex_one_slitPlane.neg).isPathConnected
    neg_one_mem_invDomain).isConnected.isPreconnected

theorem ne_zero_of_mem_invDomain {w : ℂ} (hw : w ∈ invDomain) : w ≠ 0 := by
  rintro rfl
  rcases mem_invDomain_iff.1 hw with h | h <;> simp at h

theorem mem_notCut_of_mem_invDomain {w : ℂ} (hw : w ∈ invDomain) : w ∈ notCut := by
  rcases mem_invDomain_iff.1 hw with h | h
  · exact Or.inr (by linarith)
  · exact Or.inl h

theorem inv_mem_invDomain {w : ℂ} (hw : w ∈ invDomain) : w⁻¹ ∈ invDomain := by
  have hw0 : w ≠ 0 := ne_zero_of_mem_invDomain hw
  have hns : 0 < Complex.normSq w := Complex.normSq_pos.2 hw0
  rw [mem_invDomain_iff] at hw ⊢
  rcases hw with h | h
  · exact Or.inl (by rw [Complex.inv_re]; exact div_neg_of_neg_of_pos h hns)
  · refine Or.inr ?_
    rw [Complex.inv_im]
    exact div_ne_zero (neg_ne_zero.2 h) (ne_of_gt hns)

/-- `1 − 1/w` never lands on `log`'s cut when `w` avoids `[0,∞)`. Needed twice:
to know `log (1 − 1/w)` is not the junk value, and — through
`arg_nonpos_of_mem_slitPlane` — to bound its argument. -/
theorem one_sub_inv_mem_slitPlane {w : ℂ} (hw : w ∈ invDomain) :
    1 - w⁻¹ ∈ Complex.slitPlane := by
  have hw0 : w ≠ 0 := ne_zero_of_mem_invDomain hw
  have hns : 0 < Complex.normSq w := Complex.normSq_pos.2 hw0
  by_cases hi : w.im = 0
  · -- `w` is a negative real, so `1 − 1/w > 1`
    have hre : w.re < 0 := (mem_invDomain_iff.1 hw).resolve_right (by simpa using hi)
    refine Or.inl ?_
    have hsq : Complex.normSq w = w.re * w.re := by
      simp [Complex.normSq_apply, hi]
    have : (1 - w⁻¹).re = 1 - w.re / Complex.normSq w := by
      simp [Complex.sub_re, Complex.inv_re]
    rw [this, hsq]
    have : w.re / (w.re * w.re) < 0 := by
      rw [div_mul_eq_div_div_swap, div_self (ne_of_lt hre)]
      exact one_div_neg.2 hre
    linarith
  · refine Or.inr ?_
    have : (1 - w⁻¹).im = w.im / Complex.normSq w := by
      simp [Complex.sub_im, Complex.inv_im, neg_div]
    rw [this]
    exact div_ne_zero hi (ne_of_gt hns)

/-- `(z / 2).re = z.re / 2`. Stated once rather than re-`simp`ed at each use. -/
theorem re_div_two (z : ℂ) : (z / 2).re = z.re / 2 := by simp

/-! ## Real points of the Landen argument -/

/-- `(s : ℂ) − 1 ≠ 0` for real `s ≤ 0` — used on every branch below. -/
theorem ofReal_sub_one_ne_zero {s : ℝ} (hs : s ≤ 0) : ((s : ℂ) - 1) ≠ 0 := by
  intro h
  have hre : (s : ℝ) - 1 = 0 := by
    have := congrArg Complex.re h
    simpa using this
  linarith

/-- `s/(s-1) ∈ notCut` for real `s ≤ 0`. -/
theorem landenArg_mem_notCut {s : ℝ} (hs : s ≤ 0) :
    ((s : ℂ) / ((s : ℂ) - 1)) ∈ notCut := by
  have hcast : (s : ℂ) / ((s : ℂ) - 1) = (((s / (s - 1) : ℝ)) : ℂ) := by
    push_cast
    ring
  refine Or.inr ?_
  rw [hcast, Complex.ofReal_re]
  simpa only [Ring.inverse_eq_inv, div_eq_mul_inv] using QOU.Core.DilogArgumentMaps.landenArg_lt_one hs

/-- `(s : ℂ) ∈ notCut` for real `s ≤ 0`. -/
theorem ofReal_mem_notCut_of_nonpos {s : ℝ} (hs : s ≤ 0) : ((s : ℂ)) ∈ notCut :=
  Or.inr (by simpa using lt_of_le_of_lt hs zero_lt_one)

/-- `1 − s` is on the slit plane for real `s ≤ 0`. -/
theorem one_sub_ofReal_mem_slitPlane {s : ℝ} (hs : s ≤ 0) :
    (1 - (s : ℂ)) ∈ Complex.slitPlane := by
  refine Or.inl ?_
  simp only [Complex.sub_re, Complex.one_re, Complex.ofReal_re]
  linarith

/-- **`1 − y·z` stays in the slit plane for every `y` off the cut `[1,∞)`.**

`y.im ≠ 0 ∨ y.re < 1` *is* `ℂ ∖ [1,∞)`, since the cut is `{y : y.im = 0 ∧ 1 ≤ y.re}`.

Off the real axis the imaginary part does the work — `Im(1 − yz) = −z·(Im y)`,
which is non-zero for `z > 0`, and at `z = 0` the point is `1`. On the real axis
below `1` the real part does it: `Re(1 − yz) = 1 − z·(Re y) ≥ 1 − max(Re y, 0) > 0`
for `z ∈ [0,1]`. -/
theorem mem_slitPlane_one_sub_mul {y : ℂ} (hy : y.im ≠ 0 ∨ y.re < 1)
    {z : ℝ} (hz0 : 0 ≤ z) (hz1 : z ≤ 1) : 1 - y * (z : ℂ) ∈ slitPlane := by
  have hre : (1 - y * (z : ℂ)).re = 1 - z * y.re := by simp; ring
  have him : (1 - y * (z : ℂ)).im = -(z * y.im) := by simp; ring
  rcases hy with him0 | hre1
  · -- off the real axis: only `z = 0` can put us on the axis, and that point is `1`
    rcases eq_or_lt_of_le hz0 with rfl | hzpos
    · exact mem_slitPlane_iff.2 (Or.inl (by simp))
    · refine mem_slitPlane_iff.2 (Or.inr ?_)
      rw [him]
      exact neg_ne_zero.mpr (mul_ne_zero (ne_of_gt hzpos) him0)
  · -- on or off the axis, `Re y < 1` keeps the real part positive on `[0,1]`
    refine mem_slitPlane_iff.2 (Or.inl ?_)
    rw [hre]
    rcases le_or_gt y.re 0 with h | h
    · nlinarith
    · nlinarith

end QOU.MathlibExt

namespace QOU.Archimedean

open Complex QOU.MathlibExt Set

/-! ## The domain `ℂ ∖ ((−∞,0] ∪ [1,∞))` of the reflection formula -/

/-- The domain of the principal-branch reflection identity: `ℂ` minus both
real rays `(−∞,0]` and `[1,∞)`. -/
def reflDomain : Set ℂ := {z : ℂ | z.im ≠ 0 ∨ (0 < z.re ∧ z.re < 1)}

theorem mem_slitPlane_of_mem_reflDomain {z : ℂ} (hz : z ∈ reflDomain) :
    z ∈ slitPlane := by
  rw [mem_slitPlane_iff]
  rcases hz with h | h
  · exact Or.inr h
  · exact Or.inl h.1

theorem one_sub_mem_slitPlane_of_mem_reflDomain {z : ℂ} (hz : z ∈ reflDomain) :
    1 - z ∈ slitPlane := by
  rw [mem_slitPlane_iff]
  rcases hz with h | h
  · refine Or.inr ?_
    simpa using h
  · refine Or.inl ?_
    simp only [sub_re, one_re]
    linarith [h.2]


/-- `reflDomain = slitPlane ∩ (1 − ·)⁻¹' slitPlane`. -/
theorem reflDomain_eq :
    reflDomain = slitPlane ∩ (fun z : ℂ => 1 - z) ⁻¹' slitPlane := by
  ext z
  refine ⟨fun hz => ⟨mem_slitPlane_of_mem_reflDomain hz,
    one_sub_mem_slitPlane_of_mem_reflDomain hz⟩, ?_⟩
  rintro ⟨h1, h2⟩
  rw [mem_slitPlane_iff] at h1
  rw [mem_preimage, mem_slitPlane_iff] at h2
  simp only [sub_re, one_re, sub_im, one_im, zero_sub, ne_eq, neg_eq_zero] at h2
  rcases h1 with h1 | h1
  · rcases h2 with h2 | h2
    · exact Or.inr ⟨h1, by linarith⟩
    · exact Or.inl h2
  · exact Or.inl h1


theorem mem_notCut_of_mem_reflDomain {z : ℂ} (hz : z ∈ reflDomain) : z ∈ notCut := by
  rw [notCut_eq_preimage_slitPlane]
  exact one_sub_mem_slitPlane_of_mem_reflDomain hz


theorem one_sub_mem_notCut_of_mem_reflDomain {z : ℂ} (hz : z ∈ reflDomain) :
    1 - z ∈ notCut := by
  rw [notCut_eq_preimage_slitPlane]
  show 1 - (1 - z) ∈ slitPlane
  rw [sub_sub_cancel]
  exact mem_slitPlane_of_mem_reflDomain hz


/-- **`reflDomain` is the Rogers domain.** Both are `ℂ` with the two real cuts
`(−∞,0]` and `[1,∞)` removed: `reflDomain_eq` writes this set as
`slitPlane ∩ (1 − ·)⁻¹' slitPlane`, and `one_sub_mem_slitPlane_iff` identifies the
second factor with `notCut`. -/
theorem reflDomain_eq_rogersDomain : reflDomain = rogersDomain := by
  rw [reflDomain_eq]
  ext z
  simp only [Set.mem_inter_iff, Set.mem_preimage, rogersDomain]
  rw [one_sub_mem_slitPlane_iff]


theorem half_mem_reflDomain : (1 / 2 : ℂ) ∈ reflDomain :=
  Or.inr ⟨by norm_num, by norm_num⟩


/-- **`reflDomain` is star-convex about `½`.** A segment from `½` to a non-real
point is non-real except at `½`; a segment from `½` to a point of `(0,1)` stays
in `(0,1)`. -/
theorem starConvex_half_reflDomain : StarConvex ℝ (1 / 2 : ℂ) reflDomain := by
  intro w hw a b ha hb hab
  simp only [Complex.real_smul]
  have him' : ((a : ℂ) * (1 / 2) + (b : ℂ) * w).im = b * w.im := by simp
  have hre' : ((a : ℂ) * (1 / 2) + (b : ℂ) * w).re = a * (1 / 2) + b * w.re := by simp
  rcases hw with him | hre
  · rcases eq_or_lt_of_le hb with hb0 | hbpos
    · refine Or.inr ?_
      rw [hre', ← hb0]
      have ha1 : a = 1 := by linarith
      rw [ha1]
      constructor <;> norm_num
    · refine Or.inl ?_
      rw [him']
      exact mul_ne_zero (ne_of_gt hbpos) him
  · refine Or.inr ?_
    rw [hre']
    obtain ⟨h0, h1⟩ := hre
    have hbw : b * w.re ≤ b := by nlinarith
    have hbw0 : 0 ≤ b * w.re := mul_nonneg hb h0.le
    rcases eq_or_lt_of_le ha with ha0 | hapos
    · have hb1 : b = 1 := by linarith
      rw [← ha0, hb1]
      constructor <;> linarith
    · constructor <;> nlinarith


theorem isPreconnected_reflDomain : IsPreconnected reflDomain :=
  (starConvex_half_reflDomain.isPathConnected half_mem_reflDomain).isConnected.isPreconnected


/-- Non-vacuity: the domain contains the 5₂ saddle root region — any non-real
point, e.g. `i`. -/
theorem I_mem_reflDomain : Complex.I ∈ reflDomain := Or.inl (by simp)

end QOU.Archimedean
