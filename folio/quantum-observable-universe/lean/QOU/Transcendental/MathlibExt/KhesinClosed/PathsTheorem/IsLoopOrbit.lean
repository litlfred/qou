import QOU.Transcendental.MathlibExt.KhesinClosed.PathsTheorem.PiecewiseOrb

/-!
# Khesin's Theorem 2.5 for suitable paths: `isLoop_orbit`

One step towards `khesin_paths`; see `PathsTheorem.lean`.

Archimedean step: T3 isLoop_orbit
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}
  {ξ : Field I M} {g : ℝ → M → M}

lemma isLoop_orbit (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) {c : M → M → ℝ → M}
    (hc : ∀ x y, IsPath I (c x y) x y) {T : ℝ} (hT : 0 < T) (x : M) :
    IsLoop I (unitOrbit g c T x) := isLoop_unitOrbit hg.zero hc hT (piecewise_orb h hg _ _)

end

end

end MathlibExt.KhesinClosed
