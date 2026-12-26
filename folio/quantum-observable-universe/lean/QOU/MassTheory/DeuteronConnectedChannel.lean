import QOU.MassTheory.DeuteronConwaySkeinJet
import Mathlib.Tactic.Module

/-!
# What the counit-skein deuteron row assumes: the unbound pair contributes nothing

Bean `qou-w7yt`. `DeuteronCounitSkeinBinding` reads the deuteron from the channel word `σ³`
with `σ² = hσ + 1` and keeps the coefficient `1 + h²` of `σ`. This file says which assumption that is.

Let `f` be any additive functional on the algebra that respects scalars, a channel reading.

* `reading_pow`: `f (σⁿ⁺¹) = ∇ₙ f(1) + ∇ₙ₊₁ f(σ)`, with `∇` the Conway polynomials of the closures;
* `reading_cube_of_free`: if the unbound pair reads zero, `f(1) = 0`, and the single crossing reads
  one, `f(σ) = 1`, then `f(σ³) = 1 + h²`;
* `free_iff`: conversely, for `f(σ) = 1` and `h` a non-zero-divisor, `f(σ³) = 1 + h²` **only if**
  `f(1) = 0`.

So, given the scale and the word `σ³`, the row is equivalent to one statement: the binding is read by
a functional that is linear in the word and vanishes on the unbound pair. That statement is not
derived here. A normalised Markov trace has `f(1) ≠ 0` (`not_free_of_trace`), so the row is not the
full trace of the word. No measured value enters.
-/

set_option autoImplicit false

namespace QOU.MassTheory.DeuteronConnectedChannel

open QOU.MassTheory.DeuteronConwaySkeinJet

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A] {h : R} {s : A}

/-- Powers of the crossing: `σⁿ⁺¹ = ∇ₙ·1 + ∇ₙ₊₁·σ`. -/
theorem crossing_pow (hs : s * s = h • s + 1) (n : ℕ) :
    s ^ (n + 1) = conwayT2 h n • (1 : A) + conwayT2 h (n + 1) • s := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, hs, conwayT2_succ_succ]
    module

variable (f : A →+ R) (hf : ∀ (c : R) (x : A), f (c • x) = c * f x)

include hf in
theorem reading_pow (hs : s * s = h • s + 1) (n : ℕ) :
    f (s ^ (n + 1)) = conwayT2 h n * f 1 + conwayT2 h (n + 1) * f s := by
  rw [crossing_pow hs, map_add, hf, hf]

include hf in
theorem reading_cube (hs : s * s = h • s + 1) : f (s ^ 3) = h * f 1 + (1 + h ^ 2) * f s := by
  rw [reading_pow f hf hs 2, conwayT2_two, conwayT2_three]

include hf in
/-- The unbound pair reads zero: the value is `1 + h²`. -/
theorem reading_cube_of_free (hs : s * s = h • s + 1) (h0 : f 1 = 0) (h1 : f s = 1) :
    f (s ^ 3) = 1 + h ^ 2 := by
  rw [reading_cube f hf hs, h0, h1]; ring

include hf in
/-- **The row is equivalent to the unbound pair reading zero.** -/
theorem free_iff (hs : s * s = h • s + 1) (h1 : f s = 1) (hh : ∀ c : R, h * c = 0 → c = 0) :
    f (s ^ 3) = 1 + h ^ 2 ↔ f 1 = 0 := by
  refine ⟨fun e => hh _ ?_, fun h0 => reading_cube_of_free f hf hs h0 h1⟩
  rw [reading_cube f hf hs, h1] at e
  linear_combination e

include hf in
/-- A trace normalised by `f(1) = δ ≠ 0` against the single crossing does not give the row. -/
theorem not_free_of_trace (hs : s * s = h • s + 1) (h1 : f s = 1)
    (hh : ∀ c : R, h * c = 0 → c = 0) (hδ : f 1 ≠ 0) : f (s ^ 3) ≠ 1 + h ^ 2 :=
  fun e => hδ ((free_iff f hf hs h1 hh).1 e)

end QOU.MassTheory.DeuteronConnectedChannel
