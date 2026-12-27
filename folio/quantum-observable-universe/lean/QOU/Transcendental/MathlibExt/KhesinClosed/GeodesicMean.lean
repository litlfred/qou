import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicMean.ErrorPoint

/-!
# The mean error for orbits that are closed by shortest geodesics

The linking number of two orbits, closed by shortest geodesics, differs from the double sum of the
linking numbers of the unit loops through two random points by a function whose mean, over the
orbits and the random points, is at most `C (1 + S + T)` (`geodesic_error`).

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
variable (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hν : IsVolumeMeasure μ ν) (h : IsFieldOn I μ ξ)
  (hg : IsFlow ξ g) (hG : IsMetric G) (hc : IsGeodesicSystem G c)
  {π : Measure M} [IsProbabilityMeasure π] {C : ℝ≥0∞} (hC : C ≠ ⊤) (hπ : Rand ν k 1 C π)
include hk hρ hν h hg hG hc hC hπ

/-- **The error is at most `C (1 + S + T)` in the mean** over the orbits and the cone points. -/
theorem geodesic_error : ∃ K : ℝ≥0∞, K ≠ ⊤ ∧ ∀ T₁ T₂ : ℝ, 0 < T₁ → 0 < T₂ →
    (⌊T₁⌋₊ : ℝ) ≠ T₁ → (⌊T₂⌋₊ : ℝ) ≠ T₂ →
    (∀ᵐ p ∂(ν.prod ν), Apart (c (g T₁ p.1) p.1) (c (g T₂ p.2) p.2)) →
      ∃ Φ : M × M → ℝ≥0∞, Measurable Φ ∧
        ∫⁻ w, Φ w ∂(π.prod π) ≤ K * ENNReal.ofReal (1 + T₁ + T₂) ∧
        ∀ᵐ w ∂(π.prod π), coo k 1 w.1 ≠ coo k 1 w.2 ∧ ∀ Λ : M × M → ℝ,
          (∀ p, ∀ n : ℤ, Link μ (legLoop g (cone k ρ (coo k 1 w.1)) 1 p.1)
            (legLoop g (cone k ρ (coo k 1 w.2)) 1 p.2) n → Λ p = n) →
          ∀ N : M × M → ℝ, (∀ᵐ p ∂(ν.prod ν), ∀ n : ℤ, Link μ (unitOrbit g c T₁ p.1)
            (unitOrbit g c T₂ p.2) n → N p = n) →
          n1 (ν.prod ν) (fun p => N p - orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ
            (T₁, T₂) p) ≤ Φ w := by
  have hI := h.interior
  have hμ := h.volume
  have pr := flow_pres h hν hg
  obtain ⟨D, hD0, hD⟩ := geodesic_bounded (ν := ν) hI hG hk hρ hc
  have X := mix_leg (G := G) hk hρ hμ hν h hg hC hπ hD0
  have Y := mix_err hk hρ hμ hν h hg hC hπ hG hc hD
  obtain ⟨C₀, F₀, hC₀, f₀⟩ := exists_link_bounds hI hμ hν hG X X
  obtain ⟨C₁, F₁, hC₁, f₁⟩ := exists_link_bounds hI hμ hν hG X Y
  obtain ⟨C₂, F₂, hC₂, f₂⟩ := exists_link_bounds hI hμ hν hG Y X
  obtain ⟨C₃, F₃, hC₃, f₃⟩ := exists_link_bounds hI hμ hν hG Y Y
  clear X Y
  refine ⟨C₀ + C₁ + C₂ + C₃, by finiteness, fun T₁ T₂ hT₁ hT₂ hn₁ hn₂ bb => ?_⟩
  have hγ : ∀ i : ℕ, MeasurePreserving (Prod.map (g i) id) (ν.prod π) (ν.prod π) := fun i =>
    (pr i).prod (MeasurePreserving.id π)
  obtain ⟨hR, iR⟩ := mean_errR hγ (fun i j => f₀.meas (tmI hT₁ hn₁ i) (tmI hT₂ hn₂ j))
    (fun i => f₁.meas (tmI hT₁ hn₁ i) T₂) (fun j => f₂.meas T₁ (tmI hT₂ hn₂ j)) (f₃.meas T₁ T₂)
      (fun i j => f₀.mean _ _) (fun i => f₁.mean _ _) (fun j => f₂.mean _ _) (f₃.mean _ _)
        (Nat.floor_le hT₁.le) (Nat.floor_le hT₂.le)
  obtain ⟨mΦ, iΦ⟩ := lintegral_four (ν := ν) (π := π) hR
  refine ⟨_, mΦ, iΦ.trans_le iR, ?_⟩
  filter_upwards [ae_apart_random hk hρ hν h hg hc.path hc.measurable hC hπ bb ⌊T₁⌋₊ ⌊T₂⌋₊]
    with w ⟨hne, hap⟩
  refine ⟨hne, fun Λ hΛ N hN => ?_⟩
  refine lintegral_mono_ae ?_
  have it : ∀ (n : ℕ) x, (g 1)^[n] x = g n x := fun n x => by
    rw [← flow_iterate h hg, mul_one]
  have hs : ∀ p, orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ (T₁, T₂) p =
      ∑ i ∈ Finset.range ⌊T₁⌋₊, ∑ j ∈ Finset.range ⌊T₂⌋₊,
        Λ (g (i : ℕ) p.1, g (j : ℕ) p.2) := fun p => by
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Prod.map_iterate, Prod.map_iterate, Function.iterate_id, Function.iterate_id]
    exact congrArg Λ (Prod.ext (it i p.1) (it j p.2))
  filter_upwards [hap, hN] with p h1 h2
  obtain ⟨n, hn⟩ := exists_link_orbits h hg hc.path hT₁ hT₂ h1
  rw [Real.enorm_eq_ofReal_abs, h2 n hn, hs]
  exact error_point hk hρ h hg hc.path f₀ f₁ f₂ f₃ hT₁ hT₂ hn₁ hn₂ h1 hΛ hn

end

end MathlibExt.KhesinClosed
