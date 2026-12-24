import QOU.Transcendental.MathlibExt.CompactSurface.CurveField
import QOU.Transcendental.MathlibExt.CompactSurface.Genus

/-!
# Bring's curve and the quartics as Riemann surfaces and as function fields

* `isCurve_bring_iff`: `X` is Bring's curve in `ℙ⁴` if and only if its function field has
  coordinates as in `IsBring`.
* `isCurve_quartic_iff`: for genus 3, `X` is the quartic `𝒞_t` in `ℙ²` if and only if its function
  field is `ℂ(x, y)` with the equation of `𝒞_t`.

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

theorem bringEqs_hom : ∀ p ∈ bringEqs, ∃ d : ℕ, ∀ (c : ℂ) (v : Fin 5 → ℂ),
    eval (c • v) p = c ^ d * eval v p := by
  rintro p (rfl | rfl | rfl)
  · refine ⟨1, fun c v => ?_⟩
    simp only [map_sum, eval_X, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, pow_one]
  · refine ⟨2, fun c v => ?_⟩
    simp only [map_sum, map_pow, eval_X, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_pow]
  · refine ⟨3, fun c v => ?_⟩
    simp only [map_sum, map_pow, eval_X, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_pow]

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

section quartic

open MvPolynomial KleinFourQuartic

theorem kkQuartic_hom (t : ℂ) : ∀ p ∈ ({kkQuartic t} : Set (MvPolynomial (Fin 3) ℂ)), ∃ d : ℕ,
    ∀ (c : ℂ) (v : Fin 3 → ℂ), eval (c • v) p = c ^ d * eval v p := by
  rintro p rfl
  refine ⟨4, fun c v => ?_⟩
  simp only [kkQuartic, map_add, map_mul, map_pow, eval_X, eval_C, Pi.smul_apply, smul_eq_mul]
  ring

variable [Algebra (Polynomial ℂ) (Mero X.X)] [Algebra (RatFunc ℂ) (Mero X.X)]
  [IsScalarTower (Polynomial ℂ) (RatFunc ℂ) (Mero X.X)] [IsScalarTower ℂ (Polynomial ℂ) (Mero X.X)]
  [IsScalarTower ℂ (RatFunc ℂ) (Mero X.X)] [FiniteDimensional (RatFunc ℂ) (Mero X.X)]
  [Algebra.IsSeparable (RatFunc ℂ) (Mero X.X)]

/-- **The quartics `𝒞_t`.** -/
theorem isCurve_quartic_iff (hg : RiemannRoch.genus ℂ (Mero X.X) = 3) {t : ℂ} :
    (KKAdmissible t ∧ IsCurve X {kkQuartic t}) ↔
      ∃ x y : Mero X.X, IsQuartic ℂ t x y := by
  constructor
  · rintro ⟨ht, h⟩
    obtain ⟨z, -, hgen, htr, heq⟩ := exists_coordinates h (kkQuartic_hom t)
    refine ⟨_, _, KleinFourQuartic.isQuartic_of_coordinates ht.1 ht.2.1 ht.2.2 hgen htr ?_⟩
    have := heq _ rfl
    simpa only [kkQuartic, map_add, map_mul, map_pow, MvPolynomial.aeval_X,
      MvPolynomial.aeval_C] using this
  · rintro ⟨x, y, h⟩
    refine ⟨⟨h.ne₁, h.ne₂, h.ne₃⟩, ?_⟩
    refine isCurve_of_embeds (z := ![1, x, y]) (fun h0 => one_ne_zero (congrFun h0 0))
      (h.embeds hg) (kkQuartic_hom t) ?_ fun v hv h' => ?_
    · rintro p rfl i hi
      simp only [kkQuartic, map_add, map_mul, map_pow, MvPolynomial.aeval_X, MvPolynomial.aeval_C]
      have e0 : (![1, x, y] : Fin 3 → Mero X.X) 0 = 1 := rfl
      have e1 : (![1, x, y] : Fin 3 → Mero X.X) 1 = x := rfl
      have e2 : (![1, x, y] : Fin 3 → Mero X.X) 2 = y := rfl
      rw [e0, e1, e2]
      field_simp
      linear_combination h.rel
    · refine h.exists_place hg hv ?_
      have := h' _ rfl
      simpa only [kkQuartic, map_add, map_mul, map_pow, eval_X, eval_C] using this

end quartic

end CompactSurface
