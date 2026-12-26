import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels.BringEqsHom

/-!
# Bring's curve and the quartics as Riemann surfaces and as function fields: `isCurve_bring_iff`

One step towards `isCurve_bring_iff`; see `ProjectiveModels.lean`.

Archimedean step: T3 isCurve_bring_iff
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

section bring

open MvPolynomial

/-- **Bring's curve.** -/
theorem isCurve_bring_iff : IsCurve X bringEqs ↔ ∃ z : Fin 5 → Mero X.X, IsBring ℂ z := by
  have h2 : (2 : Mero X.X) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap ℂ (Mero X.X))).2 (two_ne_zero (α := ℂ))
    rwa [map_ofNat] at this
  have h3 : (3 : Mero X.X) ≠ 0 := by
    have := (_root_.map_ne_zero (algebraMap ℂ (Mero X.X))).2 (three_ne_zero (α := ℂ))
    rwa [map_ofNat] at this
  constructor
  · intro h
    obtain ⟨z, -, hgen, htr, heq⟩ := exists_coordinates h bringEqs_hom
    refine ⟨z, (bringEq_iff_powerSum h2 h3 z).2 ⟨?_, ?_, ?_⟩, hgen, htr⟩
    · have := heq _ (.inl rfl)
      simpa only [map_sum, MvPolynomial.aeval_X] using this
    · have := heq _ (.inr (.inl rfl))
      simpa only [map_sum, map_pow, MvPolynomial.aeval_X] using this
    · have := heq _ (.inr (.inr rfl))
      simpa only [map_sum, map_pow, MvPolynomial.aeval_X] using this
  · rintro ⟨z, hz⟩
    obtain ⟨i₀, j₀, htr⟩ := hz.trans
    have hz0 : z ≠ 0 := fun h0 => htr (by
      rw [h0, Pi.zero_apply, zero_div]; exact isAlgebraic_zero)
    obtain ⟨e1, e2, e3⟩ := (bringEq_iff_powerSum h2 h3 z).1 hz.eqs
    refine isCurve_of_embeds hz0 hz.embeds bringEqs_hom ?_ fun v hv h => ?_
    · rintro p (rfl | rfl | rfl) i -
      · simp only [map_sum, MvPolynomial.aeval_X, ← Finset.sum_div, e1, zero_div]
      · simp only [map_sum, map_pow, MvPolynomial.aeval_X, div_pow, ← Finset.sum_div, e2, zero_div]
      · simp only [map_sum, map_pow, MvPolynomial.aeval_X, div_pow, ← Finset.sum_div, e3, zero_div]
    · refine hz.exists_place hv ((bringEq_iff_powerSum two_ne_zero three_ne_zero v).2 ⟨?_, ?_, ?_⟩)
      · have := h _ (.inl rfl)
        simpa only [map_sum, eval_X] using this
      · have := h _ (.inr (.inl rfl))
        simpa only [map_sum, map_pow, eval_X] using this
      · have := h _ (.inr (.inr rfl))
        simpa only [map_sum, map_pow, eval_X] using this

end bring

end CompactSurface
