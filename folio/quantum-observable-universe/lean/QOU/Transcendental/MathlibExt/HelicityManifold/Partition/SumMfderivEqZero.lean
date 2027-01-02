import QOU.Transcendental.MathlibExt.HelicityManifold.Partition.SmoothOneProduct

/-!
# Partitions of unity in boxes: `sum_mfderiv_eq_zero`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `sum_mfderiv_eq_zero`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

omit [IsManifold I ∞ M] in
/-- Finitely many functions that add up to one near a point have derivatives with sum zero. -/
lemma sum_mfderiv_eq_zero {ι : Type*} {F : Finset ι} {ρ : ι → M → ℝ}
    {θ : ι → OneForm I M} (hr : ∀ i x, HasMFDerivAt I 𝓘(ℝ, ℝ) (ρ i) x (θ i x)) {x : M}
    (h1 : ∀ᶠ y in 𝓝 x, ∑ i ∈ F, ρ i y = 1) (v : TangentSpace I x) : ∑ i ∈ F, θ i x v = 0 := by
  have hs : ∀ G : Finset ι, HasMFDerivAt I 𝓘(ℝ, ℝ) (fun y => ∑ i ∈ G, ρ i y) x
      (∑ i ∈ G, θ i x : TangentSpace I x →L[ℝ] ℝ) := fun G => by
    induction G using Finset.cons_induction_on with
    | empty =>
      simp only [Finset.sum_empty]
      exact hasMFDerivAt_const (I := I) (I' := 𝓘(ℝ, ℝ)) (0 : ℝ) x
    | cons i G hi ih =>
      have e : (fun y => ∑ j ∈ Finset.cons i G hi, ρ j y) = ρ i + fun y => ∑ j ∈ G, ρ j y :=
        funext fun y => Finset.sum_cons hi
      rw [e, Finset.sum_cons]
      exact (hr i x).add ih
  have h2 : HasMFDerivAt I 𝓘(ℝ, ℝ) (fun y => ∑ i ∈ F, ρ i y) x
      (0 : TangentSpace I x →L[ℝ] ℝ) :=
    (hasMFDerivAt_const (I := I) (I' := 𝓘(ℝ, ℝ)) (1 : ℝ) x).congr_of_eventuallyEq h1
  have h3 := congrArg (fun T : TangentSpace I x →L[ℝ] ℝ => T v)
    (hasMFDerivAt_unique (hs F) h2)
  simpa [ContinuousLinearMap.sum_apply] using h3

end

end MathlibExt.HelicityManifold
