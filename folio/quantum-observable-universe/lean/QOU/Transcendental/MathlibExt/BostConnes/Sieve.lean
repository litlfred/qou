import QOU.Transcendental.MathlibExt.BostConnes.Periodic

/-!
# Sieving a scaling state by finitely many primes

`cop S` is the indicator of the integers divisible by no prime of `S`. If `h (p y) = ω_p h(y)` for the
primes of `S`, a functional that scales with exponent `β` satisfies
`F (h · cop S) = ∏_{p ∈ S} (1 - ω_p p^(-β)) F h` (`apply_mul_cop`); in particular a scaling state gives `cop S`
the value `∏ (1 - p^(-β))`.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per

variable {β : ℝ} {F : Per →ₗ[ℂ] ℂ}

theorem Scales.scalesBy (hF : Scales β F) : ScalesBy (fun n => (((n : ℝ) ^ (-β) : ℝ) : ℂ)) F := hF

/-- **The sieve identity**, from `ScalesBy.apply_mul_cop`. -/
theorem Scales.apply_mul_cop (hF : Scales β F) {h : Per} {ω : ℕ → ℂ} (S : Finset ℕ)
    (hS : ∀ p ∈ S, p.Prime) (hω : ∀ p ∈ S, dil p h = ω p • h) :
    F (h * cop S) = (∏ p ∈ S, (1 - ω p * ((p : ℝ) ^ (-β) : ℝ))) * F h :=
  hF.scalesBy.apply_mul_cop S hS hω

/-- A scaling state of the integers prime to `S`. -/
theorem Scales.apply_cop (hF : Scales β F) (h1 : F 1 = 1) (S : Finset ℕ) (hS : ∀ p ∈ S, p.Prime) :
    F (cop S) = ((∏ p ∈ S, (1 - (p : ℝ) ^ (-β)) : ℝ) : ℂ) := by
  have := hF.apply_mul_cop (h := 1) (ω := fun _ => 1) S hS fun p _ => by rw [one_smul, map_one]
  rw [one_mul, h1, mul_one] at this
  rw [this]
  push_cast
  simp

end BostConnes
