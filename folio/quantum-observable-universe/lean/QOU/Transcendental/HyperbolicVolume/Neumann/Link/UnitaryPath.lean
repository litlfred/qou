import QOU.Transcendental.HyperbolicVolume.Neumann.FrameField
import QOU.BraidsAndKnots.NeumannFrames.Quat
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# A smooth path of unitary matrices with a given end

Archimedean step: T1 exists_unitary_path
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **A smooth path in `SU(2)`** from `1` to a matrix whose second column is `± (a, b)`. -/
theorem exists_unitary_path {a b : ℂ} (h : a * star a + b * star b = 1) : ∃ P : ℝ → SL2C, (∀ t, IsUnitary (P t)) ∧ (∀ i j, ContDiff ℝ 2 fun t => P t i j) ∧
    P 0 = 1 ∧ (P 1 0 1 = a ∧ P 1 1 1 = b ∨ P 1 0 1 = -a ∧ P 1 1 1 = -b) := by
  have key : ∀ {a b : ℂ}, a * star a + b * star b = 1 → 0 ≤ b.re → ∃ P : ℝ → SL2C, (∀ t, IsUnitary (P t)) ∧ (∀ i j, ContDiff ℝ 2 fun t => P t i j) ∧
      P 0 = 1 ∧ P 1 0 1 = a ∧ P 1 1 1 = b := fun {a b} h hb => by
    have h1 : a.re ^ 2 + a.im ^ 2 + b.re ^ 2 + b.im ^ 2 = 1 := by
      have := congrArg Complex.re h
      simp at this
      linear_combination this
    let D : ℝ → ℝ := fun t => 1 - 2 * t * (1 - t) * (1 - b.re)
    have hb1 : b.re ≤ 1 := by nlinarith [sq_nonneg a.re, sq_nonneg a.im, sq_nonneg b.im]
    have hD : ∀ t, 0 < D t := fun t => by
      show 0 < 1 - 2 * t * (1 - t) * (1 - b.re)
      nlinarith [mul_nonneg (sq_nonneg (t - 1 / 2)) (sub_nonneg.2 hb1)]
    let u : ℝ → ℂ := fun t => ((√(D t))⁻¹ : ℝ)
    have hu : ∀ t, u t * u t * D t = 1 := fun t => by
      have h2 := Real.sqrt_pos.2 (hD t)
      have h3 : (√(D t))⁻¹ * (√(D t))⁻¹ * D t = 1 := by
        nth_rewrite 3 [← Real.mul_self_sqrt (hD t).le]
        field_simp
      have h4 := congrArg Complex.ofReal h3
      simp only [u]
      push_cast at h4 ⊢
      exact h4
    have hus : ∀ t, star (u t) = u t := fun t => Complex.conj_ofReal _
    have hts : ∀ t : ℝ, star (t : ℂ) = t := fun t => Complex.conj_ofReal _
    have hsum : ∀ t : ℝ, ((1 - t) + t * star b) * ((1 - t) + t * b) + t * a * (t * star a) = (D t : ℂ) := fun t => by
      have h4 : b + star b = ((2 * b.re : ℝ) : ℂ) := by rw [Complex.star_def]; exact Complex.add_conj b
      show _ = ((1 - 2 * t * (1 - t) * (1 - b.re) : ℝ) : ℂ)
      push_cast at h4 ⊢
      linear_combination (t : ℂ) ^ 2 * h + (1 - t : ℂ) * t * h4
    let P : ℝ → SL2C := fun t => slMk (u t * ((1 - t) + t * star b)) (u t * (t * a)) (-(u t * (t * star a))) (u t * ((1 - t) + t * b)) (by
      linear_combination u t * u t * hsum t + hu t)
    have hsu : ContDiff ℝ 2 u := by
      have h5 : ContDiff ℝ 2 D := by simp only [D]; fun_prop
      exact Complex.ofRealCLM.contDiff.comp ((h5.sqrt fun t => (hD t).ne').inv fun t => (Real.sqrt_pos.2 (hD t)).ne')
    have ht : ContDiff ℝ 2 fun t : ℝ => (t : ℂ) := Complex.ofRealCLM.contDiff
    have hu0 : u 0 = 1 := by simp [u, D]
    have hu1 : u 1 = 1 := by simp [u, D]
    refine ⟨P, fun t => ⟨?_, ?_⟩, fun i j => ?_, ?_, ?_, ?_⟩
    · show -(u t * (t * star a)) = -star (u t * (t * a))
      rw [star_mul', star_mul', hus, hts]
    · show u t * ((1 - t) + t * b) = star (u t * ((1 - t) + t * star b))
      rw [star_mul', star_add, star_sub, star_one, star_mul', star_star, hus, hts]
    · fin_cases i <;> fin_cases j
      exacts [hsu.mul ((contDiff_const.sub ht).add (ht.mul contDiff_const)), hsu.mul (ht.mul contDiff_const), (hsu.mul (ht.mul contDiff_const)).neg,
        hsu.mul ((contDiff_const.sub ht).add (ht.mul contDiff_const))]
    · refine Subtype.ext (funext fun i => funext fun j => ?_)
      fin_cases i <;> fin_cases j
      · show u 0 * ((1 - (0 : ℝ)) + (0 : ℝ) * star b) = 1
        rw [hu0]; simp
      · show u 0 * ((0 : ℝ) * a) = 0
        simp
      · show -(u 0 * ((0 : ℝ) * star a)) = 0
        simp
      · show u 0 * ((1 - (0 : ℝ)) + (0 : ℝ) * b) = 1
        rw [hu0]; simp
    · show u 1 * ((1 : ℝ) * a) = a
      rw [hu1]; simp
    · show u 1 * ((1 - (1 : ℝ)) + (1 : ℝ) * b) = b
      rw [hu1]; simp
  rcases le_total 0 b.re with hb | hb
  · obtain ⟨P, h1, h2, h3, h4⟩ := key h hb
    exact ⟨P, h1, h2, h3, Or.inl h4⟩
  · obtain ⟨P, h1, h2, h3, h4⟩ := key (a := -a) (b := -b) (by rw [star_neg, star_neg, neg_mul_neg, neg_mul_neg]; exact h) (by simpa using hb)
    exact ⟨P, h1, h2, h3, Or.inr h4⟩

end QOU.HyperbolicVolume.Neumann
