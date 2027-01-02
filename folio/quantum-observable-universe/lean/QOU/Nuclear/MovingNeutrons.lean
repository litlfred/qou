import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.BigOperators.Group.Finset

set_option autoImplicit false

/-!
# Hopping does not bind neutrons when contacts never pay

A state of `n` neutrons gives a value `ψ x` to each list `x` of their positions, and exclusion makes `ψ` antisymmetric (not needed
here). Hopping from `x` to `y` has a rate; `t x y` is half of it, since the sum meets each hop in both directions. When a place is taken, the blocked hop adds its rate to `V x`. An arrangement has an energy `V x`. A neutron at rest has energy zero, so the energy of the state is
`Σ t x y (ψ x - ψ y)² + Σ V x (ψ x)²`.

* `contact_cost`: a piece of `n` neutrons has isospin `n / 2`, and its isospin energy is at least that of its parts. This is the premise R₀.
* `energy_nonneg`: if every `V x` is at least zero, which `contact_cost` gives for R₀, the energy of every state is at least
  zero, whatever the rates. That `V x` is the sum of the piece costs is not stated in Lean. With another contact energy, as for
  the four-state strand, the hypothesis fails.
-/

namespace QOU.Nuclear.MovingNeutrons

/-- Four times `T (T + 1) - 3 n / 4` at isospin `T = n / 2`: the energy of a piece of `n` neutrons above its parts. -/
def pieceCost (n : ℤ) : ℤ := n * (n + 2) - 3 * n

theorem contact_cost {n : ℤ} (h : 0 ≤ n) : 0 ≤ pieceCost n := by
  have e : pieceCost n = n * (n - 1) := by unfold pieceCost; ring
  rw [e]
  rcases h.eq_or_lt with h | h
  · simp [← h]
  · exact mul_nonneg h.le (by linarith)

variable {R ι : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The energy of a state, relative to the same neutrons at rest and apart. -/
def energy (s : Finset ι) (t : ι → ι → R) (V ψ : ι → R) : R :=
  (∑ x ∈ s, ∑ y ∈ s, t x y * (ψ x - ψ y) ^ 2) + ∑ x ∈ s, V x * ψ x ^ 2

/-- **Nothing is bound** when no arrangement has an energy below zero. -/
theorem energy_nonneg (s : Finset ι) (t : ι → ι → R) (V ψ : ι → R)
    (ht : ∀ x y, 0 ≤ t x y) (hV : ∀ x, 0 ≤ V x) : 0 ≤ energy s t V ψ :=
  add_nonneg
    (Finset.sum_nonneg fun x _ => Finset.sum_nonneg fun y _ => mul_nonneg (ht x y) (sq_nonneg _))
    (Finset.sum_nonneg fun x _ => mul_nonneg (hV x) (sq_nonneg _))

end QOU.Nuclear.MovingNeutrons
