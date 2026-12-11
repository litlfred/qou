import QOU.Observations.h2_lp_dual_binding
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean `Real.log` Specialization of `QOU.Molecular.h2_lp_dual_binding`

Instantiates `H2LpDualBindingContext` at `logMag := Real.log`.
-/

set_option autoImplicit false

namespace QOU.Molecular

/-- Construct an `H2LpDualBindingContext` using `Real.log` as the log-magnitude functional. -/
noncomputable def H2LpDualBindingContext.ofRealLog
    (V_hat_H2 : Fin 3 → ℝ)
    (Phi1_of_ordering : (Fin 4 → Fin 4) → ℝ)
    (interleaved separated : Fin 4 → Fin 4)
    (h_inter : Phi1_of_ordering interleaved =
      Real.log |V_hat_H2 0| + (Real.log |V_hat_H2 1| + Real.log |V_hat_H2 2|)) :
    H2LpDualBindingContext ℝ where
  logMag := Real.log
  V_hat_H2 := V_hat_H2
  Phi1_H2 := Real.log |V_hat_H2 0| + (Real.log |V_hat_H2 1| + Real.log |V_hat_H2 2|)
  Phi1_H2_def := rfl
  Phi1_of_ordering := Phi1_of_ordering
  interleaved := interleaved
  interleaved_is_H2 := h_inter
  separated := separated
  Phi1_sep := Phi1_of_ordering separated
  separated_is_sep := rfl

theorem h2_lp_dual_binding_real
    (V_hat_H2 : Fin 3 → ℝ)
    (Phi1_of_ordering : (Fin 4 → Fin 4) → ℝ)
    (interleaved separated : Fin 4 → Fin 4)
    (h_inter : Phi1_of_ordering interleaved =
      Real.log |V_hat_H2 0| + (Real.log |V_hat_H2 1| + Real.log |V_hat_H2 2|))
    [H2GroundStateSelection
      (H2LpDualBindingContext.ofRealLog V_hat_H2 Phi1_of_ordering interleaved separated h_inter)] :
    let ctx := H2LpDualBindingContext.ofRealLog V_hat_H2 Phi1_of_ordering interleaved separated h_inter
    (ctx.Phi1_H2 = Real.log |V_hat_H2 0| + Real.log |V_hat_H2 1| + Real.log |V_hat_H2 2|) ∧
    0 ≤ ctx.Phi1_sep - ctx.Phi1_H2 :=
  h2_lp_dual_binding _

end QOU.Molecular
