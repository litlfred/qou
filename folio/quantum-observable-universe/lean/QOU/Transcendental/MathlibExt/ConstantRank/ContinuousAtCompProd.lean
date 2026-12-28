import QOU.Transcendental.MathlibExt.ConstantRank.InteriorImageEqEmpty

/-!
# The image of a map of constant rank, step 2 of 3: `continuousAt_comp_prod`

The overview is in `QOU.Transcendental.MathlibExt.ConstantRank`.

Archimedean step: T3 `MathlibExt.ConstantRank.continuousAt_comp_prod`
-/

namespace MathlibExt.ConstantRank

open Filter Topology Module MeasureTheory

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

omit [FiniteDimensional ℝ V] [FiniteDimensional ℝ E] in
theorem continuousAt_comp_prod {R N : Type*} [NormedAddCommGroup R] [NormedSpace ℝ R]
    [NormedAddCommGroup N] [NormedSpace ℝ N] (P : E →L[ℝ] R) (q : V →L[ℝ] N) {A : V → V →L[ℝ] E}
    {a : V} (hA : ContinuousAt A a) : ContinuousAt (fun b => (P.comp (A b)).prod q) a := by
  have h1 : (fun b => (P.comp (A b)).prod q) = fun b =>
      (((ContinuousLinearMap.inl ℝ R N).comp P).comp (A b)) +
        (ContinuousLinearMap.inr ℝ R N).comp q := by
    funext b
    ext v <;> simp
  rw [h1]
  exact ((ContinuousLinearMap.compL ℝ V E (R × N)
    ((ContinuousLinearMap.inl ℝ R N).comp P)).continuous.continuousAt.comp hA).add
      continuousAt_const

end MathlibExt.ConstantRank
