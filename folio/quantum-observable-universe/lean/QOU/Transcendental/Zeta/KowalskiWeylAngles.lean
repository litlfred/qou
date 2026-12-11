import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.GroupTheory.OrderOfElement

/-!
# Kowalski's independence of Frobenius angles: the archimedean step

Archimedean step: T2 `angles_rational_independent` (evaluation of `e^{2iθ}` on the unit
circle).

The algebraic core lives in `QOU.Core.KowalskiWeylIndependence` and works over any
commutative ring: if the Galois group of the `L`-polynomial is all of `W(C_g)` and some
`βⱼ = αⱼ² q⁻¹` is not a root of unity, the `βⱼ` are multiplicatively independent modulo
roots of unity (`beta_independent`). With `βⱼ = e^{2iθⱼ}`, multiplicative independence of the
`βⱼ` modulo `μ_∞` is the statement that `Σ nⱼ θⱼ ∈ ℚ π` forces `n = 0`, i.e.
`1, θ₁/π, …, θ_g/π` are `ℚ`-linearly independent. That translation is the only statement
of this module.

Companion modules, one archimedean statement each:
`QOU.Transcendental.Zeta.KowalskiWeylBeta` (`αⱼ = √q e^{iθⱼ}` gives `βⱼ = e^{2iθⱼ}`),
`QOU.Transcendental.Zeta.KowalskiWeylAnglesOfWeyl` (the composition with the algebraic core),
`QOU.Transcendental.Zeta.KowalskiFamilyLimit` (the cited family input and Kowalski's theorem
as an implication).

Sorry-free. No measured value enters.
-/

namespace QOU.Transcendental.Zeta.KowalskiWeylAngles

open Complex

/-- The unit `e^{it} ∈ ℂˣ`. -/
noncomputable def expUnit (t : ℝ) : ℂˣ := Units.mk0 (Complex.exp (t * I)) (Complex.exp_ne_zero _)

/-- **The archimedean step (T2).** If the `e^{2iθⱼ}` are multiplicatively independent modulo
roots of unity, then `Σ nⱼ θⱼ = r π` with `r ∈ ℚ` forces `n = 0`. -/
theorem angles_rational_independent {ι : Type*} [Fintype ι] (θ : ι → ℝ)
    (h : ∀ n : ι → ℤ, IsOfFinOrder (∏ j, expUnit (2 * θ j) ^ n j) → n = 0)
    (n : ι → ℤ) (r : ℚ) (hr : ∑ j, (n j : ℝ) * θ j = r * Real.pi) : n = 0 := by
  apply h n
  refine isOfFinOrder_iff_pow_eq_one.mpr ⟨r.den, r.den_pos, ?_⟩
  apply Units.ext
  have hv : ∀ t, ((expUnit t : ℂˣ) : ℂ) = Complex.exp (t * I) := fun _ => rfl
  simp only [Units.val_pow_eq_pow_val, Units.coe_prod, Units.val_zpow_eq_zpow_val,
    hv, Units.val_one]
  have e1 : ∀ j, Complex.exp ((2 * θ j : ℝ) * I) ^ n j
      = Complex.exp ((n j : ℂ) * ((2 * θ j : ℝ) * I)) := fun j => (Complex.exp_int_mul _ _).symm
  rw [Finset.prod_congr rfl (fun j _ => e1 j), ← Complex.exp_sum, ← Complex.exp_nat_mul]
  have e2 : (r.den : ℂ) * ∑ j, (n j : ℂ) * ((2 * θ j : ℝ) * I)
      = (r.num : ℂ) * (2 * Real.pi * I) := by
    have hsum : ∑ j, (n j : ℂ) * ((2 * θ j : ℝ) * I)
        = 2 * I * ((∑ j, (n j : ℝ) * θ j : ℝ) : ℂ) := by
      push_cast; rw [Finset.mul_sum]; refine Finset.sum_congr rfl (fun j _ => ?_); ring
    rw [hsum, hr]
    have hnum : (r : ℂ) * (r.den : ℂ) = (r.num : ℂ) := by exact_mod_cast Rat.mul_den_eq_num r
    push_cast
    rw [← hnum]; ring
  rw [e2, Complex.exp_int_mul_two_pi_mul_I]

end QOU.Transcendental.Zeta.KowalskiWeylAngles
