import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.BraidsAndKnots.S5SO3FiberAction

/-!
# `QOU.Resurgence.StokesPhaseSignChirality` — Stokes Quarter-Turn Phase vs `Δ_λ` Parity

Tests whether a `±i` Stokes discontinuity supplies the `Δ_λ` chirality sign (`epic qou-dk7p`
`[CommRing R]` formulation with symbolic period `twoPi` and imaginary unit `iUnit² = -1`):

* **Part 1 (`[CommRing R]`):** For any `twoPi ρ iUnit : R` with `iUnit² = -1`, the Stokes
  discontinuity `(twoPi * ρ) * iUnit` flips sign under conjugation `iUnit ↦ -iUnit` and squares
  to `-(twoPi * ρ)²` (quarter-turn monodromy of order `4` up to positive scale).
* **Part 2 (`PartitionOf5`):** A bar-covariant `±i` phase must imprint a `BarOdd` sign on chiral
  conjugate pairs, which `PartitionOf5.deltaSign` violates on `(5) ↔ (1⁵)` (`deltaSign_not_barOdd`).
* **Part 3 (`PartitionOf5`):** `deltaSign λ = (-1)^{n(λ)}` squares to `+1` (`chirality_sign_is_real_pi_phase`).

-- Ref: [ecalle1981] Écalle, Les fonctions résurgentes (alien calculus)
-- Ref: [macdonald1995] https://doi.org/10.1093/oso/9780198534891.001.0001
-/

set_option autoImplicit false

namespace QOU.Resurgence

section SymbolicStokesMonodromy

/-- Symbolic Stokes discontinuity `(2π · ρ) · i` over any commutative ring `R`, parameterized by
the period symbol `twoPi`, residue `ρ`, and imaginary unit `iUnit`. -/
def stokesDiscontinuity {R : Type*} [CommRing R] (twoPi ρ iUnit : R) : R :=
  (twoPi * ρ) * iUnit

/-- Under conjugation `iUnit ↦ -iUnit`, the Stokes discontinuity negates (`±i` bar-odd parity). -/
theorem stokesDiscontinuity_conj_neg {R : Type*} [CommRing R] (twoPi ρ iUnit : R) :
    stokesDiscontinuity twoPi ρ (-iUnit) = -stokesDiscontinuity twoPi ρ iUnit := by
  unfold stokesDiscontinuity
  ring

/-- In a domain, nonzero period `twoPi ≠ 0`, nonzero residue `ρ ≠ 0`, and `iUnit ≠ 0` yield a
nonzero Stokes discontinuity. -/
theorem stokesDiscontinuity_ne_zero {R : Type*} [CommRing R] [NoZeroDivisors R]
    {twoPi ρ iUnit : R} (h2p : twoPi ≠ 0) (hρ : ρ ≠ 0) (hi : iUnit ≠ 0) :
    stokesDiscontinuity twoPi ρ iUnit ≠ 0 :=
  mul_ne_zero (mul_ne_zero h2p hρ) hi

/-- **Quarter-turn square law:** Whenever `iUnit² = -1`, `(stokesDiscontinuity twoPi ρ iUnit)² = -(twoPi * ρ)²`. -/
theorem stokesDiscontinuity_sq {R : Type*} [CommRing R] {twoPi ρ iUnit : R}
    (hi : iUnit ^ 2 = -1) :
    (stokesDiscontinuity twoPi ρ iUnit) ^ 2 = -(twoPi * ρ) ^ 2 := by
  unfold stokesDiscontinuity
  linear_combination (twoPi * ρ) ^ 2 * hi

end SymbolicStokesMonodromy

open QOU.BraidsAndKnots

/-- A sign assignment is **bar-odd** when it flips under partition conjugation `λ ↦ λ'` on every
chiral (non-self-conjugate) pair. -/
def BarOdd (s : PartitionOf5 → ℤ) : Prop :=
  ∀ p : PartitionOf5, p.conjugate ≠ p → s p.conjugate = - s p

/-- **The `Δ_λ` chirality sign is NOT bar-odd:** `(5) ↔ (1⁵)` is a chiral pair with equal signs `(+1, +1)`. -/
theorem deltaSign_not_barOdd : ¬ BarOdd PartitionOf5.deltaSign := by
  intro h
  have hpair : PartitionOf5.five.conjugate ≠ PartitionOf5.five := by decide
  have := h PartitionOf5.five hpair
  revert this
  decide

/-- **No bar-covariant imaginary Stokes phase supplies the `Δ_λ` chirality sign.** -/
theorem no_imaginary_phase_sources_deltaSign :
    ¬ ∃ s : PartitionOf5 → ℤ, BarOdd s ∧ s = PartitionOf5.deltaSign := by
  rintro ⟨s, hbar, rfl⟩
  exact deltaSign_not_barOdd hbar

/-- **The chirality sign equals `(-1)^{n(λ)}` with square `+1`.** -/
theorem chirality_sign_is_real_pi_phase (p : PartitionOf5) :
    PartitionOf5.deltaSign p = (-1 : ℤ) ^ p.nStat
      ∧ PartitionOf5.deltaSign p ^ 2 = 1 :=
  ⟨PartitionOf5.deltaSign_eq_nStat_parity p, PartitionOf5.deltaSign_sq_one p⟩

end QOU.Resurgence
