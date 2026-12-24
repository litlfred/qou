import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.OffDiagLinear

/-!
# jones relation

One step of `JonesRepresentation.lean`.

Archimedean step: T3 `jones_relation`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Main

variable {r : ℕ}

theorem jones_relation (hr : 3 ≤ r) {q : ℂ} (hq : IsRoot r q) :
    ((jonesBraiding hr hq).b - (jonesBraiding hr hq).a) ^ 2 * (jonesBraiding hr hq).δ⁻¹ ^ 2 =
      -((jonesBraiding hr hq).a * (jonesBraiding hr hq).b) := by
  have h0 : q ≠ 0 := fun h0 => by
    have := norm_of_isRoot hq; rw [h0, norm_zero] at this; norm_num at this
  have hδ := (jonesBraiding hr hq).δ_ne
  have hsq : (jonesBraiding hr hq).δ ^ 2 = q ^ 2 + 2 + (q ^ 2)⁻¹ := by
    show ((2 * Real.cos (Real.pi / r) : ℝ) : ℂ) ^ 2 = _
    obtain ⟨s, hs, h⟩ := hq
    have e : (q ^ 2)⁻¹ = Complex.exp ((-(s * (2 * Real.pi / r)) : ℝ) * Complex.I) := by
      rw [h, ← Complex.exp_neg]; congr 1; push_cast; ring
    have hc : Real.cos (s * (2 * Real.pi / r)) = 2 * Real.cos (Real.pi / r) ^ 2 - 1 := by
      rw [← Real.cos_two_mul]
      rcases hs with rfl | rfl
      · congr 1; ring
      · rw [neg_one_mul, Real.cos_neg]; congr 1; ring
    rw [e, h, Complex.exp_mul_I, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin,
      ← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_neg, Real.sin_neg, hc]
    push_cast; ring
  rw [inv_pow, ← div_eq_mul_inv, div_eq_iff (pow_ne_zero 2 hδ), hsq]
  show (-q⁻¹ - q) ^ 2 = -(q * -q⁻¹) * _
  field_simp; ring

end Main

end QOU.PathTower
