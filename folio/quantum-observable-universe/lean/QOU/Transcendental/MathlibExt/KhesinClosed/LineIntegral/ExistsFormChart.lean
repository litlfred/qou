import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.LintRev

/-!
# The integral of a potential along a curve: `exists_form_chart`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 exists_form_chart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  {μ : ThreeForm I M} {ξ : Field I M} {α : OneForm I M}

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
omit [T2Space M] in
/-- The potential in a chart. -/
lemma exists_form_chart (hμ : IsVolumeForm μ) (hξ : SmoothField ∞ ξ) (hα : IsPotential μ ξ α)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) :
    ∃ a : R3 → R3, Continuous a ∧ ∀ y ∈ k.source, ∀ v : TangentSpace I y,
      α y v = a (k y) ⬝ᵥ mfderiv I 𝓘(ℝ, R3) k y v := by
  obtain ⟨a, ha, -, -, h⟩ := exists_chart_potential hμ hξ hα hk hx
  refine ⟨a, ha.continuous, fun y hy v => ?_⟩
  have h2 : ∀ z (_ : z = y) (v : KhesinCorrected.E3), (α z : KhesinCorrected.E3 →L[ℝ] ℝ) v =
      (α y : KhesinCorrected.E3 →L[ℝ] ℝ) v := by rintro y rfl v; rfl
  rw [h]
  refine Eq.trans ?_ (h2 _ (k.left_inv hy) _).symm
  exact (congrArg (fun v => (α y : KhesinCorrected.E3 →L[ℝ] ℝ) v) (hk.symm_comp hy v)).symm

end

end MathlibExt.KhesinClosed
