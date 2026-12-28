/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.CisSucc
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis

/-!
# From a cell structure to a triangulation: `eq_cis_of_arg`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `eq_cis_of_arg`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem eq_cis_of_arg {z : ℂ} (hz : ‖z‖ = 1) {θ : ℝ}
    (harg : (Complex.arg z : Real.Angle) = (θ : Real.Angle)) : z = cis θ := by
  refine Complex.ext_norm_arg (by rw [hz, norm_cis]) (Complex.arg_coe_angle_eq_iff.1 ?_)
  rw [harg, cis, Complex.arg_exp_mul_I, Real.Angle.coe_toIocMod]

end CellStructure

end MathlibExt.Rado
