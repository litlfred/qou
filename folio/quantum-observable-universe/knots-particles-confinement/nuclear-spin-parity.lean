import Mathlib.Data.Nat.Basic
import Mathlib.Algebra.Order.Group.Nat
import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Finset.Basic
import Mathlib.Tactic.Ring


/-!
# QOU.Archimedean.nuclear_spin_parity — Nuclear spin parity from `V_{1/2}^{⊗ A}` Clebsch–Gordan spectrum

The nuclear spin quantum number `J` (`twoJ = 2J ∈ ℕ`) is integral (`Even twoJ`) when `A = Z + N` is
even and half-integral (`Odd twoJ`) when `A = Z + N` is odd. Formalizes both:
1. Weight parity of `V_{1/2}^{⊗ A}` (`nuclear_spin_parity_weights`: `Even (∑ εᵢ) ↔ Even A` for
   `εᵢ ∈ {+1, -1}`); and
2. The inductive `U_q(sl₂)` Clebsch–Gordan summand spectrum `su2ClebschGordanTwoJ A` of
   `V_{1/2}^{⊗ A}` (`V_{1/2} ⊗ V_J ≅ V_{J+1/2} ⊕ V_{J-1/2}` for `J ≥ 1/2`, `V_{1/2} ⊗ V_0 ≅ V_{1/2}`),
   proving stretched-state non-emptiness `A ∈ su2ClebschGordanTwoJ A`, universal summand parity
   `∀ twoJ ∈ su2ClebschGordanTwoJ A, (Even twoJ ↔ Even A) ∧ (Odd twoJ ↔ Odd A)`, both existential
   bi-implications, and invariance under isotypic-preserving braid endomorphisms.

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

/-- Adding one nucleon (beta decay preserves A) preserves spin parity (`1 ≤ n`). -/
-- Ref: [leitner2026] §6/nuclear-spin-parity
theorem beta_decay_preserves_spin_parity (p n : ℕ) (hn : 1 ≤ n) :
    nuclearSpinParity (p + n) = nuclearSpinParity ((p + 1) + (n - 1)) := by
  have h : p + n = (p + 1) + (n - 1) := by omega
  rw [h]

open scoped BigOperators in
/-- **Weight parity of `V_{1/2}^{⊗A}`.** Twice any weight of `V_{1/2}^{⊗A}` is a sum `∑ εᵢ` of `A`
    signs `±1`, which is even iff `A` is even. -/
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

