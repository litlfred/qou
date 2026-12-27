import QOU.Transcendental.MathlibExt.KhesinClosed.Families.AeAffine

/-!
# Families of curves that start at the points of the manifold: `gauge_affine`

One step towards `fam_orbit`; see `Families.lean`.

Archimedean step: T1 gauge_affine
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {P : Type*}
variable {m : M} {a b : P → M → ℝ → M}

omit [MeasurableSpace M] in
/-- The speed of a curve that is run through at another speed. -/
lemma gauge_affine {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {c c' : ℝ → M} (hc : PiecewiseC1 I c 1) {C : ℝ}
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C) {α β : ℝ} (hα : α ≠ 0) {A : Set ℝ}
    (hA : IsOpen A) (hm : ∀ t ∈ A, α * t + β ∈ Icc (0 : ℝ) 1) (he : ∀ t ∈ A, c' t = c (α * t + β)) :
    ∀ᵐ t : ℝ, t ∈ A → ℓ (c' t) (vel c' t) ≤ |α| * C := by
  filter_upwards [ae_affine (h.and (ae_mdifferentiableAt_of_piecewise hc)) hα β] with t h1 ht
  have e : c' =ᶠ[𝓝 t] fun t => c (α * t + β) := by
    filter_upwards [hA.mem_nhds ht] with r hr using he r hr
  refine (gauge_vel_congr ℓ e).trans_le ?_
  rw [vel_comp_affine (h1.2 (hm t ht)), hℓ.smul]
  exact mul_le_mul_of_nonneg_left (h1.1 (hm t ht)) (abs_nonneg _)

end

end MathlibExt.KhesinClosed
