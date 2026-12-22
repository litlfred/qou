import QOU.Core.Fig8WeightTwoPrimitive
import QOU.Transcendental.MassTheory.NahmRegulator
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.BraidKnotOctonion.Clausen.HasDerivAtCl2
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume

/-!
# `Fig8WeightTwoPrimitive`, step 1 of 3: `fig8Class_nsmul_ne_zero`

Split from `QOU.Transcendental.MassTheory.Fig8WeightTwoPrimitive` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Fig8WeightTwoPrimitive.lean`.

Archimedean step: T1 fig8Class_nsmul_ne_zero
-/

namespace QOU.Archimedean.Fig8WeightTwoPrimitive

open Complex QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmRegulator

/-- `ζ₆ = e^{iπ/3}`. -/
noncomputable def zeta6 : ℂ := exp ((Real.pi / 3 : ℝ) * I)

/-- **(R1), order half.** No positive multiple of the 4₁ class `2[ζ₆]` vanishes in `P(ℂ)`. -/
theorem fig8Class_nsmul_ne_zero {n : ℕ} (hn : n ≠ 0) : n • fig8Class zeta6 ≠ 0 := by
  intro h
  have h1 := congrArg regulator h
  rw [map_nsmul, zeta6, regulator_fig8Class, map_zero] at h1
  have hpos : 0 < ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3) := QOU.Knot.Cl_2_pi_div_three_pos
  have hn' : (0 : ℝ) < n := by exact_mod_cast Nat.pos_of_ne_zero hn
  rw [nsmul_eq_mul] at h1
  nlinarith

end QOU.Archimedean.Fig8WeightTwoPrimitive
