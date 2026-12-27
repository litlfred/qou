import QOU.Transcendental.MathlibExt.KhesinClosed.ApartPaths.AeConeOff

/-!
# Orbits with random cone points do not meet

If the paths that close almost all pairs of orbits do not meet, then for almost all pairs of cone
points the curves of almost all pairs of orbits do not meet (`ae_apart_random`).

Archimedean step: T2 a `C¹` curve has volume zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {c : M → M → ℝ → M}
variable (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hν : IsVolumeMeasure μ ν) (h : IsFieldOn I μ ξ)
  (hg : IsFlow ξ g) (hc : ∀ x y, IsPath I (c x y) x y)
  (hcm : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2)
include hk hρ hν h hg hc hcm
variable {π : Measure M} [IsProbabilityMeasure π] {C : ℝ≥0∞} (hC : C ≠ ⊤) (hπ : Rand ν k 1 C π)
include hC hπ

/-- **Almost all pairs of cone points are good.** -/
theorem ae_apart_random {T₁ T₂ : ℝ}
    (bb : ∀ᵐ p ∂(ν.prod ν), Apart (c (g T₁ p.1) p.1) (c (g T₂ p.2) p.2)) (N₁ N₂ : ℕ) :
    ∀ᵐ w ∂(π.prod π), coo k 1 w.1 ≠ coo k 1 w.2 ∧ ∀ᵐ p ∂(ν.prod ν), ∀ i j,
      Apart (crvP g c (cone k ρ (coo k 1 w.1)) T₁ N₁ i p.1)
        (crvP g c (cone k ρ (coo k 1 w.2)) T₂ N₂ j p.2) := by
  have h1 := ae_cone_off hk hν h hg hc hcm hC hπ T₁
  have h2 := ae_cone_off hk hν h hg hc hcm hC hπ T₂
  have h3 := ae_coo_ne h.interior h.volume hν hk hC hπ
  filter_upwards [h3, Measure.quasiMeasurePreserving_fst.ae h2,
    Measure.quasiMeasurePreserving_snd.ae h1] with w a1 a2 a3
  exact ⟨a1, ae_apart_crvP hk hρ hν h hg hc hcm a1 a3 a2 bb N₁ N₂⟩

end

end MathlibExt.KhesinClosed
