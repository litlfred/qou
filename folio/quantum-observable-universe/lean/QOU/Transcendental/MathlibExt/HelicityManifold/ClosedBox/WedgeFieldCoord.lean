import QOU.Transcendental.MathlibExt.HelicityManifold.ClosedBox.ExistsWedgeField

/-!
# A closed form against a curl, in a box: `wedge_field_coord`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `wedge_field_coord`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The coordinates of a field `w` with `i_w μ = β ∧ α`. -/
lemma wedge_field_coord {μ : ThreeForm I M} {β α : OneForm I M} {w : Field I M}
    (hw : ∀ x (p q : TangentSpace I x), μ x ![w x, p, q] = β x p * α x q - β x q * α x p) {x₀ : M}
    {u : E3} (hu : u ∈ (extChartAt I x₀).target) (c : E3) :
    density μ x₀ u * ∑ i, c i * coord w x₀ u i =
      c 0 * (coeffVec β x₀ u 1 * coeffVec α x₀ u 2 - coeffVec β x₀ u 2 * coeffVec α x₀ u 1) +
      c 1 * (coeffVec β x₀ u 2 * coeffVec α x₀ u 0 - coeffVec β x₀ u 0 * coeffVec α x₀ u 2) +
      c 2 * (coeffVec β x₀ u 0 * coeffVec α x₀ u 1 - coeffVec β x₀ u 1 * coeffVec α x₀ u 0) := by
  have k := fun v v' => (interior_chartVec μ w hu v v').symm.trans (hw _ _ _)
  have r : ∀ (γ : OneForm I M) (i : Fin 3),
      γ ((extChartAt I x₀).symm u) (chartVec x₀ u (ee i)) = coeffVec γ x₀ u i := fun γ i =>
    (coeffVec_apply γ x₀ u i).symm
  have k0 := k (ee 1) (ee 2)
  have k1 := k (ee 2) (ee 0)
  have k2 := k (ee 0) (ee 1)
  simp only [r] at k0 k1 k2
  simp [show (0 : Fin 3) ≠ 2 by decide, show (1 : Fin 3) ≠ 2 by decide,
    show (2 : Fin 3) ≠ 0 by decide, show (2 : Fin 3) ≠ 1 by decide] at k0 k1 k2
  rw [Fin.sum_univ_three]
  linear_combination c 0 * k0 + c 1 * k1 + c 2 * k2

end

end MathlibExt.HelicityManifold
