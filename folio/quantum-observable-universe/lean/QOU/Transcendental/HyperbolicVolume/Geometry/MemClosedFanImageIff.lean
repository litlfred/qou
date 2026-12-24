import QOU.Transcendental.HyperbolicVolume.Geometry.VolumeLine

set_option autoImplicit false

/-!
# Plane geometry of fans: `mem_closedFan_image_iff`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Geometry`.

Archimedean step: T3 `mem_closedFan_image_iff`
-/

open MeasureTheory Set Complex
open scoped Real ComplexConjugate

namespace QOU.HyperbolicVolume

/-- The closed triangle `(o, v_i, v_j)`, as three closed half-planes. -/
def closedFan (o vi vj : ℂ) : Set ℂ :=
  {w | 0 ≤ cross (vi - o) (w - o) ∧ cross (vj - o) (w - o) ≤ 0 ∧ 0 ≤ cross (vj - vi) (w - vi)}

/-- The closed fan with apex `o` and base `o + R e^{iα}`, `o + R e^{i(α+2θ)}` is the image of the
standard fan triangle under `u ↦ o + R e^{i(α+θ)} u`. -/
theorem mem_closedFan_image_iff {o : ℂ} {R α θ : ℝ} (hR : 0 < R) (h0 : 0 < θ) (hθ : θ < π / 2)
    (u : ℂ) :
    o + (R * exp ((α + θ : ℝ) * I)) * u ∈
        closedFan o (o + R * exp ((α : ℝ) * I)) (o + R * exp ((α + 2 * θ : ℝ) * I)) ↔
      u ∈ fanTri θ := by
  set c : ℂ := R * exp ((α + θ : ℝ) * I)
  have hvi : (R : ℂ) * exp ((α : ℝ) * I) = c * exp ((-θ : ℝ) * I) := by
    simp only [c, mul_assoc, ← Complex.exp_add]; congr 2; push_cast; ring
  have hvj : (R : ℂ) * exp ((α + 2 * θ : ℝ) * I) = c * exp ((θ : ℝ) * I) := by
    simp only [c, mul_assoc, ← Complex.exp_add]; congr 2; push_cast; ring
  have hc : normSq c = R ^ 2 := by
    simp only [c, map_mul, Complex.normSq_eq_norm_sq,
      Complex.norm_exp_ofReal_mul_I, Complex.norm_real, Real.norm_eq_abs, sq_abs]; ring
  have hsθ : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi h0 (by linarith)
  have hcθ : 0 < Real.cos θ := Real.cos_pos_of_mem_Ioo ⟨by linarith, hθ⟩
  have hR2 : 0 < R ^ 2 := by positivity
  have e1 : cross ((o + R * exp ((α : ℝ) * I)) - o) ((o + c * u) - o)
      = R ^ 2 * (Real.cos θ * u.im + Real.sin θ * u.re) := by
    rw [add_sub_cancel_left, add_sub_cancel_left, hvi, cross_mul_mul, hc, cross_eq]
    rw [show ((-θ : ℝ) : ℂ) * I = ((-θ : ℝ) : ℂ) * I from rfl, Complex.exp_ofReal_mul_I_re,
      Complex.exp_ofReal_mul_I_im, Real.cos_neg, Real.sin_neg]; ring
  have e2 : cross ((o + R * exp ((α + 2 * θ : ℝ) * I)) - o) ((o + c * u) - o)
      = R ^ 2 * (Real.cos θ * u.im - Real.sin θ * u.re) := by
    rw [add_sub_cancel_left, add_sub_cancel_left, hvj, cross_mul_mul, hc, cross_eq,
      Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]
  have e3 : cross ((o + R * exp ((α + 2 * θ : ℝ) * I)) - (o + R * exp ((α : ℝ) * I)))
      ((o + c * u) - (o + R * exp ((α : ℝ) * I)))
      = 2 * R ^ 2 * Real.sin θ * (Real.cos θ - u.re) := by
    rw [add_sub_add_left_eq_sub, add_sub_add_left_eq_sub, hvi, hvj, ← mul_sub, ← mul_sub,
      cross_mul_mul, hc, cross_eq]
    simp only [sub_re, sub_im, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im,
      Real.cos_neg, Real.sin_neg]
    ring
  have ht : Real.tan θ = Real.sin θ / Real.cos θ := Real.tan_eq_sin_div_cos θ
  simp only [closedFan, mem_setOf_eq, e1, e2, e3, fanTri]
  have key : |u.im| ≤ u.re * Real.tan θ ↔
      0 ≤ Real.cos θ * u.im + Real.sin θ * u.re ∧ Real.cos θ * u.im - Real.sin θ * u.re ≤ 0 := by
    rw [ht, mul_div_assoc', le_div_iff₀ hcθ, ← abs_of_pos hcθ, ← abs_mul, abs_of_pos hcθ, abs_le]
    constructor
    · rintro ⟨a, b⟩; constructor <;> linarith
    · rintro ⟨a, b⟩; constructor <;> linarith
  rw [key]
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · by_contra hc; push_neg at hc; nlinarith
    · by_contra hc; push_neg at hc; nlinarith
    · by_contra hc; push_neg at hc; nlinarith [mul_pos hR2 hsθ]
  · rintro ⟨⟨h1, h2⟩, h3⟩
    refine ⟨by positivity, ?_, ?_⟩
    · nlinarith
    · have := mul_pos hR2 hsθ; nlinarith

end QOU.HyperbolicVolume
