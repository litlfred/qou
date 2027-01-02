import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# One charge on a row of strands

In the symmetric state of `n` like strands with one charge, the charge is on the strand `i` with the weight
`q^(n+1-2i) / [n]`. Write `N = [n]`, `M = [n+1]`, `b = q^(n-1)`, `c = q^(-n)`, so that `M = q N + c` and `b q c = 1`.

* `conditional`: for `n+1` strands the weight of an old strand is its weight for `n` strands times the weight of
  "not on the added strand".
* `first_loses`: the first strand loses `1/(q [n][n+1])` when a strand is added.
* `first_passes`: this is its weight times the weight of the added strand.
* `same_mixture`: two copies of a chain in one. Neighbouring links must have the same mixture of the copies.
-/

namespace QOU.Electromagnetism.ChargeOnStrands

variable {R : Type*} [CommRing R]

/-- `x / N` is the weight of an old strand, `q x / M` its weight after a strand is added. -/
theorem conditional (q c N M u v x : R) (hN : N * u = 1) (hv : M * v = 1) (hM : M = q * N + c) :
    q * x * v = x * u * (1 - c * v) := by
  linear_combination (-(q * x * v)) * hN + x * u * hv - x * u * v * hM

theorem first_loses (q q' b c N M u v : R) (hN : N * u = 1) (hv : M * v = 1) (hM : M = q * N + c)
    (hb : b * c = q') : b * u - q * b * v = q' * (u * v) := by
  linear_combination q * b * v * hN - b * u * hv + b * u * v * hM + u * v * hb

theorem first_passes (q' b c u v : R) (hb : b * c = q') : (b * u) * (c * v) = q' * (u * v) := by
  linear_combination u * v * hb

/-- If a crossing takes the state `(a₁ d₁, b₁ d₁)` of one link to a multiple `m` of the neighbour's `(a₀ d₀, b₀ d₀)`,
where it acts by the same unit `k` in both copies, then `a₁ b₀ = a₀ b₁`. -/
theorem same_mixture (a₀ b₀ a₁ b₁ k k' m : R) (hk : k * k' = 1) (ha : k * a₁ = m * a₀) (hb : k * b₁ = m * b₀) :
    a₁ * b₀ = a₀ * b₁ := by
  linear_combination k' * b₀ * ha - k' * a₀ * hb + (a₀ * b₁ - a₁ * b₀) * hk

end QOU.Electromagnetism.ChargeOnStrands
