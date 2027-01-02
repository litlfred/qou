import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation.Defs

/-!
# The linking integral of a cone and a curve in `ℝ⁴` under deformations: `continuousOn_comb`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation`.

Archimedean step: T2 `continuousOn_comb`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

section Deform

variable {a b : ℝ} {x y : ℝ → E4} {p : E4} {A B D : Coef}

lemma continuousOn_comb {P : Type*} [TopologicalSpace P] {S : Set P} {f g h : ℝ → ℝ → ℝ} (hf : Continuous fun q : ℝ × ℝ => f q.1 q.2)
    (hg : Continuous fun q : ℝ × ℝ => g q.1 q.2) (hh : Continuous fun q : ℝ × ℝ => h q.1 q.2) {σ ρ s t : P → ℝ} (hσ : Continuous σ)
    (hρ : Continuous ρ) (hx : ContinuousOn (fun q => x (s q)) S) (hy : ContinuousOn (fun q => y (t q)) S) :
    ContinuousOn (fun q => comb x y p f g h (σ q) (ρ q) (s q) (t q)) S := by
  have c := hσ.prodMk hρ
  exact (((hf.comp c).continuousOn.smul hx).sub ((hg.comp c).continuousOn.smul hy)).add ((hh.comp c).continuousOn.smul continuousOn_const)

end Deform

end QOU.FluidDynamics.S3
