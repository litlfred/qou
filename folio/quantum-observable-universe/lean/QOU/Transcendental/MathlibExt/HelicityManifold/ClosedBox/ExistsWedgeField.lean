import QOU.Transcendental.MathlibExt.HelicityManifold.ChartGradient

/-!
# A closed form against a curl, in a box: `exists_wedge_field`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `exists_wedge_field`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- There is a vector field `w` with `i_w μ = β ∧ α`. -/
lemma exists_wedge_field {μ : ThreeForm I M} (hμ : IsVolumeForm μ) (β α : OneForm I M) :
    ∃ w : Field I M, ∀ x (p q : TangentSpace I x),
      μ x ![w x, p, q] = β x p * α x q - β x q * α x p := by
  have h : ∀ x, ∃ w : TangentSpace I x, ∀ p q : TangentSpace I x,
      μ x ![w, p, q] = β x p * α x q - β x q * α x p := fun x => by
    let e := extChartAt I x
    have hu : e x ∈ e.target := mem_extChartAt_target x
    have hx : e.symm (e x) = x := extChartAt_to_inv x
    suffices h : ∃ w : TangentSpace I (e.symm (e x)), ∀ p q : TangentSpace I (e.symm (e x)),
        μ _ ![w, p, q] = β _ p * α _ q - β _ q * α _ p by
      rwa [hx] at h
    have hq := density_ne_zero hμ hu
    let a := coeffVec α x (e x)
    let b := coeffVec β x (e x)
    let c : E3 := !₂[b 1 * a 2 - b 2 * a 1, b 2 * a 0 - b 0 * a 2, b 0 * a 1 - b 1 * a 0]
    refine ⟨chartVec x (e x) ((density μ x (e x))⁻¹ • c), fun p q => ?_⟩
    obtain ⟨p, rfl⟩ : ∃ v : E3, chartVec x (e x) v = p := ⟨_, chartVec_mfderiv hu p⟩
    obtain ⟨q, rfl⟩ : ∃ v : E3, chartVec x (e x) v = q := ⟨_, chartVec_mfderiv hu q⟩
    refine (volume_chartVec μ x (e x) _ p q).trans ?_
    have h1 := form_chartVec β x (e x) p
    have h2 := form_chartVec β x (e x) q
    have h3 := form_chartVec α x (e x) p
    have h4 := form_chartVec α x (e x) q
    refine Eq.trans ?_ (congrArg₂ (· - ·) (congrArg₂ (· * ·) h1 h4) (congrArg₂ (· * ·) h2 h3)).symm
    have c0 : ((density μ x (e x))⁻¹ • c) 0 = (density μ x (e x))⁻¹ * (b 1 * a 2 - b 2 * a 1) := rfl
    have c1 : ((density μ x (e x))⁻¹ • c) 1 = (density μ x (e x))⁻¹ * (b 2 * a 0 - b 0 * a 2) := rfl
    have c2 : ((density μ x (e x))⁻¹ • c) 2 = (density μ x (e x))⁻¹ * (b 0 * a 1 - b 1 * a 0) := rfl
    rw [c0, c1, c2, Fin.sum_univ_three, Fin.sum_univ_three, Fin.sum_univ_three,
      Fin.sum_univ_three]
    change _ = (b 0 * p 0 + b 1 * p 1 + b 2 * p 2) * (a 0 * q 0 + a 1 * q 1 + a 2 * q 2) -
      (b 0 * q 0 + b 1 * q 1 + b 2 * q 2) * (a 0 * p 0 + a 1 * p 1 + a 2 * p 2)
    linear_combination ((b 1 * a 2 - b 2 * a 1) * (p 1 * q 2 - p 2 * q 1) +
      (b 2 * a 0 - b 0 * a 2) * (p 2 * q 0 - p 0 * q 2) +
      (b 0 * a 1 - b 1 * a 0) * (p 0 * q 1 - p 1 * q 0)) * inv_mul_cancel₀ hq
  choose w hw using h
  exact ⟨w, hw⟩

end

end MathlibExt.HelicityManifold
