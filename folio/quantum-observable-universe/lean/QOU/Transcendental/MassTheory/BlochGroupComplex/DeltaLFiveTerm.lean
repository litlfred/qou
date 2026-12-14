import QOU.Transcendental.MassTheory.BlochGroupComplex.LogNormDiv

/-!
# `BlochGroupComplex`, step 7 of 12: `deltaL_fiveTerm`

Split from `QOU.Transcendental.MassTheory.BlochGroupComplex` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochGroupComplex.lean`.

Archimedean step: T1 deltaL_fiveTerm
-/

namespace QOU.Archimedean.BlochGroupComplex
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller
open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.FiveTermProof
noncomputable section

/-- `δℓ` satisfies the five-term relation, for every additive `ℓ`. -/
theorem deltaL_fiveTerm (ℓ : ℝ →+ ℝ) : FiveTermSolution (deltaL ℓ) := by
  rintro x y ⟨hx0, hx1, hy0, hy1, hxy⟩
  have hu : 1 - x ≠ 0 := sub_ne_zero.2 (Ne.symm hx1)
  have hv : 1 - y ≠ 0 := sub_ne_zero.2 (Ne.symm hy1)
  have hw : x - y ≠ 0 := sub_ne_zero.2 hxy
  have hyi : 1 - y⁻¹ ≠ 0 := sub_ne_zero.2 (fun h => hy1 (inv_eq_one.1 h.symm))
  have hvx : (1 - y) * x ≠ 0 := mul_ne_zero hv hx0
  -- the ten arguments, as quotients of `x, y, 1 - x, 1 - y, x - y`
  have e3 : 1 - y / x = (x - y) / x := by field_simp
  have e4 : (1 - x⁻¹) / (1 - y⁻¹) = ((1 - x) * y) / ((1 - y) * x) := by
    rw [div_eq_div_iff hyi hvx]; field_simp; ring
  have e4' : 1 - ((1 - x) * y) / ((1 - y) * x) = (x - y) / ((1 - y) * x) := by
    field_simp; ring
  have e5' : 1 - (1 - x) / (1 - y) = (x - y) / (1 - y) := by field_simp; ring
  have l2 : Real.log ‖y / x‖ = Real.log ‖y‖ - Real.log ‖x‖ := log_norm_div hy0 hx0
  have l3 : Real.log ‖(x - y) / x‖ = Real.log ‖x - y‖ - Real.log ‖x‖ := log_norm_div hw hx0
  have l4 : Real.log ‖((1 - x) * y) / ((1 - y) * x)‖ =
      (Real.log ‖1 - x‖ + Real.log ‖y‖) - (Real.log ‖1 - y‖ + Real.log ‖x‖) := by
    rw [log_norm_div (mul_ne_zero hu hy0) hvx, log_norm_mul hu hy0, log_norm_mul hv hx0]
  have l4' : Real.log ‖(x - y) / ((1 - y) * x)‖ =
      Real.log ‖x - y‖ - (Real.log ‖1 - y‖ + Real.log ‖x‖) := by
    rw [log_norm_div hw hvx, log_norm_mul hv hx0]
  have l5 : Real.log ‖(1 - x) / (1 - y)‖ = Real.log ‖1 - x‖ - Real.log ‖1 - y‖ :=
    log_norm_div hu hv
  have l5' : Real.log ‖(x - y) / (1 - y)‖ = Real.log ‖x - y‖ - Real.log ‖1 - y‖ :=
    log_norm_div hw hv
  simp only [deltaL]
  rw [e3, e4, e4', e5', l2, l3, l4, l4', l5, l5']
  simp only [map_add, map_sub]
  ring

end
end QOU.Archimedean.BlochGroupComplex
