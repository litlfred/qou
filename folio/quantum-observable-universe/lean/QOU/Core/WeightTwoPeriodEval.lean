import QOU.Core.WeightTwoMotivicLayer
import QOU.Core.Fig8Li2Zeta6Motivic
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Algebra.MvPolynomial.CommRing

set_option autoImplicit false

/-!
# Evaluation of the weight ≤ 2 motivic layer in an abstract `ℚ`-algebra

Algebraic part of `Transcendental.MassTheory.Fig8MotivicPeriodMap` (archimedean rewrite, owner
ruling 2026-12-06, issue #12311). For any commutative `ℚ`-algebra `A` and any `ℚ`-algebra map
`ev : ℚ[L, f₂] → A` with `ev L = ℓ`, `ev f₂ = v`, the period computations and the consequences of
"`ev` is injective" are formal. The real period map is the instance `A = ℝ`, `ℓ = π`,
`v = Vol(4₁)`; that instance is the module's one archimedean step.

* `ev_li2m`: `ev (c·f₂ + r·L²) = c·v + r·ℓ²`;
* `ev_li2Zeta6Re`, `ev_li2Zeta6Im`: the two components of `Li₂(ζ₆)`;
* `eq_of_ev_eq`, `D₂_eq_of_ev_eq`, `D₂_eq_zero_of_ev_eq_rat_sq`: consequences of injectivity;
* `exists_kernel_of_not_injective`: failure of injectivity is a nonzero kernel element.
-/

namespace QOU.Core.WeightTwoPeriodEval

open QOU.Core.WeightTwoMotivicLayer QOU.Archimedean.Fig8Motive

variable {A : Type*} [CommRing A] [Algebra ℚ A] (ev : MotAlg →ₐ[ℚ] A) {ℓ v : A}

theorem ev_li2m (hL : ev L = ℓ) (hf : ev f₂ = v) (c r : ℚ) :
    ev (li2m c r) = algebraMap ℚ A c * v + algebraMap ℚ A r * ℓ ^ 2 := by
  simp [li2m, map_add, map_mul, map_pow, hL, hf, MvPolynomial.algHom_C]

theorem ev_li2Zeta6Re (hL : ev L = ℓ) (hf : ev f₂ = v) :
    ev li2Zeta6Re = algebraMap ℚ A (1 / 36) * ℓ ^ 2 := by
  rw [li2Zeta6Re, ev_li2m ev hL hf]; simp

theorem ev_li2Zeta6Im (hL : ev L = ℓ) (hf : ev f₂ = v) :
    ev li2Zeta6Im = algebraMap ℚ A (1 / 2) * v := by
  rw [li2Zeta6Im, ev_li2m ev hL hf]; simp

/-- With an injective evaluation, equal values force equal motivic data. -/
theorem eq_of_ev_eq (h : Function.Injective ev) {ξ η : MotAlg} (he : ev ξ = ev η) : ξ = η :=
  h he

/-- ... in particular the new-primitive coefficient is visible in the value. -/
theorem D₂_eq_of_ev_eq (h : Function.Injective ev) {ξ η : MotAlg} (he : ev ξ = ev η) :
    D₂ ξ = D₂ η := by
  rw [eq_of_ev_eq ev h he]

/-- With an injective evaluation, a value in `ℚ·ℓ²` is pure area/CS: `D₂ ξ = 0`. -/
theorem D₂_eq_zero_of_ev_eq_rat_sq (hL : ev L = ℓ) (hf : ev f₂ = v)
    (h : Function.Injective ev) {ξ : MotAlg} {r : ℚ}
    (he : ev ξ = algebraMap ℚ A r * ℓ ^ 2) : D₂ ξ = 0 := by
  have h2 : ev ξ = ev (li2m 0 r) := by rw [he, ev_li2m ev hL hf]; simp
  rw [D₂_eq_of_ev_eq ev h h2, D₂_li2m]; simp

/-- The area/CS sector has value in `ℚ·ℓ²` (unconditional). -/
theorem ev_li2m_of_c_zero (hL : ev L = ℓ) (hf : ev f₂ = v) (r : ℚ) :
    ev (li2m 0 r) = algebraMap ℚ A r * ℓ ^ 2 := by
  rw [ev_li2m ev hL hf]; simp

/-- If `ev` is not injective it has a nonzero kernel element. -/
theorem exists_kernel_of_not_injective (h : ¬ Function.Injective ev) :
    ∃ ξ : MotAlg, ξ ≠ 0 ∧ ev ξ = 0 := by
  rw [injective_iff_map_eq_zero] at h
  push_neg at h
  obtain ⟨ξ, h0, hne⟩ := h
  exact ⟨ξ, hne, h0⟩

end QOU.Core.WeightTwoPeriodEval
