import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The (p, n, d) Skein instantiation as a quartic, over a commutative ring

The ring-level half of `QOU.HadronicMass.skein_pnd_identity_iff_quartic`: with `s` a unit
standing for `q^{1/2}`, the instantiation `s²·m_p − s⁻²·m_n = (s − s⁻¹)·m_d` of the Skein
mass relation holds iff `s` is a root of `m_p s⁴ − m_d s³ + m_d s − m_n`. Multiplying by
the unit `s²` turns one into the other. The real `q^{1/2}` specialisation stays behind the
transcendental boundary, in `QOU.Transcendental.MassTheory.HadronicMassData.SkeinPndIdentityFalse`.

No measured value enters: the masses are variables (owner card 2026-12-11, "Restate
symbolic, retire windows").
-/

namespace QOU.MassTheory

/-- **The proton/neutron/deuteron Skein instantiation as a quartic, over a commutative
ring.** For a unit `s` (standing for `q^{1/2}`),
`s²·m_p − (s⁻¹)²·m_n = (s − s⁻¹)·m_d` iff `m_p s⁴ − m_d s³ + m_d s − m_n = 0`. -/
theorem skein_pnd_iff_quartic {R : Type*} [CommRing R] (s : Rˣ) (mp mn md : R) :
    (s : R) ^ 2 * mp - ((s⁻¹ : Rˣ) : R) ^ 2 * mn = ((s : R) - ((s⁻¹ : Rˣ) : R)) * md ↔
      mp * (s : R) ^ 4 - md * (s : R) ^ 3 + md * (s : R) - mn = 0 := by
  set u : R := (s : R)
  set v : R := ((s⁻¹ : Rˣ) : R)
  have huv : u * v = 1 := Units.mul_inv s
  have key : u ^ 2 * (u ^ 2 * mp - v ^ 2 * mn - (u - v) * md)
      = mp * u ^ 4 - md * u ^ 3 + md * u - mn := by
    linear_combination (-mn * (1 + u * v) + md * u) * huv
  have hu : IsUnit (u ^ 2) := (Units.isUnit s).pow 2
  rw [← sub_eq_zero, ← key]
  exact (hu.mul_right_eq_zero).symm

end QOU.MassTheory
