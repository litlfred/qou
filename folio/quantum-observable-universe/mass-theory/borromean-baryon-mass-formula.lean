-- Ref: [leitner2026] Ch. 4, Borromean baryon section
-- Borromean baryon mass formula with a common Borromean term (symbolic).
--
-- LaTeX label: conj:borromean-baryon-mass-formula
-- Measured comparison (outside this file):
--              rem:borromean-baryon-mass-formula-measured-comparison
--
-- Owner ruling 2026-12-11 (verbatim option "Symbolic + remark
-- (Recommended)"): no measured number enters this file. The baryon masses
-- `mass`, the Skein contributions `S`, the electron mass `m_e` and the
-- common term are symbols in any commutative ring; the set of Borromean
-- baryons is any type.
--
-- The conjecture `MassFormula mass S m_e` says that one common term `c`,
-- independent of the orientation partition, satisfies
--     mass B = c + m_e · S(B)   for every Borromean baryon B.
-- Proved here, with no hypothesis on the values:
--   * `mass_difference_of_massFormula`: under the conjecture, every mass
--     difference is m_e times the Skein difference; the common term cancels.
--   * `massFormula_iff`: for a nonempty set of baryons the conjecture is
--     equivalent to `mass B − m_e · S(B)` taking the same value on every
--     baryon, i.e. to the orientation-independence of the remainder.
--
-- Retired by this rewrite (Recycle Bin): the decimal volumes
-- `volBorromean := 7.32772474`, `vol_4_1`, the ℝ class
-- `BorromeanCommonScale` with the CODATA-fitted defaults
-- `empirical_target_proton := 2.4599527869` and
-- `empirical_target_neutron := 2.4633436333`, the placeholder
-- `skeinContribution` (0 for every k), the rfl theorem
-- `mass_formula_shape`, and the field-only class `MassFormula`, which
-- asserted no relation. The volume form of the common term is not used by
-- the statement (the block prose says only the cancellation is used).

import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace QOU
namespace Borromean

variable {R : Type*} [CommRing R] {Baryon : Type*}

/-- **The conjecture `conj:borromean-baryon-mass-formula`** for given baryon
    masses `mass`, Skein contributions `S` and electron mass `m_e`: there is a
    common Borromean term `c` (depending only on the Borromean complement and
    `q`, not on the orientation partition) with
    `mass B = c + m_e · S(B)` for every Borromean baryon `B`. -/
def MassFormula (mass S : Baryon → R) (m_e : R) : Prop :=
  ∃ c : R, ∀ B : Baryon, mass B = c + m_e * S B

/-- **Cancellation of the common term.** Under the conjecture, the mass
    difference of any two Borromean baryons is `m_e` times their Skein
    difference; the common term drops out. -/
theorem mass_difference_of_massFormula {mass S : Baryon → R} {m_e : R}
    (h : MassFormula mass S m_e) (B B' : Baryon) :
    mass B - mass B' = m_e * (S B - S B') := by
  obtain ⟨c, hc⟩ := h
  rw [hc B, hc B']
  ring

/-- **What the conjecture says.** For a nonempty set of baryons, the
    common-term formula holds iff the remainder `mass B − m_e · S(B)` is the
    same for every baryon. -/
theorem massFormula_iff [Nonempty Baryon] (mass S : Baryon → R) (m_e : R) :
    MassFormula mass S m_e ↔
      ∀ B B' : Baryon, mass B - m_e * S B = mass B' - m_e * S B' := by
  constructor
  · rintro ⟨c, hc⟩ B B'
    rw [hc B, hc B']
    ring
  · intro h
    obtain ⟨B₀⟩ := (inferInstance : Nonempty Baryon)
    refine ⟨mass B₀ - m_e * S B₀, fun B => ?_⟩
    linear_combination h B B₀

end Borromean
end QOU
