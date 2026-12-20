import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.Defs

/-!
# Bond length as the quantum pressure of the Reeb dilation lattice (conjecture class)

Issue #13793, preregistration `docs/audits/diatomic/2026-12-12-causal-distance-preregistration.md`.
Everything is over a generic commutative ring `R` with `q * qi = 1` (no division, ring-first).
No measured value enters.

* **Proved.** Take the amplitude `a x = q ^ x` on the integer Reeb lattice (one dilation step
  per unit). Its second difference divided by itself is `q + qi - 2`, which is
  `q * (1 - qi)^2` (the bulk quantum pressure of `QOU.FluidDynamics.QuantumPressureStability`,
  up to sign). It is `0` at `q = 1`.
* **Conjecture (class `BondLengthIsPressure`).** The bond length of a single bond between two
  first-shell atoms, in units of a unit length `ℓ` carried as data, is that pressure, and a
  general bond length factorises through a shell-depth profile and a bond-order profile.
  The class carries the factorisation as hypotheses; downstream results (ratio laws, vanishing at
  `q = 1`) are derived from it, not assumed. No instance is given: the class is open.
  Units (2026-12-12, `docs/audits/diatomic/UNITS.md`): the tested rule scored H2 with `ℓ = ħc/E_h = λ_C/α²`,
  not with the Compton length `λ_C`; no theorem here depends on which.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.BondLengthFromPressure

variable {R : Type*} [CommRing R]

/-- Reeb-lattice amplitude `x ↦ q^x`. -/
def reebAmp (q : R) (x : ℕ) : R := q ^ x

/-- Second difference of the Reeb amplitude at site `x + 1`, divided by the amplitude there
(division-free: the amplitude is a unit, `qi` is its inverse's base). -/
def reebPressure (q qi : R) (x : ℕ) : R :=
  (reebAmp q (x + 2) + reebAmp q x - 2 * reebAmp q (x + 1)) * qi ^ (x + 1)

/-- The pressure of the dilation amplitude is `q + qi - 2` at every site. -/
theorem reebPressure_eq (q qi : R) (h : q * qi = 1) (x : ℕ) :
    reebPressure q qi x = q + qi - 2 := by
  unfold reebPressure reebAmp
  have hx : q ^ (x + 1) * qi ^ (x + 1) = 1 := by rw [← mul_pow, h, one_pow]
  have h1 : q ^ x * qi ^ (x + 1) = qi := by
    calc q ^ x * qi ^ (x + 1) = (q ^ x * qi ^ x) * qi := by ring
      _ = qi := by rw [← mul_pow, h, one_pow, one_mul]
  calc (q ^ (x + 2) + q ^ x - 2 * q ^ (x + 1)) * qi ^ (x + 1)
      = q * (q ^ (x + 1) * qi ^ (x + 1)) + q ^ x * qi ^ (x + 1)
        - 2 * (q ^ (x + 1) * qi ^ (x + 1)) := by ring
    _ = q + qi - 2 := by rw [hx, h1]; ring

/-- The pressure is `q * (1 - qi)^2`, i.e. `q * ħ_q^2`. -/
theorem reebPressure_eq_q_hbar_sq (q qi : R) (h : q * qi = 1) (x : ℕ) :
    reebPressure q qi x = q * (1 - qi) ^ 2 := by
  rw [reebPressure_eq q qi h x]
  linear_combination (2 - qi) * h

/-- It vanishes at `q = 1`. -/
theorem reebPressure_one (x : ℕ) : reebPressure (1 : R) 1 x = 0 := by
  rw [reebPressure_eq 1 1 (by ring) x]; ring

/-- Conjecture: bond length in units of the CAL-1 length factorises through the Reeb pressure,
a shell-depth profile `s` and a bond-order profile `c`. The unit bond (`n = 1`, depth 1) has
length exactly the pressure. -/
class BondLengthIsPressure (R : Type*) [CommRing R] (q qi : R) where
  /-- bond length at depth `p` and bond order `n` (in units of the CAL-1 length) -/
  bondLen : ℕ → ℕ → R
  /-- shell-depth profile -/
  s : ℕ → R
  /-- bond-order profile -/
  c : ℕ → R
  conj : q * qi = 1
  unit_s : s 1 = 1
  unit_c : c 1 = 1
  factorises : ∀ p n : ℕ, bondLen p n = reebPressure q qi 0 * s p * c n

variable {q qi : R}

/-- The unit bond has the pressure as length. -/
theorem unit_bond [BondLengthIsPressure R q qi] :
    BondLengthIsPressure.bondLen (q := q) (qi := qi) 1 1 = q * (1 - qi) ^ 2 := by
  rw [BondLengthIsPressure.factorises, BondLengthIsPressure.unit_s (q := q) (qi := qi),
    BondLengthIsPressure.unit_c (q := q) (qi := qi),
    reebPressure_eq_q_hbar_sq q qi (BondLengthIsPressure.conj (qi := qi))]
  ring

/-- Ratio law, division-free: two bonds of the same order at depths `p`, `p'` satisfy
`len p n * s p' = len p' n * s p`. -/
theorem depth_ratio [BondLengthIsPressure R q qi] (p p' n : ℕ) :
    BondLengthIsPressure.bondLen (q := q) (qi := qi) p n * BondLengthIsPressure.s (q := q) (qi := qi) p'
      = BondLengthIsPressure.bondLen (q := q) (qi := qi) p' n * BondLengthIsPressure.s (q := q) (qi := qi) p := by
  rw [BondLengthIsPressure.factorises p n, BondLengthIsPressure.factorises p' n]
  ring

/-- Every bond length vanishes at `q = 1` (the pressure does). -/
theorem len_zero_at_one (inst : BondLengthIsPressure R (1 : R) 1) (p n : ℕ) :
    inst.bondLen p n = 0 := by
  rw [inst.factorises, reebPressure_one]; ring

end QOU.FluidDynamics.BondLengthFromPressure
