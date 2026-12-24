import QOU.Transcendental.MathlibExt.Tauberian.WindowSum
import Mathlib.Data.ZMod.Basic

/-!
# Primes in short windows

`primeWindow N δ y` is the set of the primes `p ≡ 1 mod N` with `|log p - y| < δ`.

Archimedean step: T2 `mem_primeWindow`
-/

set_option autoImplicit false

namespace Tauberian

open Real

variable (N : ℕ)

/-- The primes `p ≡ 1 mod N` with `|log p - y| < δ`. -/
noncomputable def primeWindow (δ y : ℝ) : Finset ℕ :=
  (Finset.range (⌊Real.exp (y + δ)⌋₊ + 1)).filter fun p : ℕ =>
    |Real.log p - y| < δ ∧ p.Prime ∧ (p : ZMod N) = 1

variable {N}

theorem mem_primeWindow {δ y : ℝ} {p : ℕ} :
    p ∈ primeWindow N δ y ↔ |Real.log p - y| < δ ∧ p.Prime ∧ (p : ZMod N) = 1 := by
  rw [primeWindow, Finset.mem_filter, and_iff_right_iff_imp]
  intro h
  have := (mem_window h.2.1.ne_zero).2 h.1
  exact (Finset.mem_filter.1 this).1

end Tauberian
