import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicLimit.ExistsRand

/-!
# Shortest geodesics give the same limit: `apart_of_link`

One step towards `geodesic_limit`; see `GeodesicLimit.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}
  {k : OpenPartialHomeomorph M R3}

omit [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M] in
/-- The paths of two closed orbits that have a linking number do not meet. -/
lemma apart_of_link {g : ℝ → M → M} {c : M → M → ℝ → M} (hc : ∀ x y, c x y 0 = x) {T₁ T₂ : ℝ}
    (hT₁ : 0 < T₁) (hT₂ : 0 < T₂) {x y : M} {n : ℤ}
    (h : Link μ (unitOrbit g c T₁ x) (unitOrbit g c T₂ y) n) :
    Apart (c (g T₁ x) x) (c (g T₂ y) y) := fun s hs t ht e => by
  have p : ∀ {T : ℝ}, 0 < T → ∀ s ∈ Icc (0 : ℝ) 1,
      T / (T + 1) + s * (1 - T / (T + 1)) ∈ Icc (0 : ℝ) 1 := fun {T} hT s hs => by
    have h0 : 0 < T + 1 := by linarith
    have h1 := (div_lt_one h0).2 (lt_add_one T)
    have h2 := div_pos hT h0
    constructor <;> nlinarith [hs.1, hs.2]
  refine h.1 _ (p hT₁ s hs) _ (p hT₂ t ht) ?_
  have e1 := unitOrbit_right (g := g) hT₁ hc x s hs
  have e2 := unitOrbit_right (g := g) hT₂ hc y t ht
  exact e1.trans (e.trans e2.symm)

end

end MathlibExt.KhesinClosed
