import Mathlib.Algebra.Ring.Basic

/-!
# Symmetry under `s ↦ 1 − s` survives a symmetric correction

A purely algebraic lemma, over any additive commutative group of values. If `Λ = Λ₀ − c`
pointwise and the correction `c` is itself symmetric under `s ↦ 1 − s`, then `Λ₀` is symmetric
exactly when `Λ` is. For the Riemann ζ the correction is `c(s) = 1/s + 1/(1 − s)`, and this is
the passage between the entire `Λ₀` and the completed `Λ`
(`QOU.Transcendental.Bridges.Periods.ZetaFunctionalEquationTheta`). No analysis enters.

No `sorry`, no `axiom`, no empirical value.
-/

namespace QOU.Core.OneSubSymmetry

variable {R M : Type*} [Ring R] [AddCommGroup M]

/-- If `Λ = Λ₀ − c` and `c(1 − s) = c(s)`, then `Λ₀` is symmetric under `s ↦ 1 − s` iff `Λ` is. -/
theorem one_sub_symm_iff_of_sub {Λ Λ₀ c : R → M} (hΛ : ∀ s, Λ s = Λ₀ s - c s)
    (hc : ∀ s, c (1 - s) = c s) :
    (∀ s, Λ₀ (1 - s) = Λ₀ s) ↔ ∀ s, Λ (1 - s) = Λ s := by
  constructor
  · intro h s
    rw [hΛ, hΛ, h, hc]
  · intro h s
    have h1 := hΛ (1 - s)
    rw [h s, hΛ, hc] at h1
    exact (sub_left_inj.mp h1).symm

end QOU.Core.OneSubSymmetry
