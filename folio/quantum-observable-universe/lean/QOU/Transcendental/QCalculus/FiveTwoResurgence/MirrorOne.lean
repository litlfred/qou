import QOU.Transcendental.QCalculus.FiveTwoResurgence.StNorm
import QOU.Transcendental.QCalculus.FiveTwoResurgence.CrudeJet
import QOU.Transcendental.QCalculus.FiveTwoResurgence.MirrorTerm
import QOU.Transcendental.QCalculus.FiveTwoResurgence.BilinearLe
import QOU.Transcendental.QCalculus.FigureEightResurgence.NormEEq

/-!
# The mirror image at zeta = 1/b on the imaginary axis

One step towards the Borel transform of the state integral of the knot `5₂`.

Archimedean step: T3 mirror_one
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoResurgence

open Complex Set Filter Topology MeasureTheory
open Complex.Faddeev
open FigureEightResurgence (nrm)

open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.FigureEightGrowth in
/-- **The integral of the mirror image at `ζ = 1/b` for `b² = it`**: its series has positive terms, and it is at most a power of
`1/t` times `e^{P/(2πt)}` with `P` the largest exponent. -/
theorem mirror_one {G : ℂ → ℂ → ℂ} (hG : IsPower 1 2 G) {p : ℝ} (hp : p ^ 3 = p + 1) (p1 : 1 < p) :
    ∃ C : ℝ, 0 < C ∧ ∀ (t : ℝ) (b : ℂ), 0 < t → 2 * Real.pi * t ≤ 1 → 0 < b.re → b ^ 2 = t * I →
      ‖st G 1 b‖ ≤ C * (1 / t) ^ 10 *
        Real.exp ((-(3 * Real.log p) ^ 2 + 3 * (reLi 0 - reLi (-(3 * Real.log p)))) / (2 * Real.pi) / t) := by
  obtain ⟨V, hV⟩ : ∃ V, V = 608 * (3 * Real.exp (6 / 1)) * (1 / 1 : ℝ) ^ 5 := ⟨_, rfl⟩
  have V0 : 0 < V := by rw [hV]; positivity
  refine ⟨300 * V * 608 * 2, by positivity, fun t b ht t1 hr hb => ?_⟩
  obtain ⟨P, hP⟩ : ∃ P, P = -(3 * Real.log p) ^ 2 + 3 * (reLi 0 - reLi (-(3 * Real.log p))) := ⟨_, rfl⟩
  have pi := Real.pi_gt_three
  have b0 : b ≠ 0 := by rintro rfl; simp at hr
  have tt : t ≤ 1 := by nlinarith
  have hi : 0 < b.im := by
    have := congrArg im hb
    rw [sq, mul_im] at this
    simp at this
    by_contra hc
    have := mul_nonpos_of_nonneg_of_nonpos hr.le (not_lt.1 hc)
    linarith
  have nb : ‖b‖ ^ 2 = t := by rw [← norm_pow, hb, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.le]
  have h1 : ‖b‖ < 1 := by nlinarith [norm_nonneg b]
  rw [st_norm rfl one_ne_zero two_ne_zero hG 1 hr hi h1, hb, zpow_one, ← hP]
  obtain ⟨y, hy⟩ : ∃ y, y = 2 * Real.pi * t := ⟨_, rfl⟩
  have y0 : 0 < y := by rw [hy]; positivity
  have y1 : y ≤ 1 := hy ▸ t1
  have qe : e (t * I) = (Real.exp (-y) : ℂ) := by
    rw [hy, ofReal_exp]; unfold e; congr 1; push_cast; linear_combination (2 * Real.pi * t : ℂ) * I_sq
  obtain ⟨-, n2⟩ := FigureEightResurgence.norm_e_eq (t * I)
  have pe : ‖e (-1 / (t * I))‖ ≤ Real.exp (-1) := by
    rw [n2]; refine Real.exp_le_exp.2 (neg_le_neg ?_)
    have : (t * I : ℂ).im / normSq (t * I) = 1 / t := by simp
    rw [this]
    have : 1 ≤ 1 / t := by rw [le_div_iff₀ ht]; linarith
    nlinarith
  have ti : ‖(t * I : ℂ)⁻¹‖ = 1 / t := by
    rw [norm_inv, norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.le, one_div]
  have tn : ‖(t * I : ℂ)‖ = t := by rw [norm_mul, norm_I, mul_one, norm_real, Real.norm_of_nonneg ht.le]
  rw [qe]
  generalize e (-1 / (t * I)) = r at *
  have r1 : ‖r‖ ≤ 1 := pe.trans (Real.exp_le_one_iff.2 (by norm_num))
  have rr : ‖r‖ * ‖r‖ ≤ 1 := mul_le_one₀ r1 (norm_nonneg _) r1
  have T0 : 0 < 3 * Real.exp (6 / 1) := by positivity
  obtain ⟨b0, b1, b2⟩ := crude_jet one_ne_zero (by norm_num) one_pos le_rfl (c := ((1 : ℤ) : ℂ)) pe rr (by simp) T0
    (crude_term one_ne_zero one_pos le_rfl pe rr).1 hV
  rw [div_one, one_pow, mul_one] at b1 b2
  have tm : ∀ m, ‖(1 : ℂ) ^ m * resCoef 2 (Real.exp (-y) : ℂ) 1 m‖ ≤ Real.exp (P / y) * Real.exp (-y) ^ m := fun m => by
    rw [hP]; exact mirror_term hp p1 y0 m
  have qn : ‖(Real.exp (-y) : ℂ)‖ ≤ Real.exp (-y) := by rw [norm_real, Real.norm_of_nonneg (Real.exp_pos _).le]
  have qn1 : ‖(1 : ℂ)‖ * ‖(Real.exp (-y) : ℂ)‖ ≤ 1 := by
    rw [norm_one, one_mul]; exact qn.trans (Real.exp_le_one_iff.2 (by linarith))
  obtain ⟨W, hW⟩ : ∃ W, W = 608 * Real.exp (P / y) * (1 / y) ^ 5 := ⟨_, rfl⟩
  obtain ⟨a0, a1, a2⟩ := crude_jet two_ne_zero le_rfl y0 y1 (X := 1) (c := 0) qn qn1 (by simp) (Real.exp_pos _) tm hW
  obtain ⟨E, hE⟩ : ∃ E, E = Real.exp (P / (2 * Real.pi) / t) := ⟨_, rfl⟩
  have hE' : Real.exp (P / y) = E := by rw [hE, hy, div_div]
  have E0 : 0 < E := hE ▸ Real.exp_pos _
  rw [← hE]
  rw [hE'] at hW
  obtain ⟨s, hs⟩ : ∃ s, s = 1 / t := ⟨_, rfl⟩
  have s1 : 1 ≤ s := by rw [hs, le_div_iff₀ ht]; linarith
  have ys : 1 / y ≤ s := by rw [hs, hy]; exact one_div_le_one_div_of_le ht (by nlinarith)
  have yi : 0 < 1 / y := by positivity
  rw [← hs] at ti ⊢
  have W1 : W ≤ 608 * E * s ^ 5 := by rw [hW]; gcongr
  have W0 : 0 ≤ W := (norm_nonneg _).trans a0
  replace a1 := a1.trans (show _ ≤ 15 * s ^ 2 * W by gcongr)
  replace a2 := a2.trans (show _ ≤ 300 * s ^ 4 * W by gcongr)
  exact bilinear_le s1 V0.le W1 E0.le (tn.le.trans tt) ti.le a0 a1 a2 b0 b1 b2

end QOU.QCalculus.FiveTwoResurgence
