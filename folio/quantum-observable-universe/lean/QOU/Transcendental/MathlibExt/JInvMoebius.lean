/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringHalfPlane
import QOU.Transcendental.MathlibExt.BringPeriodStabilizer
import QOU.Transcendental.MathlibExt.BringPeriodUnique
import QOU.Transcendental.MathlibExt.EllipticUniformization.JInvOfRange

/-!
# The modular invariant is invariant under `SL₂(ℤ)`

Archimedean step: T2 `jInv_moebius`
-/

set_option autoImplicit false

open Complex (I)

open scoped ComplexOrder

open SiegelUpperHalfSpace BringPolarizationForm BringSiegelFixedLine BringLineStabilizer

open MathlibExt.SingularModuli (jInv)

open MathlibExt.ModularInvariantOrbits

namespace MathlibExt.BringPeriodStabilizer

/-- **The modular invariant is invariant under `SL₂(ℤ)`.** -/
theorem jInv_moebius {τ τ' : ℂ} (h : 0 < τ.im) (h' : 0 < τ'.im) {a b c d : ℤ}
    (hdet : a * d - b * c = 1) (e : τ' * (c * τ + d) = a * τ + b) : jInv τ' = jInv τ := by
  have hd : (a : ℂ) * d - b * c = 1 := by exact_mod_cast hdet
  have hβ : (c * τ + d : ℂ) ≠ 0 := fun h0 => by
    rw [h0, mul_zero] at e
    have h1 : τ = 0 := by linear_combination -d * e - b * h0 - τ * hd
    rw [h1] at h
    exact lt_irrefl _ h
  rw [eq_div_of_mul_eq hβ e] at h' ⊢
  refine jInv_eq_of_range h one_ne_zero hβ h' fun z => ?_
  constructor
  · rintro ⟨v, rfl⟩
    refine ⟨v 0 * d - v 1 * c, v 1 * a - v 0 * b, ?_⟩
    show 1 * (v 0 * τ + v 1 : ℂ) = _
    push_cast
    linear_combination (-(v 0 * τ + v 1 : ℂ)) * hd
  · rintro ⟨m, n, rfl⟩
    refine ⟨![m * a + n * c, m * b + n * d], ?_⟩
    show 1 * (((![m * a + n * c, m * b + n * d] : Fin 2 → ℤ) 0 : ℂ) * τ +
      ((![m * a + n * c, m * b + n * d] : Fin 2 → ℤ) 1 : ℂ)) = _
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one]
    push_cast
    ring

end MathlibExt.BringPeriodStabilizer
