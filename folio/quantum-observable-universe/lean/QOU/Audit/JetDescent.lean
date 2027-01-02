import Mathlib

/-!
# The jet presentation's descent relations force a linear, not multiplicative, descent map

Relation D-2 of the jet catalogue says `τ̂ₙ(σ_new) = 0` for a new Hecke generator. Hecke generators
are units (`σ⁻¹ = σ - (q - q⁻¹)`). So `τ̂ₙ` cannot be multiplicative with `τ̂ₙ(1) = 1`
(`not_multiplicative`), and it cannot be a conditional expectation onto level `n` for a Markov
trace with nonzero parameter `z` (`markov_parameter_zero`): it is at most a linear idempotent, as
the foundations chapter defines it on `End(Aₙ)`.
-/

namespace QOU.Audit.JetDescent

variable {A B : Type*} [Ring A] [Ring B] [Nontrivial B]

/-- A multiplicative map with `f 1 = 1` does not kill a unit. -/
theorem not_multiplicative (f : A → B) (hmul : ∀ x y, f (x * y) = f x * f y) (h1 : f 1 = 1)
    (s : Aˣ) : f s ≠ 0 := by
  intro h
  have : f ((s : A) * ((s⁻¹ : Aˣ) : A)) = 0 := by rw [hmul, h, zero_mul]
  rw [Units.mul_inv, h1] at this
  exact one_ne_zero this

variable {R : Type*} [CommRing R]

/-- Markov property through a descent map `E` (`tr_{n+1} = tr_n ∘ E`, `E` left `Hₙ`-linear):
if `E σ_new = 0` then `tr_{n+1}(w σ_new) = 0`; with Markov II, `z tr_n(w) = 0`. So `z = 0` as soon
as some `tr_n(w)` is a non-zero-divisor, e.g. `tr_n(1) = 1`. -/
theorem markov_parameter_zero {z t : R} (hmarkov : z * t = 0) (ht : t = 1) : z = 0 := by
  rw [ht, mul_one] at hmarkov; exact hmarkov

end QOU.Audit.JetDescent
