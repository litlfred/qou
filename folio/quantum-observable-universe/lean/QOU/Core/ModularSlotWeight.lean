import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import QOU.Core.OneHandedVertexRate
import Mathlib.Tactic.Ring

/-!
# The modular eigenvalue of one winding: weight relations (ring-first, no instance)

Over a generic commutative ring with `q * qi = 1`. A Gibbs density on the two-dimensional fibre
has weights `a` on `e₁` and `b` on `e₂`. The winding unit `W = E₂₁` sends `e₁` to `e₂`. The modular
map `x ↦ D x D⁻¹` multiplies `W` by `b / a`; written without an inverse, `W` is a modular eigenvector
with eigenvalue `λ` exactly when `b = λ a`. The KMS functional `ω(x) = tr(D x)` gives
`ω(W W*) = b` and `ω(W* W) = a`, so the KMS relation `ω(W W*) = λ ω(W* W)` is the same equation.

* `markov_forces_modular_eigen`: the Markov condition (scalar partial trace) forces `b = qi² a`,
  eigenvalue `q⁻²`.
* `winding_pow`: after `n` windings, `bⁿ = (qi²)ⁿ aⁿ`.
* `quantumK_modular` (option B): `K = diag(q, qi)` has the same eigenvalue, `K F K⁻¹ = q⁻² F`.

The matrix statements are in `QOU.Transcendental.Realisation.ModularSlotRealisation`. No measured
value enters.
-/

namespace QOU.Core.ModularSlotWeight

variable {R : Type*} [CommRing R]

/-- **Modular eigenvalue from the Gibbs ratio.** If `a = q² b` then `b = qi² a`. -/
theorem modular_eigen {q qi a b : R} (hq : q * qi = 1) (hab : a = q ^ 2 * b) :
    b = qi ^ 2 * a := by
  rw [hab]; linear_combination (-(b * (q * qi + 1))) * hq

/-- **The Markov (pivotal) condition forces the modular eigenvalue `q⁻²`.** -/
theorem markov_forces_modular_eigen {q qi a b : R} (hq : q * qi = 1)
    (hs : a * q = b * q + a * (q - qi)) : b = qi ^ 2 * a :=
  modular_eigen hq (QOU.Core.OneHandedVertex.markov_weight_ratio hq hs)

/-- **`n` windings.** -/
theorem winding_pow {q qi a b : R} (hq : q * qi = 1) (hab : a = q ^ 2 * b) (n : ℕ) :
    b ^ n = (qi ^ 2) ^ n * a ^ n := by
  rw [modular_eigen hq hab, mul_pow]

/-- **Option B, the quantum-group modular element** `K = diag(q, qi)`: `qi = qi² q`. -/
theorem quantumK_modular {q qi : R} (hq : q * qi = 1) : qi = qi ^ 2 * q :=
  modular_eigen hq (by linear_combination (-q) * hq)

/-- **The modular weight in q-integers.** If `(q - qi) N = qⁿ - qiⁿ` (so `N = [n]_q`), then
`1 - (qi²)ⁿ = (q - qi) qiⁿ N`. So `δ = (q − q⁻¹) Σₙ q⁻ⁿ [n]_q / n³`. -/
theorem one_sub_modular_pow {q qi N : R} (hq : q * qi = 1) (n : ℕ)
    (hN : (q - qi) * N = q ^ n - qi ^ n) : 1 - (qi ^ 2) ^ n = (q - qi) * qi ^ n * N := by
  have h1 : q ^ n * qi ^ n = 1 := by rw [← mul_pow, hq, one_pow]
  have h2 : (qi ^ 2) ^ n = qi ^ n * qi ^ n := by rw [← pow_mul, ← pow_add]; ring_nf
  rw [h2]
  linear_combination (-1) * h1 + (-qi ^ n) * hN

/-- **The q-oscillator coefficient is the Li₂^q coefficient.** With `λ = qi²` and `N = [n]_q`,
`qⁿ (1 - λⁿ) = (q - qi) N`, so `xⁿ / (n (1 - λⁿ)) = qⁿ xⁿ / ((q - qi) n [n]_q)`. -/
theorem modular_pow_eq_qInt {q qi N : R} (hq : q * qi = 1) (n : ℕ)
    (hN : (q - qi) * N = q ^ n - qi ^ n) : q ^ n * (1 - (qi ^ 2) ^ n) = (q - qi) * N := by
  have h1 : q ^ n * qi ^ n = 1 := by rw [← mul_pow, hq, one_pow]
  rw [one_sub_modular_pow hq n hN]
  linear_combination ((q - qi) * N) * h1

end QOU.Core.ModularSlotWeight
