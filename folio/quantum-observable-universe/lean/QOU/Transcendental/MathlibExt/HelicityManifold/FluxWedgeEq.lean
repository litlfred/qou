import QOU.Transcendental.MathlibExt.HelicityManifold.Independence
import QOU.Transcendental.MathlibExt.HelicityManifold.SimplyConnected
import QOU.Transcendental.MathlibExt.HelicityManifold.VolumeMap

/-!
# The helicity of a field on a three-manifold, and its invariance: `fluxWedge_eq`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `fluxWedge_eq`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

/-- `(i_ξ μ ∧ α)(p, q, r)`. -/
def fluxWedge (μ : ThreeForm I M) (ξ : Field I M) (α : OneForm I M) (x : M)
    (p q r : TangentSpace I x) : ℝ :=
  μ x ![ξ x, p, q] * α x r + μ x ![ξ x, q, r] * α x p + μ x ![ξ x, r, p] * α x q

/-- `i_ξ μ ∧ α = α(ξ) μ`: the density of the helicity. -/
theorem fluxWedge_eq [IsManifold I ∞ M] (μ : ThreeForm I M) (ξ : Field I M) (α : OneForm I M)
    (x : M) (p q r : TangentSpace I x) :
    fluxWedge μ ξ α x p q r = α x (ξ x) * μ x ![p, q, r] := by
  let e := extChartAt I x
  have hu : e x ∈ e.target := mem_extChartAt_target x
  have hv : ∀ v : TangentSpace I (e.symm (e x)), ∃ c : E3, chartVec x (e x) c = v := fun v =>
    ⟨_, chartVec_mfderiv hu v⟩
  have h : ∀ y, y = e.symm (e x) → ∀ p q r : TangentSpace I y,
      fluxWedge μ ξ α y p q r = α y (ξ y) * μ y ![p, q, r] := by
    rintro y rfl p q r
    obtain ⟨a, ha⟩ := hv (ξ _)
    obtain ⟨p, rfl⟩ := hv p
    obtain ⟨q, rfl⟩ := hv q
    obtain ⟨r, rfl⟩ := hv r
    unfold fluxWedge
    rw [← ha, volume_chartVec, volume_chartVec, volume_chartVec, volume_chartVec, form_chartVec,
      form_chartVec, form_chartVec, form_chartVec]
    simp only [Fin.sum_univ_three]
    ring
  exact h x (e.left_inv (mem_extChartAt_source x)).symm p q r

end

end MathlibExt.HelicityManifold
