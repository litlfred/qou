import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread

/-!
# Families of curves that start at the points of the manifold: `ae_affine`

One step towards `fam_orbit`; see `Families.lean`.

Archimedean step: T1 ae_affine
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {P : Type*}

/-- A family of curves that is spread out off the point `m`. -/
structure Fam (I : ModelWithCorners ℝ KhesinCorrected.E3 H) {M : Type*} [MetricSpace M]
    [ChartedSpace H M] [MeasurableSpace M] (ν : Measure M) (m : M) {P : Type*}
    (a : P → M → ℝ → M) : Prop where
  smooth : ∀ p x, PiecewiseC1 I (a p x) 1
  meas : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun x => a p x t
  spread : ∀ U ∈ 𝓝 m, ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, (∀ x, a p x t ∈ U) ∨
    ∀ A, MeasurableSet A → ν {x | a p x t ∈ A} ≤ C * ν A
  misses : ∀ p, ∀ b : ℝ → M, PiecewiseC1 I b 1 → (∀ t ∈ Icc (0 : ℝ) 1, b t ≠ m) →
    ∀ᵐ x ∂ν, Apart (a p x) b
  speed : ∀ ℓ : Gauge I M, IsGauge ℓ → ∃ C : ℝ, 0 ≤ C ∧ ∀ p x, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
    ℓ (a p x t) (vel (a p x) t) ≤ C
  equi : ∀ ε > 0, ∃ δ > 0, ∀ p x, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, dist s t < δ →
    dist (a p x s) (a p x t) < ε

variable {m : M} {a b : P → M → ℝ → M}

omit [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] in
lemma ae_affine {p : ℝ → Prop} (h : ∀ᵐ t : ℝ, p t) {α : ℝ} (hα : α ≠ 0) (β : ℝ) :
    ∀ᵐ t : ℝ, p (α * t + β) := by
  have a1 : Measure.QuasiMeasurePreserving (fun s : ℝ => α * s) volume volume :=
    ⟨measurable_const_mul α, by
      rw [Real.map_volume_mul_left hα]; exact Measure.smul_absolutelyContinuous⟩
  exact ((measurePreserving_add_right volume β).quasiMeasurePreserving.comp a1).ae h

end

end MathlibExt.KhesinClosed
