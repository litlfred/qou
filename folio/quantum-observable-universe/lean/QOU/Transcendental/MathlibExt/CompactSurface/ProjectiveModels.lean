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

/-- Coordinates of a quartic, normalised. -/
theorem isQuartic_of_coordinates {E : Type*} [Field E] [Algebra ℂ E] {t : ℂ}
    (ht : KKAdmissible t) {z : Fin 3 → E}
    (hgen : IntermediateField.adjoin ℂ (Set.range fun p : Fin 3 × Fin 3 => z p.1 / z p.2) = ⊤)
    (htr : ∃ i l, Transcendental ℂ (z i / z l))
    (heq : z 0 ^ 4 + z 1 ^ 4 + z 2 ^ 4 + algebraMap ℂ E t *
      (z 0 ^ 2 * z 1 ^ 2 + z 1 ^ 2 * z 2 ^ 2 + z 2 ^ 2 * z 0 ^ 2) = 0) :
    IsQuartic ℂ t (z 1 / z 0) (z 2 / z 0) := by
  -- not all three coordinates are proportional
  have hnot : ∀ (c : Fin 3 → ℂ) (u : E), ¬ ∀ i, z i = algebraMap ℂ E (c i) * u := fun c u h => by
    obtain ⟨i, l, htr⟩ := htr
    apply htr
    by_cases hu : u = 0
    · rw [h i, hu, mul_zero, zero_div]; exact isAlgebraic_zero
    · rw [h i, h l, mul_div_mul_right _ _ hu, ← map_div₀]; exact isAlgebraic_algebraMap _
  -- a quadratic equation over `ℂ` for the square of a function
  have halg : ∀ (y : E) (p q : ℂ), y ^ 4 + algebraMap ℂ E p * y ^ 2 + algebraMap ℂ E q = 0 →
      ∃ c, y = algebraMap ℂ E c := fun y p q h => by
    have h1 : IsAlgebraic ℂ y := by
      refine ⟨Polynomial.X ^ 4 + Polynomial.C p * Polynomial.X ^ 2 + Polynomial.C q,
        Polynomial.Monic.ne_zero (by monicity!), ?_⟩
      simpa only [map_add, map_mul, map_pow, Polynomial.aeval_X, Polynomial.aeval_C] using h
    obtain ⟨c, hc⟩ := mem_range_of_isAlgClosed y h1
    exact ⟨c, hc.symm⟩
  have hz0 : z 0 ≠ 0 := fun h0 => by
    rw [h0] at heq
    by_cases h2 : z 2 = 0
    · rw [h2] at heq
      have h1 : z 1 = 0 := pow_eq_zero_iff (n := 4) (by norm_num) |>.1 (by linear_combination heq)
      exact hnot 0 0 fun i => by fin_cases i <;> simp [h0, h1, h2]
    · obtain ⟨c, hc⟩ := halg (z 1 / z 2) t 1 (by
        rw [map_one]; field_simp; linear_combination heq)
      refine hnot ![0, c, 1] (z 2) fun i => ?_
      fin_cases i
      · change z 0 = algebraMap ℂ E 0 * _
        rw [h0, map_zero, zero_mul]
      · change z 1 = algebraMap ℂ E c * _
        rw [← hc, div_mul_cancel₀ _ h2]
      · change z 2 = algebraMap ℂ E 1 * _
        rw [map_one, one_mul]
  have hrel : (z 1 / z 0) ^ 4 + (z 2 / z 0) ^ 4 + 1 + algebraMap ℂ E t *
      ((z 1 / z 0) ^ 2 * (z 2 / z 0) ^ 2 + (z 2 / z 0) ^ 2 + (z 1 / z 0) ^ 2) = 0 := by
    field_simp; linear_combination heq
  refine ⟨fun h => ?_, ?_, hrel, ht.1, ht.2.1, ht.2.2⟩
  · obtain ⟨a, ha⟩ := mem_range_of_isAlgClosed _ h
    rw [← ha] at hrel
    obtain ⟨b, hb⟩ := halg (z 2 / z 0) (t * (a ^ 2 + 1)) (a ^ 4 + 1 + t * a ^ 2) (by
      simp only [map_add, map_mul, map_pow, map_one]
      linear_combination hrel)
    refine hnot ![1, a, b] (z 0) fun i => ?_
    fin_cases i
    · change z 0 = algebraMap ℂ E 1 * _
      rw [map_one, one_mul]
    · change z 1 = algebraMap ℂ E a * _
      rw [ha, div_mul_cancel₀ _ hz0]
    · change z 2 = algebraMap ℂ E b * _
      rw [← hb, div_mul_cancel₀ _ hz0]
  · rw [eq_top_iff, ← hgen, IntermediateField.adjoin_le_iff]
    rintro _ ⟨⟨i, l⟩, rfl⟩
    have hmem : ∀ i, z i / z 0 ∈ IntermediateField.adjoin ℂ {z 1 / z 0, z 2 / z 0} := fun i => by
      fin_cases i
      · change z 0 / z 0 ∈ _
        rw [div_self hz0]; exact one_mem _
      · exact IntermediateField.subset_adjoin ℂ _ (Set.mem_insert _ _)
      · exact IntermediateField.subset_adjoin ℂ _ (Set.mem_insert_of_mem _ rfl)
    change z i / z l ∈ _
    rw [← div_div_div_cancel_right₀ hz0 (z i) (z l)]
    exact div_mem (hmem i) (hmem l)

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
    refine ⟨_, _, isQuartic_of_coordinates ht hgen htr ?_⟩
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
