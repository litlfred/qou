import QOU.InformationTheory.HeckeLogDecomposition
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean Logarithm Decomposition `log(1/h) = log(1/ℏ_q) - log(1 + q)`

Archimedean companion to `QOU.InformationTheory.HeckeLogDecomposition`
(`def:boltzmann-constant`, [leitner2026]).
-/

set_option autoImplicit false

namespace QOU.Information

open QOU.HeckeAlgebra.QSubstrate

/-- `log(1/h) = log(1/ℏ_q) - log(1 + q)` at every `q > 1`
    (so `h > 0` and the logarithm is well-defined). -/
theorem hecke_log_decomposition (q : ℝ) (hq : 1 < q) :
    Real.log (1 / (q - q⁻¹)) =
      Real.log (1 / ((q - 1) / q)) - Real.log (1 + q) := by
  -- Ref: [leitner2026] def:boltzmann-constant
  have hq_pos : 0 < q := lt_trans zero_lt_one hq
  have hq_minus_1_pos : 0 < q - 1 := by linarith
  have hq_plus_1_pos : 0 < q + 1 := by linarith
  have hhbar_pos : 0 < (q - 1) / q := div_pos hq_minus_1_pos hq_pos
  have hhbar_ne : ((q - 1) / q : ℝ) ≠ 0 := ne_of_gt hhbar_pos
  have hqp1_ne : (q + 1 : ℝ) ≠ 0 := ne_of_gt hq_plus_1_pos
  have h1p_q_eq : (1 + q : ℝ) = q + 1 := by ring
  have heq : (1 / (q - q⁻¹) : ℝ) = (1 / ((q - 1) / q)) * (1 / (q + 1)) := by
    rw [hecke_skein_factorization q hq_pos]
    field_simp
  rw [heq, Real.log_mul (one_div_ne_zero hhbar_ne) (one_div_ne_zero hqp1_ne)]
  simp only [one_div, Real.log_inv, h1p_q_eq]
  ring

/-- Equality at the QOU substrate parameter `q_0`. -/
noncomputable def hecke_log_decomposition_at_q0 :
    Real.log (1 / (q_0 - q_0⁻¹)) =
      Real.log (1 / ((q_0 - 1) / q_0)) - Real.log (1 + q_0) :=
  hecke_log_decomposition q_0 q_0_gt_one

end QOU.Information
