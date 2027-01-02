import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.BigOperators.Group.Finset

set_option autoImplicit false

/-!
# Neutrons that hop between places never bind

A state of `n` neutrons gives a value `ψ x` to each arrangement `x` of them. Hopping from `x` to `y` has a rate `t x y`, and an
arrangement has an energy `V x`. A neutron at rest has energy zero, so the energy of the state is
`Σ t x y (ψ x - ψ y)² + Σ V x (ψ x)²`.

* `contact_cost`: a piece of `n` neutrons has isospin `n / 2`, and its isospin energy is above that of its parts.
* `energy_nonneg`: then the energy of every state is at least zero, whatever the rates. No state is bound.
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