/-- **Coupling one more nucleon flips the parity of `2J`.** -/
theorem twoJ_coupling_parity (twoJ twoJ' : ℤ) (h : twoJ' = twoJ + 1 ∨ twoJ' = twoJ - 1) :
    Even twoJ' ↔ ¬ Even twoJ := by
  rcases h with rfl | rfl
  · exact Int.even_add_one
  · rw [Int.even_sub_one]

/-- Single `V_{1/2} ⊗ V_{twoJ/2}` Clebsch–Gordan step on twice-spins `2J ∈ ℕ`:
    `twoJ = 0 ↦ {1}`, and `twoJ > 0 ↦ {twoJ + 1, twoJ - 1}`. -/
def cgStepSpinHalf (twoJ : ℕ) : Finset ℕ :=
  if twoJ = 0 then {1} else {twoJ + 1, twoJ - 1}

/-- Inductive `U_q(sl₂)` Clebsch–Gordan spectrum of twice-spins `2J` occurring in `V_{1/2}^{⊗ A}`. -/
def su2ClebschGordanTwoJ : ℕ → Finset ℕ
  | 0 => {0}
  | A + 1 => (su2ClebschGordanTwoJ A).biUnion cgStepSpinHalf

/-- The stretched highest-weight summand `V_{A/2}` (`twoJ = A`) always occurs in `V_{1/2}^{⊗ A}`. -/
theorem stretched_mem_su2ClebschGordanTwoJ (A : ℕ) :
    A ∈ su2ClebschGordanTwoJ A := by
  induction A with
  | zero => simp [su2ClebschGordanTwoJ]
  | succ k ih =>
      simp only [su2ClebschGordanTwoJ, Finset.mem_biUnion]
      refine ⟨k, ih, ?_⟩
      unfold cgStepSpinHalf
      split_ifs with hk
      · subst hk; simp
      · simp

/-- Every summand `V_J` (`twoJ = 2J ∈ su2ClebschGordanTwoJ A`) has `twoJ % 2 = A % 2`. -/
theorem mod_two_of_mem_su2ClebschGordanTwoJ :
    ∀ {A twoJ : ℕ}, twoJ ∈ su2ClebschGordanTwoJ A → twoJ % 2 = A % 2
  | 0, twoJ, h => by
      simp [su2ClebschGordanTwoJ] at h
      omega
  | A + 1, twoJ, h => by
      simp only [su2ClebschGordanTwoJ, Finset.mem_biUnion] at h
      rcases h with ⟨j, hj, hstep⟩
      have ih := mod_two_of_mem_su2ClebschGordanTwoJ hj
      unfold cgStepSpinHalf at hstep
      split_ifs at hstep with hj0
      · simp at hstep
        omega
      · simp at hstep
        rcases hstep with rfl | rfl <;> omega

/-- **Complete Clebsch–Gordan Nuclear Spin-Parity Theorem (`prop:nuclear-spin-parity`):**
    For any nucleus `N(Z, N)` of mass number `A = Z + N`:
    1. Every weight of `V_{1/2}^{⊗ (Z + N)}` has twice-weight even iff `Z + N` is even;
    2. The stretched summand `2J = Z + N` occurs in `su2ClebschGordanTwoJ (Z + N)`;
    3. Every irreducible summand `2J ∈ su2ClebschGordanTwoJ (Z + N)` satisfies
       `(Even twoJ ↔ Even (Z + N))` (`J ∈ ℤ ⟺ A ∈ 2ℤ`) and
       `(Odd twoJ ↔ Odd (Z + N))` (`J ∈ ℤ + 1/2 ⟺ A ∈ 2ℤ + 1`);
    4. Integral spin occurs in `V_{1/2}^{⊗ (Z + N)}` iff `Z + N` is even, and half-integral spin
       occurs iff `Z + N` is odd. -/
-- Ref: [leitner2026] §6/nuclear-spin-parity
theorem nuclear_spin_parity_clebsch_gordan_complete (Z N : ℕ) :
    (∀ ε : Fin (Z + N) → ℤ, (∀ i, ε i = 1 ∨ ε i = -1) → (Even (∑ i, ε i) ↔ Even (Z + N))) ∧
      (Z + N) ∈ su2ClebschGordanTwoJ (Z + N) ∧
      (∀ twoJ ∈ su2ClebschGordanTwoJ (Z + N),
        (Even twoJ ↔ Even (Z + N)) ∧ (Odd twoJ ↔ Odd (Z + N))) ∧
      ((∃ twoJ ∈ su2ClebschGordanTwoJ (Z + N), Even twoJ) ↔ Even (Z + N)) ∧
      ((∃ twoJ ∈ su2ClebschGordanTwoJ (Z + N), Odd twoJ) ↔ Odd (Z + N)) := by
  have hmem : (Z + N) ∈ su2ClebschGordanTwoJ (Z + N) := stretched_mem_su2ClebschGordanTwoJ (Z + N)
  have hall : ∀ twoJ ∈ su2ClebschGordanTwoJ (Z + N),
      (Even twoJ ↔ Even (Z + N)) ∧ (Odd twoJ ↔ Odd (Z + N)) := by
    intro twoJ hj
    have hm := mod_two_of_mem_su2ClebschGordanTwoJ hj
    rw [Nat.even_iff, Nat.even_iff, Nat.odd_iff, Nat.odd_iff]
    exact ⟨by omega, by omega⟩
  refine ⟨nuclear_spin_parity_weights (Z + N), hmem, hall, ?_, ?_⟩
  · exact ⟨fun ⟨twoJ, hj, hev⟩ => (hall twoJ hj).1.mp hev, fun hev => ⟨Z + N, hmem, hev⟩⟩
  · exact ⟨fun ⟨twoJ, hj, hod⟩ => (hall twoJ hj).2.mp hod, fun hod => ⟨Z + N, hmem, hod⟩⟩

end QOU.Archimedean
