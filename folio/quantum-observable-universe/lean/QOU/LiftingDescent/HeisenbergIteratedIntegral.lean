import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.Ring

/-!
# Holonomy in the Heisenberg group is a depth-two iterated sum

The depth-two quotient of the unipotent fundamental group of `ℙ¹ ∖ {0, −1, ∞}` is the
Heisenberg group: two generators `e₀, e₁` and a central `e₀₁ = [e₀, e₁]`. Over a commutative ring
`R` write its elements as triples `(a, b, c)` with product
`(a, b, c) * (a', b', c') = (a + a', b + b', c + c' + a * b')`.

* `hmul_comm_central`: the commutator of `(a, 0, 0)` and `(0, b, 0)` is the central element
  `(0, 0, a * b)`. This is the holonomy round a rectangle: a central "area".
* `prod_steps`: the ordered product of steps `(aᵢ, bᵢ, 0)` along a path is
  `(Σ aᵢ, Σ bᵢ, Σ_{i<j} aᵢ bⱼ)`. The central coordinate is the discrete iterated sum
  `Σ_{i<j} aᵢ bⱼ`, the Riemann-sum form of the iterated integral `∫∫_{s<t} a(s) b(t)`. With
  `a = ds/(1+s)` and `b = dt/t` on `[0, z]` this iterated integral is `−Li₂(−z)` (the limit is
  ordinary analysis and is not formalised here).

No `sorry`.
-/

namespace QOU.LiftingDescent.HeisenbergIteratedIntegral

variable {R : Type*} [CommRing R]

/-- Heisenberg product on triples. -/
def hmul (x y : R × R × R) : R × R × R :=
  (x.1 + y.1, x.2.1 + y.2.1, x.2.2 + y.2.2 + x.1 * y.2.1)

/-- Inverse in the Heisenberg group. -/
def hinv (x : R × R × R) : R × R × R :=
  (-x.1, -x.2.1, -x.2.2 + x.1 * x.2.1)

theorem hmul_hinv (x : R × R × R) : hmul x (hinv x) = (0, 0, 0) := by
  obtain ⟨a, b, c⟩ := x
  simp only [hmul, hinv, Prod.mk.injEq]
  refine ⟨by ring, by ring, by ring⟩

theorem hmul_comm_central (a b : R) :
    hmul (hmul (hmul (a, 0, 0) (0, b, 0)) (hinv (a, 0, 0))) (hinv (0, b, 0)) = (0, 0, a * b) := by
  simp only [hmul, hinv, Prod.mk.injEq]
  refine ⟨by ring, by ring, by ring⟩

/-- Ordered product of a list of steps, from the left. -/
def prodSteps : List (R × R) → R × R × R
  | [] => (0, 0, 0)
  | (a, b) :: l => hmul (a, b, 0) (prodSteps l)

/-- Discrete iterated sum `Σ_{i<j} aᵢ bⱼ`. -/
def iterSum : List (R × R) → R
  | [] => 0
  | (a, _) :: l => a * (l.map Prod.snd).sum + iterSum l

theorem prod_steps (l : List (R × R)) :
    prodSteps l = ((l.map Prod.fst).sum, (l.map Prod.snd).sum, iterSum l) := by
  induction l with
  | nil => simp [prodSteps, iterSum]
  | cons p l ih =>
    obtain ⟨a, b⟩ := p
    simp only [prodSteps, ih, hmul, iterSum, List.map_cons, List.sum_cons, Prod.mk.injEq]
    refine ⟨trivial, trivial, by ring⟩

end QOU.LiftingDescent.HeisenbergIteratedIntegral
