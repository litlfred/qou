import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The algebra under Gauss's multiplication formula, over a generic commutative ring

The algebraic part of `QOU.Transcendental.Zeta.GammaMultiplication`. No value of `Γ`, `π`
or `sin` is involved: `Γ` is any function `R → R`; the recursion `Γ (t + 1) = t * Γ t` is a hypothesis at the one point used, and the
reflection and sine-product inputs are hypotheses. The archimedean file instantiates them at
`Real.Gamma`, `π` and `Real.sin`, where each hypothesis is one classical fact (the Gamma
recursion, Euler reflection, the modulus of `∏ (1 − ζ^k)`).

* `translate_prod` : the shift `x ↦ x + 1` on the product `∏_{k<n} Γ(e (x + k))`, `e = 1/n`,
  multiplies it by `e x`; written without division, as an identity cleared of `Γ (e x)`.
* `prod_mul_reflect` : pairing `k` with `m − 1 − k` in a product.
* `reflection_prod_sq` : from the reflection relation `g k * g (m−1−k) * s k = p` and the sine
  product `2^m ∏ s = n`, the identity `n (∏ g)² = (2p)^m`.
-/

set_option autoImplicit false

namespace QOU.Core.GammaMultiplicationAlgebra

open Finset

variable {R : Type*} [CommRing R]

/-- Shifting `x` by one in `∏_{k<n} Γ(e (x + k))`, with `n e = 1` and the recursion `Γ(t+1) = t Γ(t)` at `t = e x`,
multiplies the product by `e x`; stated with `Γ (e x)` on both sides so no division is used. -/
theorem translate_prod (Γ : R → R) (e x : R) (n : ℕ) (hn : (n : R) * e = 1)
    (hΓ : Γ (e * x + 1) = e * x * Γ (e * x)) :
    Γ (e * x) * ∏ k ∈ range n, Γ (e * (x + 1 + k)) =
      e * x * Γ (e * x) * ∏ k ∈ range n, Γ (e * (x + k)) := by
  set f : ℕ → R := fun k => Γ (e * (x + k)) with hf
  have h1 := prod_range_succ' f n
  have h2 := prod_range_succ f n
  have hfn : f n = e * x * Γ (e * x) := by
    simp only [hf]
    have : e * (x + n) = e * x + 1 := by linear_combination hn
    rw [this, hΓ]
  have hf0 : f 0 = Γ (e * x) := by simp [hf]
  have hg : ∏ k ∈ range n, f (k + 1) = ∏ k ∈ range n, Γ (e * (x + 1 + k)) :=
    prod_congr rfl fun k _ => by simp only [hf]; push_cast; ring_nf
  rw [h2, hfn] at h1
  rw [hg, hf0] at h1
  linear_combination h1.symm

/-- A product over `range m` equals the product of its reflection `k ↦ m − 1 − k`. -/
theorem prod_mul_reflect (g : ℕ → R) (m : ℕ) :
    (∏ k ∈ range m, g k) * (∏ k ∈ range m, g k) =
      ∏ k ∈ range m, (g k * g (m - 1 - k)) := by
  rw [prod_mul_distrib, ← prod_range_reflect g m]

/-- From the reflection relation and the sine product: `n (∏ g)² = (2p)^m`. -/
theorem reflection_prod_sq (g s : ℕ → R) (p : R) (m n : ℕ)
    (hrefl : ∀ k ∈ range m, g k * g (m - 1 - k) * s k = p)
    (hsin : 2 ^ m * ∏ k ∈ range m, s k = n) :
    (n : R) * ((∏ k ∈ range m, g k) * (∏ k ∈ range m, g k)) = (2 * p) ^ m := by
  have h1 : (∏ k ∈ range m, (g k * g (m - 1 - k))) * ∏ k ∈ range m, s k = p ^ m := by
    rw [← prod_mul_distrib, prod_congr rfl hrefl, prod_const, card_range]
  rw [← hsin, prod_mul_reflect, mul_pow]
  linear_combination (2 : R) ^ m * h1

end QOU.Core.GammaMultiplicationAlgebra
