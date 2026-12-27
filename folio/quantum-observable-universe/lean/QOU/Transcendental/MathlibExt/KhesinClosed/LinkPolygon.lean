import QOU.Transcendental.MathlibExt.KhesinClosed.LinkPolygon.MeanLadder

/-!
# Linking numbers with random polygons

Let `𝒜` be a set of loops with bounded speeds. For the loops of `𝒜` near a net there are, with a
probability that is bounded below, polygons for which the linking number is bounded
(`Net.pol_link`). So the linking number of a loop `a` in `𝒜` with a loop `b` of bounded speed is
bounded by the absolute Gauss integrals of `a` and the pieces of `b`, and by the swing of `a` around
finitely many points of `b` (`Net.class_le`).

Archimedean step: T1 Markov's inequality
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

namespace Net

variable [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] [MeasurableSpace M]
  [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
  {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')
  {K' : ℕ} {hK' : 0 < K'} {d' δ' ε' : ℝ} {x' : Fin K' → M}
  {l' κ' : Fin K' → OpenPartialHomeomorph M R3} {r r' : Fin K' → ℝ}
  (N' : Net I hK' d' δ' ε' x' l' κ' r r')
include hI hμ hν N N'

/-- **Many polygons have a bounded linking number** with the loops near a net. -/
theorem pol_link {𝒜 : Set (ℝ → M)} (h𝒜 : Loops I 𝒜) : ∃ C g : ℝ≥0∞, C ≠ ⊤ ∧ g ≠ 0 ∧ g ≠ ⊤ ∧
    ∀ a ∈ 𝒜, NearNet d' δ' x' a → ∃ G : Set (Fin K → M), g ≤ ranV ν x δ G ∧ ∀ v ∈ G,
      ∀ n : ℤ, Link μ (pol hK l ρ v) a n → ENNReal.ofReal |(n : ℝ)| ≤ C := by
  haveI := N.prob hI hμ hν
  haveI : IsProbabilityMeasure (ranV ν x δ) := by unfold ranV; infer_instance
  by_cases h0 : ∃ a₀ ∈ 𝒜, NearNet d' δ' x' a₀
  swap
  · exact ⟨0, 1, by simp, by simp, by simp, fun a ha hn => absurd ⟨a, ha, hn⟩ h0⟩
  obtain ⟨a₀, ha₀, na₀⟩ := h0
  obtain ⟨A, hA, hsp⟩ := h𝒜.piece_speed hK' N'
  obtain ⟨R, hR, hlad⟩ := N'.ladder_bound hI hμ A hA
  obtain ⟨C₁, hC₁, hmean⟩ := N.mean_ladder hI hμ hν N' A R hR
  have la₀ := h𝒜.loop a₀ ha₀
  -- the polygons with a bounded linking number with `a₀`
  let S : ℕ → Set (Fin K → M) := fun m =>
    {v | ∀ n : ℤ, Link μ (pol hK l ρ v) a₀ n → |(n : ℝ)| ≤ m}
  have hS : ⋃ m, S m = univ := eq_univ_of_forall fun v => by
    by_cases h1 : ∃ n : ℤ, Link μ (pol hK l ρ v) a₀ n
    · obtain ⟨n, hn⟩ := h1
      refine mem_iUnion.2 ⟨n.natAbs, fun n' hn' => ?_⟩
      rw [Link.unique hI hμ la₀ hn' hn, Nat.cast_natAbs, Int.cast_abs]
    · exact mem_iUnion.2 ⟨0, fun n hn => absurd ⟨n, hn⟩ h1⟩
  obtain ⟨m, hm⟩ : ∃ m, ranV ν x δ (S m) ≠ 0 := by
    by_contra h1
    push Not at h1
    have h2 := measure_iUnion_null h1
    rw [hS, measure_univ] at h2
    exact one_ne_zero h2
  set g := ranV ν x δ (S m) with hg
  have hg1 : g ≠ ⊤ := measure_ne_top _ _
  refine ⟨m + 2 * (C₁ + 1) / g, g / 2, by
    have := ENNReal.div_ne_top (x := 2 * (C₁ + 1)) (by finiteness) hm; finiteness,
    (ENNReal.div_pos hm (by norm_num)).ne', ENNReal.div_ne_top hg1 (by norm_num),
      fun a ha na => ?_⟩
  have la := h𝒜.loop a ha
  obtain ⟨F, hF, hFi, hFb⟩ := hmean a a₀ la.piecewise la₀.piecewise na na₀ (hsp a ha na)
    (hsp a₀ ha₀ na₀)
  have hae : ∀ᵐ v ∂(ranV ν x δ), (∀ j, v j ∈ Metric.ball (x j) δ) ∧
      (∀ j, Apart a (edgeP hK l ρ v j)) ∧ (∀ j, Apart a₀ (edgeP hK l ρ v j)) ∧
        ∀ i j, Apart (rungP κ' a a₀ i) (edgeP hK l ρ v j) := by
    filter_upwards [N.ae_good hI hμ hν, N.ae_edges_miss hI hμ hν la.piecewise,
      N.ae_edges_miss hI hμ hν la₀.piecewise, ae_all_iff.2 fun i =>
        N.ae_edges_miss hI hμ hν (piecewiseC1_cseg (N'.hκ i) (κ' i (a (grid K' i)))
          (κ' i (a₀ (grid K' i))))] with v h1 h2 h3 h4 using ⟨h1, h2, h3, h4⟩
  refine ⟨_, half_le_good hm hg1 hg.le hF hC₁ hFi hae, fun v hv n hn => ?_⟩
  obtain ⟨hvS, ⟨h1, h2, h3, h4⟩, h5⟩ := hv
  have lp := N.isLoop_pol h1
  obtain ⟨n', hn'⟩ := exists_link hI hμ lp la₀ (N.pol_apart h1 h3).symm
  refine (hlad _ a a₀ lp la la₀ na.at_grid na₀.at_grid (fun j t ht => N'.lb j (na.step j t ht))
    (fun j t ht => N'.lb j (na₀.step j t ht)) (hsp a ha na) (hsp a₀ ha₀ na₀)
      (N.pol_apart h1 h2).symm (N.pol_apart h1 h3).symm (fun i => (N.pol_apart h1 (h4 i)).symm)
        n n' hn hn').trans (add_le_add ?_ ((hFb v h1).trans h5))
  rw [← ENNReal.ofReal_natCast]
  exact ENNReal.ofReal_le_ofReal (hvS n' hn')

end Net

end

end MathlibExt.KhesinClosed
