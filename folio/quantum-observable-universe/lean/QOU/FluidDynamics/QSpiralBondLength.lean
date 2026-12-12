import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Ring.Defs

/-!
# The q-spiral step rule for diatomic bond lengths (conjecture class)

Issue #13793, preregistration
`docs/audits/diatomic/2026-12-12-qspiral-catalogue-preregistration.md`.
Everything is over a generic commutative ring `R` with `q * qi = 1` (no division, ring-first).
No measured value enters; the numeric `q` and `1/r` appear nowhere here.

The rule scored in `2026-12-12-qspiral-step-findings.md` reads, in units of the Hartree length
`ħc/E_h = λ_C/α²` (not the Compton length `λ_C`; erratum, owner 2026-12-12), `r_e = |Q| (1 + (pbar - 1) / r)` with `|Q| = (q-1)^2/q = q + qi - 2` (the bulk
quantum pressure of `QOU.FluidDynamics.BondLengthFromPressure.reebPressure`), `r^2 = q + 1 + qi`
(the facet q-triangle number) and `pbar` the mean period of the two atoms. It is an *arithmetic*
profile in the shell depth (one offset `1/r` per period), not the cumulative shell sum
`1 + q + ... + q^p` of `ReebSpectralTransform.StepRatioRule`, which scored 1 of 10.

* **Conjecture (class `QSpiralLengthRule`).** The class carries the rule as hypotheses, indexed by
  the summed period `s = p_A + p_B` so that `pbar = s / 2` needs no division. It is open: no
  instance is given, and nothing here derives why one shell step is `1/r` or why the shell depth
  is the mean period.
* **Proved from the class.** The unit shell (`s = 2`) has length the pressure; successive periods
  add the same increment `P * ri`; every length is affine in `s`; the cross-multiplied ratio to the
  unit shell is unit-free; every length vanishes at `q = 1`.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.QSpiralBondLength

variable {R : Type*} [CommRing R]

/-- Conjecture: a diatomic bond length (in Hartree-length units `λ_C/α²`) is the pressure times one unit
plus one offset `ri = 1/r` per period above the first, depth being the mean period `s/2`. -/
class QSpiralLengthRule (R : Type*) [CommRing R] (q qi ri : R) where
  conj : q * qi = 1
  /-- `ri = 1/r` with `r^2 = q + 1 + qi`, the facet q-triangle number. -/
  ri_sq : ri ^ 2 * (q + 1 + qi) = 1
  /-- bond length indexed by the summed period `s = p_A + p_B` -/
  len : ℕ → R
  two_len : ∀ s : ℕ, 2 * len s = (q + qi - 2) * (2 + ri * ((s : R) - 2))

variable {q qi ri : R}

/-- The unit shell (`s = 2`, both atoms first period) has length the pressure. -/
theorem len_unit [QSpiralLengthRule R q qi ri] :
    2 * QSpiralLengthRule.len (q := q) (qi := qi) (ri := ri) 2 = 2 * (q + qi - 2) := by
  rw [QSpiralLengthRule.two_len]; push_cast; ring

/-- Successive periods add the same increment `P * ri` (the q-spiral step). -/
theorem step_const [QSpiralLengthRule R q qi ri] (s : ℕ) :
    2 * (QSpiralLengthRule.len (q := q) (qi := qi) (ri := ri) (s + 1)
        - QSpiralLengthRule.len (q := q) (qi := qi) (ri := ri) s)
      = (q + qi - 2) * ri := by
  rw [mul_sub, QSpiralLengthRule.two_len, QSpiralLengthRule.two_len]; push_cast; ring

/-- Second difference vanishes: the profile is affine in the shell depth. -/
theorem affine [QSpiralLengthRule R q qi ri] (s : ℕ) :
    2 * (QSpiralLengthRule.len (q := q) (qi := qi) (ri := ri) (s + 2)
        - 2 * QSpiralLengthRule.len (q := q) (qi := qi) (ri := ri) (s + 1)
        + QSpiralLengthRule.len (q := q) (qi := qi) (ri := ri) s) = 0 := by
  have h2 := QSpiralLengthRule.two_len (q := q) (qi := qi) (ri := ri) (s + 2)
  have h1 := QSpiralLengthRule.two_len (q := q) (qi := qi) (ri := ri) (s + 1)
  have h0 := QSpiralLengthRule.two_len (q := q) (qi := qi) (ri := ri) s
  push_cast at h2 h1
  linear_combination h2 - 2 * h1 + h0

/-- Ratio to the unit shell, cross-multiplied (no unit, no division). -/
theorem ratio_to_unit [QSpiralLengthRule R q qi ri] (s : ℕ) :
    2 * (2 * QSpiralLengthRule.len (q := q) (qi := qi) (ri := ri) s)
      = (2 * QSpiralLengthRule.len (q := q) (qi := qi) (ri := ri) 2) * (2 + ri * ((s : R) - 2)) := by
  rw [QSpiralLengthRule.two_len s, QSpiralLengthRule.two_len 2]; push_cast; ring

/-- Every length vanishes at `q = 1` (the pressure does). -/
theorem len_zero_at_one (inst : QSpiralLengthRule R (1 : R) 1 ri) (s : ℕ) :
    2 * inst.len s = 0 := by
  rw [inst.two_len s]; ring

end QOU.FluidDynamics.QSpiralBondLength
