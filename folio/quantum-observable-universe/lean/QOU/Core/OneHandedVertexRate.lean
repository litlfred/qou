import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination

/-!
# One-handed vertex rate: KMS ratio and the rate/Q-factor identification (Conditional)

Over a generic commutative ring `R` with `q * qi = 1`, `o * (q^2+1) = q^2-1`:
* `(1+o) = q^2 * (1-o)` (the KMS ratio `F/E = q^2` for the Gibbs flow `Ad K`).
No measured values appear.

`OneHandedVertexRate` is a Conditional class with NO instance: it asserts that the
handed factor on a decay rate is `(1+o)^(-k)` for `k` vertices. Scope (a); never derived.
-/
namespace QOU.Core.OneHandedVertex
variable {R : Type*} [CommRing R]

theorem kms_ratio {q o : R} (ho : o * (q ^ 2 + 1) = q ^ 2 - 1) :
    1 + o = q ^ 2 * (1 - o) := by
  linear_combination ho

/-- Conditional: the handed factor `h` on the rate of a process with `legs` vertices
is `(1+o)^legs * h = 1` (i.e. `h = (1+o)^(-legs)`). No instance. -/
class OneHandedVertexRate (o : R) (legs : ℕ) (h : R) : Prop where
  rate_factor : (1 + o) ^ legs * h = 1

end QOU.Core.OneHandedVertex

namespace QOU.Core.OneHandedVertex
variable {R : Type*} [CommRing R]

/-- Markov (pivotal) uniqueness: for the two-dimensional braid matrix with
`Ř(e₁⊗e₂) = e₂⊗e₁`, `Ř(e₂⊗e₁) = e₁⊗e₂ + (q - qi) e₂⊗e₁`, `Ř(eᵢ⊗eᵢ) = q eᵢ⊗eᵢ`,
the partial trace `Tr₂[(1⊗D)Ř]` with `D = diag(a,b)` is scalar exactly when
`a * q = b * q + a * (q - qi)`, and then `a = q² b`. So the weight is forced up to a
scalar to the Gibbs ratio, and the uniform weight `a = b` is excluded unless `q² = 1`.
Scope (a): algebraic; no instance, no measured value. -/
theorem markov_weight_ratio {q qi a b : R} (hq : q * qi = 1)
    (hs : a * q = b * q + a * (q - qi)) : a = q ^ 2 * b := by
  linear_combination q * hs - a * hq

theorem uniform_not_markov {q qi b : R} (hq : q * qi = 1)
    (hs : b * q = b * q + b * (q - qi)) : b * (q ^ 2 - 1) = 0 := by
  have := markov_weight_ratio hq hs
  linear_combination (-1) * this

end QOU.Core.OneHandedVertex
