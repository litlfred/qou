import QOU.Transcendental.MassTheory.MobiusMutualChannel
import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra

/-!
# `MobiusMutualChannel`, step 2 of 25: `mutualIntegrand_intervalIntegrable`

Split from `QOU.Transcendental.MassTheory.MobiusMutualChannel` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mutualIntegrand_intervalIntegrable
-/

set_option autoImplicit false


namespace QOU

open MeasureTheory
namespace LinkEmbedding
variable {M : Type*} {n : ℕ}

/-- **The mutual integrand is interval-integrable.**

    Bounded (by `mutualIntegrand_le_of_uniformSeparation`) and measurable on a
    finite interval. This is the statement `QOU.MobiusEnergy` says it cannot
    make — and it costs no analysis beyond the uniform gap, because the mutual
    channel has no diagonal. -/
theorem mutualIntegrand_intervalIntegrable (L : LinkEmbedding M n)
    {δ : ℝ} (hδ : HasUniformSeparation L δ) {i j : Fin n} (hij : i ≠ j)
    (s a b : ℝ)
    (hmeas : Measurable fun t => L.mutualIntegrand i j s t) :
    IntervalIntegrable (fun t => L.mutualIntegrand i j s t) volume a b := by
  apply IntervalIntegrable.mono_fun (intervalIntegrable_const (c := 1 / δ ^ 2))
    hmeas.aestronglyMeasurable
  refine Filter.Eventually.of_forall fun t => ?_
  have hnn := L.mutualIntegrand_nonneg_of_ne hij s t
  simp only [Real.norm_eq_abs, abs_of_nonneg hnn,
    abs_of_nonneg (by positivity : (0:ℝ) ≤ 1 / δ ^ 2)]
  exact L.mutualIntegrand_le_of_uniformSeparation hδ hij s t

/-- The **inner pair energy** at fixed `s`: an honest `intervalIntegral` of the
    mutual integrand over the second component's parameter. -/
noncomputable def innerPairEnergy (L : LinkEmbedding M n) (i j : Fin n)
    (s : ℝ) : ℝ :=
  ∫ t in (0:ℝ)..1, L.mutualIntegrand i j s t

end LinkEmbedding

end QOU
