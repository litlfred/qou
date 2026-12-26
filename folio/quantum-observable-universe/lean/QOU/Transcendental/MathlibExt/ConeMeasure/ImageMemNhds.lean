import QOU.Transcendental.MathlibExt.ConeMeasure.ContinuousSquare

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units, step 4 of 11: `image_mem_nhds`

The overview is in `QOU.Transcendental.MathlibExt.ConeMeasure`.

Archimedean step: T3 `HermitianSquares.image_mem_nhds`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

/-- **The map `g ↦ g g*` is open at `1`.** -/
theorem image_mem_nhds {N : Set Aˣ} (hN : N ∈ 𝓝 1) : square '' N ∈ 𝓝 (1 : Herm A) := by
  obtain ⟨r, V, hV, h1, hr, hr'⟩ := exists_sqrt (A := A)
  obtain ⟨u, hu⟩ := (hr' 1 h1).2
  have hu₁ : (u : A) * u = 1 := by
    have h := congrArg Subtype.val (hr' 1 h1).1
    rwa [coe_sq, ← hu, coe_one] at h
  have hu₂ : star (u : A) = u := by
    rw [hu]
    exact (r 1).2
  have hc : ContinuousAt (fun x => (r x : A) * u) 1 :=
    ((continuous_subtype_val.continuousAt.comp ((hr.continuousOn).continuousAt (hV.mem_nhds h1)))).mul
      continuousAt_const
  have hN' : (Units.val '' N : Set A) ∈ 𝓝 ((r 1 : A) * u) := by
    rw [← hu, hu₁]
    exact (Units.isOpenEmbedding_val (R := A)).image_mem_nhds.2 hN
  filter_upwards [hc hN', hV.mem_nhds h1] with x hx hxV
  obtain ⟨g, hg, hgx⟩ := hx
  refine ⟨g, hg, Subtype.ext ((sandwich_one (g : A)).trans ?_)⟩
  have h₁ : (r x : A) * r x = x := by rw [← coe_sq, (hr' x hxV).1]
  change (g : A) = r x * u at hgx
  rw [hgx, star_mul, hu₂, show star (r x : A) = r x from (r x).2, mul_assoc, ← mul_assoc (u : A), hu₁,
    one_mul, h₁]

end MathlibExt.HermitianSquares
