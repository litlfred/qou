/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.JInvMoebius

/-!
# The points with the two values of `j` are one orbit of `Γ₀(5)`

Archimedean step: T2 `gamma_iff`
-/

set_option autoImplicit false

open Complex (I)

open scoped ComplexOrder

open SiegelUpperHalfSpace BringPolarizationForm BringSiegelFixedLine BringLineStabilizer

open MathlibExt.SingularModuli (jInv)

open MathlibExt.ModularInvariantOrbits

namespace MathlibExt.BringPeriodStabilizer

/-- The points with the two values of `j` are one orbit of `Γ₀(5)`. -/
theorem gamma_iff {τ₀ τ : ℂ} (h0 : 0 < τ₀.im) (hj : jInv τ₀ = -5 * 29 ^ 3 / 2 ^ 5)
    (hj5 : jInv (5 * τ₀) = -25 / 2) (h : 0 < τ.im) :
    (∃ a b c d : ℤ, a * d - 5 * b * c = 1 ∧ τ * (5 * c * τ₀ + d) = a * τ₀ + b) ↔
      jInv τ = -5 * 29 ^ 3 / 2 ^ 5 ∧ jInv (5 * τ) = -25 / 2 := by
  constructor
  · rintro ⟨a, b, c, d, hdet, e⟩
    have im5 : ∀ {t : ℂ}, 0 < t.im → 0 < (5 * t).im := fun {t} ht => by simp; exact ht
    constructor
    · rw [← hj]
      exact jInv_moebius h0 h (a := a) (b := b) (c := 5 * c) (d := d) (by linear_combination hdet)
        (by push_cast; exact e)
    · rw [← hj5]
      exact jInv_moebius (im5 h0) (im5 h) (a := a) (b := 5 * b) (c := c) (d := d)
        (by linear_combination hdet) (by push_cast; linear_combination 5 * e)
  · rintro ⟨h1, h2⟩
    exact BringPeriodUnique.period_unique h h0 h1 hj h2 hj5

end MathlibExt.BringPeriodStabilizer
