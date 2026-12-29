import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicMean.MeanErrR

/-!
# The mean error for orbits that are closed by shortest geodesics: `exists_link_orbits`

One step towards `geodesic_error`; see `GeodesicMean.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {c : M → M → ℝ → M} {G : Metric2 I M}

omit [MeasurableSpace M] [BorelSpace M] in
/-- Closed orbits whose curves do not meet have a linking number. -/
lemma exists_link_orbits (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g)
    (hc : ∀ x y, IsPath I (c x y) x y) {C₁ C₂ : M → ℝ → M} {T₁ T₂ : ℝ} (hT₁ : 0 < T₁)
    (hT₂ : 0 < T₂) {N₁ N₂ : ℕ} {x y : M}
    (hd : ∀ i j, Apart (crvP g c C₁ T₁ N₁ i x) (crvP g c C₂ T₂ N₂ j y)) :
    ∃ n, Link μ (unitOrbit g c T₁ x) (unitOrbit g c T₂ y) n := by
  have hgs := piecewise_orb h hg
  refine exists_link h.interior h.volume (isLoop_unitOrbit hg.zero hc hT₁ (hgs T₁ x))
    (isLoop_unitOrbit hg.zero hc hT₂ (hgs T₂ y)) ?_
  have o1 := fun j => unitOrbit_mem (g := g) (c := c) (y := x)
    (S := {w' | ∀ t ∈ Icc (0 : ℝ) 1, w' ≠ crvP g c C₂ T₂ N₂ j y t}) hT₁
      (fun x y => (hc x y).1) (fun s hs t ht => hd (Sum.inr 0) j s hs t ht)
        fun s hs t ht => hd (Sum.inr 2) j s hs t ht
  intro s hs t ht e
  exact unitOrbit_mem (g := g) (c := c) (y := y)
    (S := {w' | unitOrbit g c T₁ x s ≠ w'}) hT₂ (fun x y => (hc x y).1)
      (fun t ht => o1 (Sum.inr 0) s hs t ht) (fun t ht => o1 (Sum.inr 2) s hs t ht) t ht e

end

end MathlibExt.KhesinClosed
