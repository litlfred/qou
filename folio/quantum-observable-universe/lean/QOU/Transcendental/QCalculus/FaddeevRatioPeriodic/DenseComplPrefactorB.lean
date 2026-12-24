import QOU.Transcendental.QCalculus.FaddeevRatioPeriodic.DenseComplZeros

/-!
# `FaddeevRatioPeriodic`, step 6 of 9: `dense_compl_prefactor_b`

Split from `QOU.Transcendental.QCalculus.FaddeevRatioPeriodic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FaddeevRatioPeriodic.lean`.

Archimedean step: T1 dense_compl_prefactor_b
-/

namespace QOU.Mathlib.FaddeevRatioPeriodic

open Complex QOU.MathlibExt.FaddeevQuantumDilogarithm

variable {b : ℂ} {Φ Ψ : ℂ → ℂ}
/-- The compact prefactor `1 + e^{2πbz}` has a nowhere-dense zero set: it takes
the value `2` at `z = 0`. -/
theorem dense_compl_prefactor_b :
    Dense {z : ℂ | 1 + Complex.exp (2 * (Real.pi : ℂ) * b * z) = 0}ᶜ := by
  refine dense_compl_zeros (g := fun z => 1 + Complex.exp (2 * (Real.pi : ℂ) * b * z))
    ((differentiable_const 1).add (Complex.differentiable_exp.comp (by fun_prop)))
    (z₀ := 0) ?_
  simp

end QOU.Mathlib.FaddeevRatioPeriodic
