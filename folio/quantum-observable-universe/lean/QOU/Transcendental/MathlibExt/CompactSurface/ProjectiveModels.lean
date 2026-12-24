import QOU.Transcendental.MathlibExt.CompactSurface.ProjectiveModels.KkQuarticHom

/-!
# Bring's curve and the quartics as Riemann surfaces and as function fields

* `isCurve_bring_iff`: `X` is Bring's curve in `ℙ⁴` if and only if its function field has
  coordinates as in `IsBring`.
* `isCurve_quartic_iff`: for genus 3, `X` is the quartic `𝒞_t` in `ℙ²` if and only if its function
  field is `ℂ(x, y)` with the equation of `𝒞_t`.

Archimedean step: T3 isCurve_quartic_iff
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface}

section quartic

open MvPolynomial KleinFourQuartic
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
