import QOU.Transcendental.QCalculus.FaddeevRatioPeriodic.DenseComplPrefactorB

/-!
# `FaddeevRatioPeriodic`, step 7 of 9: `dense_compl_prefactor_binv`

Split from `QOU.Transcendental.QCalculus.FaddeevRatioPeriodic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRatioPeriodic.lean`.

Archimedean step: T1 dense_compl_prefactor_binv
-/

namespace QOU.Mathlib.FaddeevRatioPeriodic

open Complex QOU.MathlibExt.FaddeevQuantumDilogarithm

variable {b : ℂ} {Φ Ψ : ℂ → ℂ}
/-- The dual prefactor `1 + e^{2πz/b}` likewise. -/
theorem dense_compl_prefactor_binv :
    Dense {z : ℂ | 1 + Complex.exp (2 * (Real.pi : ℂ) * z / b) = 0}ᶜ := by
  refine dense_compl_zeros (g := fun z => 1 + Complex.exp (2 * (Real.pi : ℂ) * z / b))
    ((differentiable_const 1).add (Complex.differentiable_exp.comp (by fun_prop)))
    (z₀ := 0) ?_
  simp

/-! ### 3. `hibinv` follows from `hratio` -/

end QOU.Mathlib.FaddeevRatioPeriodic
