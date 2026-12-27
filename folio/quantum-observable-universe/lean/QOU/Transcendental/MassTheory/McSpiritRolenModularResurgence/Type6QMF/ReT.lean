import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence
import Mathlib.Analysis.Calculus.Deriv.Star
import MathlibExt.SLTwoEntries

/-!
# The Type-6 function is a holomorphic quantum modular form: `re_t`

A step of `Type6QMF`.

Archimedean step: T2 re_t
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

theorem re_t {z : ℂ} (hz : 0 < z.im) : 0 < (-2 * π * I * z).re ∧ 0 < (I / z).re := by
  have hz0 : z ≠ 0 := fun h => by simp [h] at hz
  have h1 : (-2 * π * I * z).re = 2 * π * z.im := by simp
  have h2 : (I / z).re = z.im / normSq z := by simp [div_re]
  rw [h1, h2]; exact ⟨by positivity, div_pos hz (normSq_pos.2 hz0)⟩

end QOU.MassTheory.McSpiritRolenModularResurgence
