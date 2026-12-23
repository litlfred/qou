import QOU.Transcendental.MathlibExt.ContactManifold
import QOU.Transcendental.MathlibExt.ManifoldFormBundle
import Mathlib.Analysis.Calculus.ContDiff.FiniteDimension
import QOU.Transcendental.MathlibExt.ReebFlow.AdaptedMetric.ExistsMetric

/-!
# Beltrami fields and Reeb fields on 3-manifolds

The correspondence of Etnyre and Ghrist, on a smooth 3-manifold `M` without boundary, σ-compact and Hausdorff
(so on every closed 3-manifold). For a Riemannian metric `g` and a volume form `μ` the curl of a field `X` is
defined by `d (g (X, ·)) = μ (curl X, ·, ·)`.

* `isContactForm_of_beltrami`, `reeb_of_beltrami`: if `X` has no zero and `curl X = f X` with `f` nowhere
  zero, then `g (X, ·)` is a contact form and its Reeb field is `X / g (X, X)`;
* `exists_beltrami_of_contact`: the Reeb field of a smooth contact form `α` has curl equal to itself for some
  smooth Riemannian metric, with `α = g (R, ·)`, and the volume form `α ∧ dα`.

Archimedean step: T3 `exists_beltrami_of_contact`

Step 1 of 12 of `QOU.Transcendental.MathlibExt.ReebFlow.Beltrami`: one archimedean step per module.

Archimedean step: T3 wedge_apply
-/

set_option autoImplicit false

open Set Bundle Topology ContDiff

open scoped Manifold

noncomputable section

namespace ManifoldForms

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

namespace ManifoldForm

/-- The value of the wedge of a 1-form and a 2-form on three vectors. -/
theorem wedge_apply (α : ManifoldForm I M ℝ 1) (β : ManifoldForm I M ℝ 2) (x : M)
    (u v w : TangentSpace I x) : ManifoldForm.wedge α β x ![u, v, w] =
      α x ![u] * β x ![v, w] - α x ![v] * β x ![u, w] - α x ![w] * β x ![v, u] :=
  ReebVector.wedge12_apply (R := ℝ) (α x).toAlternatingMap (β x).toAlternatingMap ![u, v, w]

end ManifoldForm

end ManifoldForms

end
