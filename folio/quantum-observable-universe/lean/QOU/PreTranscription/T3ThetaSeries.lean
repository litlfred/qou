import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.Ring.Nat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Push

/-!
# Stage `T3`: the exponent calculus of `θ = exp(ħ C)` for `sl₂`, jets by binomials
(candidate, scope (a), nothing wired; no `sorry`; ring-first: no division, no factorial inverse)

With `K(a) = a(a+2)` the doubled Casimir value (`T3Sl2Casimir.verma_casimir`), the twist is
`θ_a = exp(ħ K(a)/2)`.  Its jets of every order are the powers of the exponent divided by
`n!`; to stay over a commutative ring we state them without the division, as the binomial
identity that the exponential's multiplicativity `exp(x+y) = exp(x) exp(y)` encodes:

* `K_add` — `K(a+b) = K(a) + K(b) + 2ab`;
* `jet_add` — for every `n`, `K(a+b)^n = Σ_k (2ab)^k (K a + K b)^{n-k} C(n,k)`;
* `jet_one/two/three` — the orders 1, 2, 3 written out; order 1 is the spin–spin value
  `Ω = ab` (twice it, `2ab`, with the doubled Casimir; `T3Sl2Casimir.omega_highest`).
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T3ThetaSeries

open Finset

/-- The doubled Casimir value of the weight `a`. -/
def K (a : ℕ) : ℕ := a * (a + 2)

theorem K_add (a b : ℕ) : K (a + b) = K a + K b + 2 * (a * b) := by
  unfold K; ring

/-- Every order at once: the jet identity of `exp(x + y) = exp(x) exp(y)`, division free. -/
theorem jet_add (R : Type*) [CommRing R] (a b n : ℕ) :
    ((K (a + b) : ℕ) : R) ^ n
      = ∑ k ∈ range (n + 1), ((2 * (a * b) : ℕ) : R) ^ k * ((K a + K b : ℕ) : R) ^ (n - k)
          * (n.choose k : R) := by
  have h : ((K (a + b) : ℕ) : R) = ((K a + K b : ℕ) : R) + ((2 * (a * b) : ℕ) : R) := by
    rw [K_add]; push_cast; ring
  rw [h, add_comm, add_pow]

theorem jet_one (R : Type*) [CommRing R] (a b : ℕ) :
    ((K (a + b) : ℕ) : R) = ((K a : ℕ) : R) + ((K b : ℕ) : R) + 2 * ((a * b : ℕ) : R) := by
  rw [K_add]; push_cast; ring

theorem jet_two (R : Type*) [CommRing R] (a b : ℕ) :
    ((K (a + b) : ℕ) : R) ^ 2
      = (((K a : ℕ) : R) + ((K b : ℕ) : R)) ^ 2
        + 2 * (((K a : ℕ) : R) + ((K b : ℕ) : R)) * (2 * ((a * b : ℕ) : R))
        + (2 * ((a * b : ℕ) : R)) ^ 2 := by
  rw [K_add]; push_cast; ring

theorem jet_three (R : Type*) [CommRing R] (a b : ℕ) :
    ((K (a + b) : ℕ) : R) ^ 3
      = (((K a : ℕ) : R) + ((K b : ℕ) : R)) ^ 3
        + 3 * (((K a : ℕ) : R) + ((K b : ℕ) : R)) ^ 2 * (2 * ((a * b : ℕ) : R))
        + 3 * (((K a : ℕ) : R) + ((K b : ℕ) : R)) * (2 * ((a * b : ℕ) : R)) ^ 2
        + (2 * ((a * b : ℕ) : R)) ^ 3 := by
  rw [K_add]; push_cast; ring

end QOU.PreTranscription.T3ThetaSeries
