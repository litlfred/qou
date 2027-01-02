import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Field.Basic

/-!
# Stokes for charge strands on a closed surface of tetrahedra (abelian)

Phases live in an additive commutative group `G`; edge transports `u a b` with `u b a = −u a b`; the
turn of a face is `F a b c = u a b + u b c + u c a`.

* `closed_surface_turns`: the boundary of the ball made of the two tetrahedra `[0123]` and `[0124]`
  glued on `[012]` (the six faces `123, 023, 013, 124, 024, 014`) has oriented turn sum `0`. The same six
  faces bound the three tetrahedra after the 2-3 move.
* `tie_forces_balance`: suppose a rule sets every face turn equal to `κ` times an integer `p f`, the net
  number of charge strands piercing the face (a meeting exponent per piercing). Over a field with
  `κ ≠ 0`, the oriented piercing numbers of the closed surface then sum to `0`: strands must leave as many
  times as they enter. A charge enclosed with no strand leaving cannot be seen by such a rule.
No `sorry`.
-/

namespace QOU.BraidsAndKnots.ChargeStrandStokes

variable {G : Type*} [AddCommGroup G]

/-- Face turn from edge transports. -/
def turn (u : ℕ → ℕ → G) (a b c : ℕ) : G := u a b + u b c + u c a

theorem closed_surface_turns (u : ℕ → ℕ → G) (hu : ∀ a b, u b a = -u a b) :
    turn u 1 2 3 - turn u 0 2 3 + turn u 0 1 3 - turn u 1 2 4 + turn u 0 2 4 - turn u 0 1 4 = 0 := by
  simp only [turn, hu 2 1, hu 3 1, hu 3 2, hu 2 0, hu 1 0, hu 4 1, hu 4 2]
  abel

theorem tie_forces_balance {K : Type*} [Field K] (u : ℕ → ℕ → K) (hu : ∀ a b, u b a = -u a b)
    (κ : K) (hκ : κ ≠ 0) (p : ℕ → ℕ → ℕ → ℤ)
    (htie : ∀ a b c, turn u a b c = κ * (p a b c : K)) :
    ((p 1 2 3 - p 0 2 3 + p 0 1 3 - p 1 2 4 + p 0 2 4 - p 0 1 4 : ℤ) : K) = 0 := by
  have h := closed_surface_turns u hu
  simp only [htie] at h
  have : κ * (((p 1 2 3 - p 0 2 3 + p 0 1 3 - p 1 2 4 + p 0 2 4 - p 0 1 4 : ℤ) : K)) = 0 := by
    push_cast; linear_combination h
  exact (mul_eq_zero.mp this).resolve_left hκ

end QOU.BraidsAndKnots.ChargeStrandStokes
