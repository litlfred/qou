import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Gamma0
import QOU.Transcendental.MathlibExt.SingularModuli.Quadratic.NoQuadratic

/-!
# Two values of `j` determine the period of Bring's curve up to `Γ₀(5)`

Riera and Rodríguez find the period `τ₀` of Bring's curve from the values `j(τ₀) = -25/2` and
`j(5 τ₀) = -5 · 29³ / 2⁵`. This file proves that the two values determine `τ₀` up to `Γ₀(5)`, which
is the group that acts on Bring's half-plane (`BringLineStabilizer.stabilizer_iff`).

The value `-25/2` is not an algebraic integer, so `τ₀` satisfies no quadratic equation over `ℤ`
(`SingularModuli.no_quadratic`). The statement is then the case `N = 5` of
`ModularInvariantOrbits.exists_gamma0_of_jInv_eq`.

Archimedean step: T3 `period_unique`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits

namespace MathlibExt.BringPeriodUnique

/-- **Riera–Rodríguez, Theorem 2, uniqueness of the period.** Two points of the upper half-plane
with `j(τ) = -25/2` and `j(5 τ) = -5 · 29³ / 2⁵` differ by an element of `Γ₀(5)`. -/
theorem period_unique {τ τ' : ℂ} (h : 0 < τ.im) (h' : 0 < τ'.im) (hj : jInv τ = -25 / 2)
    (hj' : jInv τ' = -25 / 2) (h5 : jInv (5 * τ) = -5 * 29 ^ 3 / 2 ^ 5)
    (h5' : jInv (5 * τ') = -5 * 29 ^ 3 / 2 ^ 5) :
    ∃ a b c d : ℤ, a * d - 5 * b * c = 1 ∧ τ * (5 * c * τ' + d) = a * τ' + b := by
  obtain ⟨a, b, c, d, hdet, ⟨c', rfl⟩, he⟩ := exists_gamma0_of_jInv_eq (N := 5) (by norm_num) h h'
    (hj.trans hj'.symm) (by exact_mod_cast h5.trans h5'.symm) fun x y z hq => by
      obtain ⟨h1, h2, h3⟩ := no_quadratic h' hj' z y x (by linear_combination hq)
      exact ⟨h3, h2, h1⟩
  refine ⟨a, b, c', d, ?_, ?_⟩
  · push_cast at hdet; linear_combination hdet
  · push_cast at he; exact he

end MathlibExt.BringPeriodUnique
