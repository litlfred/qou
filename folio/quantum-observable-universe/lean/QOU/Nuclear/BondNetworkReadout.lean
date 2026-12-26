import Mathlib.Tactic
import Mathlib.Algebra.Order.Ring.Defs

/-!
# Readouts of a multiplicative trace

Networks form a commutative monoid under disjoint union, and the trace ratio `ρ` (bonded over free) is
multiplicative on it. A binding readout adds over separate networks and does not decrease when the ratio
gets smaller. Comparing powers of the ratios then compares multiples of the readouts, with no logarithm;
`BondNetworkReadoutUnique.lean` draws the conclusion that the readout is unique up to one unit.
-/

namespace QOU.Nuclear.BondNetwork

variable {M A B : Type*} [CommMonoid M]

/-- A readout that adds over separate networks takes powers to multiples. -/
theorem readout_pow [CommRing A] (L : M → A) (hadd : ∀ x y, L (x * y) = L x + L y) (z : M) (n : ℕ) :
    L (z ^ n) = n * L z := by
  have hone : L 1 = 0 := by simpa using hadd 1 1
  induction n with
  | zero => simp [hone]
  | succ n ih => rw [pow_succ, hadd, ih]; push_cast; ring

/-- **Comparing powers of the trace ratio compares multiples of the readout.** -/
theorem readout_compare [CommRing A] [LE A] [CommMonoid B] [LE B] (ρ : M →* B) (L : M → A)
    (hadd : ∀ x y, L (x * y) = L x + L y) (hmono : ∀ x y, ρ x ≤ ρ y → L y ≤ L x)
    {u v : M} {m n : ℕ} (h : ρ v ^ m ≤ ρ u ^ n) : (n : A) * L u ≤ m * L v := by
  have := hmono (v ^ m) (u ^ n) (by rwa [map_pow, map_pow])
  rwa [readout_pow L hadd, readout_pow L hadd] at this

/-- **The trace does not fix the unit.** Any nonnegative multiple of a readout is again a readout. -/
theorem readout_rescale [CommRing A] [PartialOrder A] [IsOrderedRing A] [CommMonoid B] [LE B]
    (ρ : M →* B) (L : M → A) (hadd : ∀ x y, L (x * y) = L x + L y)
    (hmono : ∀ x y, ρ x ≤ ρ y → L y ≤ L x) (c : A) (hc : 0 ≤ c) :
    (∀ x y, c * L (x * y) = c * L x + c * L y) ∧ ∀ x y, ρ x ≤ ρ y → c * L y ≤ c * L x :=
  ⟨fun x y => by rw [hadd, mul_add], fun x y h => mul_le_mul_of_nonneg_left (hmono x y h) hc⟩

end QOU.Nuclear.BondNetwork
