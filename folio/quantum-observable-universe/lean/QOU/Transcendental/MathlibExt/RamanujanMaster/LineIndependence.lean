/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.RamanujanMaster.LineIntegral
import QOU.Transcendental.MathlibExt.RamanujanMaster.StripBound
import QOU.Transcendental.MathlibExt.VerticalLineShift

/-!
# The line may be moved inside `0 < Re s < δ`

There is no pole in this strip.

Archimedean step: T3 `Admissible.line_indep`
-/

set_option autoImplicit false

namespace Complex.RamanujanMaster

open MeasureTheory Set Filter Topology

variable {φ : ℂ → ℂ} {A P C δ : ℝ}

/-- The line may be moved inside `0 < Re s < δ`. -/
theorem Admissible.line_indep (H : Admissible φ A P C δ) {x : ℝ} (hx : 0 < x) {a b : ℝ}
    (ha : 0 < a) (hab : a < b) (hb : b < δ) :
    (∫ y : ℝ, R φ x 0 0 (b + y * I)) = ∫ y : ℝ, R φ x 0 0 (a + y * I) := by
  obtain ⟨p, hap, hpb⟩ := exists_between hab
  have hcan : ∀ c : ℝ, c ≠ p → ∀ y : ℝ,
      ((c : ℂ) + y * I - p) * R φ x 0 0 (c + y * I) / (c + y * I - p) = R φ x 0 0 (c + y * I) := by
    intro c hc y
    refine mul_div_cancel_left₀ _ fun h => hc ?_
    have := congrArg re h
    simp at this; linarith
  obtain ⟨K, hK⟩ := H.strip_bound hx 0 (a := a) (b := b) (by simpa using ha) hb
  have hη : 0 < angle A - A := H.basic.2.2.2.1
  have hBlim : Tendsto (fun T : ℝ => K * Real.exp (-((angle A - A) * T))) atTop (𝓝 0) := by
    have := (Real.tendsto_exp_neg_atTop_nhds_zero.comp
      (tendsto_id.const_mul_atTop hη)).const_mul K
    simpa using this
  have hi : ∀ c : ℝ, 0 < c → c < δ → Integrable fun y : ℝ => R φ x 0 0 (c + y * I) := fun c h1 h2 =>
    (H.line_integrable hx (n := 0) (by simpa using h1) h2 (by simp)).1
  have key := integral_vertical_sub_eq_residue (h := fun s => (s - p) * R φ x 0 0 s) (a := a) (b := b)
    (p := p) (U := {s : ℂ | 0 < s.re} ∩ {s : ℂ | s.re < δ})
    (B := fun T => K * Real.exp (-((angle A - A) * T))) hap hpb
    ((isOpen_lt continuous_const continuous_re).inter (isOpen_lt continuous_re continuous_const))
    (fun s h1 h2 => ⟨ha.trans_le h1, h2.trans_lt hb⟩)
    (fun s hs => ((differentiableAt_id.sub_const _).mul (H.differentiableAt_R hx (m := 0) (k := 0)
      (by simpa using hs.1) hs.2 (by simp))).differentiableWithinAt)
    hBlim
    (fun s h1 h2 h3 => by
      have hs : s - p ≠ 0 := fun h => by
        have := congrArg im h
        simp only [sub_im, ofReal_im, sub_zero, zero_im] at this
        rw [this] at h3; norm_num at h3
      rw [mul_div_cancel_left₀ _ hs]
      exact hK s h1 h2 (Or.inl rfl))
    ((hi a ha (hab.trans hb)).congr (ae_of_all _ fun y => (hcan a hap.ne y).symm))
    ((hi b (ha.trans hab) hb).congr (ae_of_all _ fun y => (hcan b hpb.ne' y).symm))
  rw [integral_congr_ae (ae_of_all _ (hcan b hpb.ne')),
    integral_congr_ae (ae_of_all _ (hcan a hap.ne)), show
    (fun s : ℂ => (s - p) * R φ x 0 0 s) p = 0 by simp, mul_zero] at key
  exact sub_eq_zero.1 key

end Complex.RamanujanMaster
