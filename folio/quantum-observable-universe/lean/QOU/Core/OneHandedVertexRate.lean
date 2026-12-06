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
