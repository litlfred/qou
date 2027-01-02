import QOU.Transcendental.MathlibExt.HelicityManifold.Partition.SmoothOneMfderiv

/-!
# Partitions of unity in boxes: `smoothOne_product`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `smoothOne_product`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The derivative of a product is a one-form of class `C¹`. -/
lemma smoothOne_product {ρ f : M → ℝ} {β θ : OneForm I M} (hθ : SmoothOne θ) (hβ : SmoothOne β)
    (hr : ∀ x, HasMFDerivAt I 𝓘(ℝ, ℝ) ρ x (θ x)) (hf : ∀ x, HasMFDerivAt I 𝓘(ℝ, ℝ) f x (β x)) :
    SmoothOne (I := I) fun x => ρ x • β x + f x • θ x := fun x₀ v => by
  have h1 := (contDiffOn_primitive hθ hr x₀).of_le (n := 2) (m := 1) (by norm_num)
  have h2 := (contDiffOn_primitive hβ hf x₀).of_le (n := 2) (m := 1) (by norm_num)
  exact (h1.mul (hβ x₀ v)).add (h2.mul (hθ x₀ v))

end

end MathlibExt.HelicityManifold
