import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.CatalanSummable


/-!
# Binding Scale from Catalan Constant

α = m_e × Vol(B₃) = m_e × 8G where G is Catalan's constant.

Catalan's constant is the series `G = ∑_{n ≥ 0} (-1)^n / (2n+1)^2`. Its
definition and the summability of the series are the archimedean step
`QOU.Transcendental.Volumes.catalan_summable` behind the transcendental
boundary; this file only names it and proves the algebraic factorisation.

-- Ref: [leitner2026] conj:binding-scale-catalan
-/

namespace QOU.BindingScale

/-- Catalan's constant `G = ∑_{n ≥ 0} (-1)^n / (2n+1)^2`: the series sum
    `QOU.Transcendental.Volumes.catalanConstant`, whose summability is
    `QOU.Transcendental.Volumes.catalan_summable`. No decimal value enters. -/
-- Ref: [leitner2026] §5/binding-scale-catalan
noncomputable def catalanConstant : ℝ := QOU.Transcendental.Volumes.catalanConstant

/-- Volume of the Borromean rings complement = 8G.
    This is a theorem of hyperbolic geometry:
    the complement decomposes into 2 regular ideal octahedra,
    each of volume 4G. -/
noncomputable def volBorromean : ℝ := 8 * catalanConstant

/-- The binding energy scale connects lepton mass to baryon topology. -/
noncomputable def bindingScale (m_e : ℝ) : ℝ := m_e * volBorromean

/-- The binding scale is `8G` times the electron scale, for every value of
    `m_e`, with `G` the Catalan series. No measured value enters the
    statement: evaluating at the CODATA electron mass (`α ≈ 3.7445 MeV`) is
    the comparison boundary of `conj:binding-scale-catalan`, not part of it.
    This proves the `Vol(B₃) = 8G` factorisation only; the identification of
    `bindingScale` with the binding correction of the atomic mass formula is
    the conjecture. -/
theorem bindingScale_value (m_e : ℝ) :
    bindingScale m_e = 8 * catalanConstant * m_e := by
  unfold bindingScale volBorromean
  ring

end QOU.BindingScale
