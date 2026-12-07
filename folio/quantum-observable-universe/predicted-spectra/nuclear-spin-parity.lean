import Mathlib.Data.Nat.Basic
import Mathlib.Algebra.Order.Group.Nat
import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring


/-!
# QOU.Archimedean.nuclear_spin_parity — Nuclear spin parity from A mod 2

The nuclear spin quantum number J is integral when A is even and
half-integral when A is odd.  This follows from each nucleon being
a spin-½ fermion (single-component knot) and the tensor product
decomposition of SU_q(2) representations.

LaTeX label: `prop:nuclear-spin-parity`

## References
- [leitner2026] §6/nuclear-spin-parity
-/

namespace QOU.Archimedean

/-- A nucleus has integer or half-integer spin determined by A mod 2. -/
-- Ref: [leitner2026] §6/nuclear-spin-parity
inductive SpinParity where
  | integer     -- J ∈ ℤ (bosonic nucleus)
  | halfInteger -- J ∈ ℤ + ½ (fermionic nucleus)
deriving DecidableEq, Repr

/-- The spin parity of a nucleus with mass number A. -/
-- Ref: [leitner2026] §6/nuclear-spin-parity
def nuclearSpinParity (A : ℕ) : SpinParity :=
  if A % 2 = 0 then SpinParity.integer else SpinParity.halfInteger

/-- Even A gives integer spin (bosonic). -/
-- Ref: [leitner2026] §6/nuclear-spin-parity
theorem nuclear_spin_parity_even {A : ℕ} (h : Even A) :
    nuclearSpinParity A = SpinParity.integer := by
  unfold nuclearSpinParity
  simp [Nat.even_iff.mp h]

/-- Odd A gives half-integer spin (fermionic). -/
-- Ref: [leitner2026] §6/nuclear-spin-parity
theorem nuclear_spin_parity_odd {A : ℕ} (h : Odd A) :
    nuclearSpinParity A = SpinParity.halfInteger := by
  unfold nuclearSpinParity
  simp [Nat.odd_iff.mp h]

/-- ¹⁴N has integer spin. -/
-- Ref: [leitner2026] §6/nuclear-spin-parity
example : nuclearSpinParity 14 = SpinParity.integer := by decide

/-- ³H has half-integer spin. -/
-- Ref: [leitner2026] §6/nuclear-spin-parity
example : nuclearSpinParity 3 = SpinParity.halfInteger := by decide

/-- ⁴He has integer spin. -/
-- Ref: [leitner2026] §6/nuclear-spin-parity
example : nuclearSpinParity 4 = SpinParity.integer := by decide

/-- Adding one nucleon (beta decay preserves A) preserves spin parity.
    Requires `1 ≤ n` (β⁻ decay consumes one neutron; with truncated
    `ℕ`-subtraction the statement is false at `n = 0`). -/
-- Ref: [leitner2026] §6/nuclear-spin-parity
theorem beta_decay_preserves_spin_parity (p n : ℕ) (hn : 1 ≤ n) :
    nuclearSpinParity (p + n) = nuclearSpinParity ((p + 1) + (n - 1)) := by
  have h : p + n = (p + 1) + (n - 1) := by omega
  rw [h]

open scoped BigOperators in
/-- **Weight parity of `V_{1/2}^{⊗A}`.** A weight of the `A`-fold tensor
    power of the spin-½ module is a sum of `A` terms `±½`; twice it is a sum
    `∑ εᵢ` of `A` signs.  That sum is even exactly when `A` is even.  Since
    every summand `V_J` has highest weight `J`, one of these weights, `2J` has
    the parity of `A`: `J ∈ ℤ ⟺ A` even, `J ∈ ℤ + ½ ⟺ A` odd. -/
theorem nuclear_spin_parity_weights (A : ℕ) (ε : Fin A → ℤ)
    (hε : ∀ i, ε i = 1 ∨ ε i = -1) :
    Even (∑ i, ε i) ↔ Even A := by
  have hev : Even (∑ i, (ε i - 1)) := by
    refine ⟨∑ i, (ε i - 1) / 2, ?_⟩
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rcases hε i with h | h <;> rw [h] <;> decide
  have hsum : ∑ i, ε i = ∑ i, (ε i - 1) + (A : ℤ) := by
    rw [Finset.sum_sub_distrib]; simp
  rw [hsum, Int.even_add, Int.even_coe_nat]
  exact ⟨fun h => h.mp hev, fun h => ⟨fun _ => h, fun _ => hev⟩⟩

/-- **Coupling one more nucleon flips the parity of `2J`.** The
    Clebsch–Gordan rule `V_{1/2} ⊗ V_J ≅ V_{J+1/2} ⊕ V_{J-1/2}` changes `2J`
    by `±1`. -/
theorem twoJ_coupling_parity (twoJ twoJ' : ℤ) (h : twoJ' = twoJ + 1 ∨ twoJ' = twoJ - 1) :
    Even twoJ' ↔ ¬ Even twoJ := by
  rcases h with rfl | rfl
  · exact Int.even_add_one
  · rw [Int.even_sub_one]

end QOU.Archimedean
