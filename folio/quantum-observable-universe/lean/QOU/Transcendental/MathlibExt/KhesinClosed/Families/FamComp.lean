import QOU.Transcendental.MathlibExt.KhesinClosed.Families.FamRev

/-!
# Families of curves that start at the points of the manifold: `Fam.comp`

One step towards `fam_orbit`; see `Families.lean`.

Archimedean step: T1 Fam.comp
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν₀ ν : Measure M} {P : Type*}
variable {m : M} {a b : P → M → ℝ → M}

/-- **Starting at the image under measure-preserving maps.** -/
theorem Fam2.comp (ha : Fam2 I ν₀ ν m a) {Q : Type*} (π : Q → P) {φ : Q → M → M}
    (hφ : ∀ q, MeasurePreserving (φ q) ν₀ ν₀) : Fam2 I ν₀ ν m fun q x => a (π q) (φ q x) where
  smooth := fun q x => ha.smooth _ _
  meas := fun q t ht => (ha.meas _ t ht).comp (hφ q).measurable
  spread := fun U hU => by
    obtain ⟨C, hC, h1⟩ := ha.spread U hU
    refine ⟨C, hC, fun q t ht => (h1 (π q) t ht).imp (fun h x => h _) fun h A hA => ?_⟩
    have h2 := (hφ q).measure_preimage ((ha.meas (π q) t ht) hA).nullMeasurableSet
    exact h2.le.trans (h A hA)
  misses := fun q e he hem => (hφ q).quasiMeasurePreserving.ae (ha.misses _ e he hem)
  speed := fun ℓ hℓ => by
    obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    exact ⟨C, hC, fun q x => h1 _ _⟩
  equi := fun ε hε => by
    obtain ⟨δ, hδ, h1⟩ := ha.equi ε hε
    exact ⟨δ, hδ, fun q x => h1 _ _⟩


/-- `Fam` is `Fam2` with one measure. -/
theorem Fam.comp (ha : Fam I ν m a) {Q : Type*} (π : Q → P) {φ : Q → M → M}
    (hφ : ∀ q, MeasurePreserving (φ q) ν ν) : Fam I ν m fun q x => a (π q) (φ q x) :=
  Fam2.comp ha π hφ

end

end MathlibExt.KhesinClosed
