import QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.SqAdd

/-!
# Perturbed, step 8 of 9: `lift_mem`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Perturbed.FderivM`.

Archimedean step: T3 lift_mem
-/

set_option autoImplicit false

open Set Topology Complex ComplexConjugate Filter

open scoped ContDiff

noncomputable section

namespace MathlibExt.ReebSphere

namespace Perturbation

variable (K : Perturbation)

theorem lift_mem {θ : ℝ} {Z : ℂ} (h : ‖Z‖ ≤ 1 / 2) : lift θ Z ∈ sphere :=
  (mem_sphere_iff (normSq_exp θ)).2 (sq_add h)

end Perturbation

end MathlibExt.ReebSphere

end
