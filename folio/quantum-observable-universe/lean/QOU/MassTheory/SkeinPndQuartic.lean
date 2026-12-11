import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The (p, n, d) Skein instantiation as a quartic, over any field

The ring-level half of `QOU.HadronicMass.skein_pnd_identity_iff_quartic`: with `s` a unit
standing for `q^{1/2}`, the instantiation `s²·m_p − (s²)⁻¹·m_n = (s − s⁻¹)·m_d` of the
Skein mass relation holds iff `s` is a root of `m_p s⁴ − m_d s³ + m_d s − m_n`. The real
`q^{1/2}` specialisation stays behind the transcendental boundary, in
`QOU.Transcendental.MassTheory.HadronicMassData.SkeinPndIdentityFalse`.

No measured value enters: the masses are variables (owner card 2026-12-11, "Restate
symbolic, retire windows").
-/

namespace QOU.MassTheory

/-- **The proton/neutron/deuteron Skein instantiation as a quartic, over any field.**
With `s` a unit standing for `q^{1/2}`, the instantiation
`s²·m_p − (s²)⁻¹·m_n = (s − s⁻¹)·m_d` holds iff `m_p s⁴ − m_d s³ + m_d s − m_n = 0`:
multiply through by `s²`. No measured value enters; the masses are variables. -/
theorem skein_pnd_iff_quartic {K : Type*} [Field K] (s mp mn md : K) (hs : s ≠ 0) :
    s ^ 2 * mp - (s ^ 2)⁻¹ * mn = (s - s⁻¹) * md ↔
      mp * s ^ 4 - md * s ^ 3 + md * s - mn = 0 := by
  have key : s ^ 2 * mp - (s ^ 2)⁻¹ * mn - (s - s⁻¹) * md
      = (mp * s ^ 4 - md * s ^ 3 + md * s - mn) / s ^ 2 := by
    field_simp
    ring
  rw [← sub_eq_zero, key, div_eq_zero_iff]
  simp [hs]

end QOU.MassTheory
