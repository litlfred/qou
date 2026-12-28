import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicLimit.ExistsCompare

/-!
# Shortest geodesics give the same limit

The linking numbers of the orbits, closed by shortest geodesics, and those of the orbits, closed by
the paths through a middle point, are both near the double sum of the linking numbers of the unit
loops through two points of a chart. One pair of points is good for both
(`exists_compare`). So both numbers have the same limit (`geodesic_limit`).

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
variable [CompactSpace M] [SimplyConnectedSpace M] [IsFiniteMeasure ν]
  {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M} {c : M → M → ℝ → M} {G : Metric2 I M}
variable (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hν : IsVolumeMeasure μ ν) (h : IsFieldOn I μ ξ)
  (hg : IsFlow ξ g) (hG : IsMetric G) (hc : IsGeodesicSystem G c)
include hk hρ hν h hg hG hc

/-- **Shortest geodesics give the same limit.** -/
theorem geodesic_limit {A B : R3} {Q : M × M → ℝ} (hQ : Integrable Q (ν.prod ν))
    (hex : ∀ᶠ T : ℝ × ℝ in large, ∀ᵐ p ∂(ν.prod ν), ∃ n,
      Link μ (unitOrbit g (midPath k ρ A B) T.1 p.1) (unitOrbit g (midPath k ρ A B) T.2 p.2) n)
    (hlim : ∀ N : ℝ × ℝ → M × M → ℝ, (∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), ∀ n : ℤ,
        Link μ (unitOrbit g (midPath k ρ A B) T.1 p.1) (unitOrbit g (midPath k ρ A B) T.2 p.2) n →
          N T p = n) → (∀ᶠ T in large, AEStronglyMeasurable (N T) (ν.prod ν)) ∧
          Tendsto (fun T : ℝ × ℝ => n1 (ν.prod ν) fun p => N T p / (T.1 * T.2) - Q p) large (𝓝 0))
    {N' : ℝ × ℝ → M × M → ℝ} (hN' : ∀ᶠ T : ℝ × ℝ in large, ∀ᵐ p ∂(ν.prod ν), ∃ n : ℤ,
      Link μ (unitOrbit g c T.1 p.1) (unitOrbit g c T.2 p.2) n ∧ N' T p = n) :
    (∀ᶠ T in large, AEStronglyMeasurable (N' T) (ν.prod ν)) ∧
      Tendsto (fun T : ℝ × ℝ => n1 (ν.prod ν) fun p => N' T p / (T.1 * T.2) - Q p) large
        (𝓝 0) := by
  have hI := h.interior
  have hμ := h.volume
  have hgs := piecewise_orb h hg
  have hps := isPathSystem_midPath (I := I) (ν := ν) hI hk hρ A B
  -- the linking numbers for the paths through a middle point
  have hv : ∀ (T : ℝ × ℝ) (p : M × M), ∃ v : ℝ, 0 < T.2 → ∀ n : ℤ,
      Link μ (unitOrbit g (midPath k ρ A B) T.1 p.1) (unitOrbit g (midPath k ρ A B) T.2 p.2) n →
        v = n := fun T p => by
    by_cases h1 : ∃ n, Link μ (unitOrbit g (midPath k ρ A B) T.1 p.1)
      (unitOrbit g (midPath k ρ A B) T.2 p.2) n
    · obtain ⟨n, hn⟩ := h1
      exact ⟨n, fun hT m hm => congrArg _ (Link.unique hI hμ
        (isLoop_unitOrbit hg.zero hps.path hT (hgs T.2 p.2)) hn hm)⟩
    · exact ⟨0, fun _ n hn => absurd ⟨n, hn⟩ h1⟩
  choose N hN using hv
  obtain ⟨mN, tN⟩ := hlim N (large_pos.mono fun T hT => Eventually.of_forall fun p =>
    hN T p hT.2)
  have t2 : ∀ {P : ℝ × ℝ → Prop}, (∀ᵐ T, P T) → ∀ᶠ T in large, P T := fun h =>
    Filter.Eventually.filter_mono inf_le_right h
  have f1 := t2 (Measure.quasiMeasurePreserving_fst.ae ae_floor)
  have f2 := t2 (Measure.quasiMeasurePreserving_snd.ae ae_floor)
  have mN' : ∀ᶠ T in large, AEStronglyMeasurable (N' T) (ν.prod ν) := by
    filter_upwards [hN', large_pos] with T h1 hT
    exact aesm_linking hν h hg hc.path hc.measurable hT.1 hT.2 h1
  refine ⟨mN', ?_⟩
  obtain ⟨K, hK, cmp⟩ := exists_compare hk hρ hν h hg hG hc A B
  have t1 : Tendsto (fun T : ℝ × ℝ => T.1) large atTop := tendsto_fst.mono_left inf_le_left
  have t2 : Tendsto (fun T : ℝ × ℝ => T.2) large atTop := tendsto_snd.mono_left inf_le_left
  have b1 : Tendsto (fun T : ℝ × ℝ => ENNReal.ofReal
      (K.toReal * (1 + T.1 + T.2) / (T.1 * T.2))) large (𝓝 0) := by
    have i1 := tendsto_inv_atTop_zero.comp t1
    have i2 := tendsto_inv_atTop_zero.comp t2
    have h := (((i1.mul i2).add i2).add i1).const_mul K.toReal
    simp only [mul_zero, add_zero] at h
    rw [← ENNReal.ofReal_zero]
    refine ENNReal.tendsto_ofReal (h.congr' ?_)
    filter_upwards [large_pos] with T ⟨h1, h2⟩
    simp only [Function.comp_apply]
    field_simp
  have hsum := tN.add b1
  simp only [add_zero] at hsum
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hsum
    (Eventually.of_forall fun _ => zero_le _) ?_
  filter_upwards [mN, mN', large_pos, f1, f2, hex, hN'] with T m1 m2 ⟨p1, p2⟩ h1 h2 h3 h4
  have h5 := cmp T.1 T.2 p1 p2 h1 h2 (N T) (N' T) m1 m2 (h3.mono fun p ⟨n, hn⟩ =>
    ⟨n, hn, hN T p p2 n hn⟩) h4
  have e : (fun p => N' T p / (T.1 * T.2) - Q p) = fun p =>
      (N T p / (T.1 * T.2) - Q p) + (T.1 * T.2)⁻¹ * (N' T p - N T p) := by
    funext p; field_simp; ring
  rw [e]
  refine (n1_add_le (((continuous_id.div_const _).comp_aestronglyMeasurable m1).sub hQ.1)).trans
      (add_le_add le_rfl ?_)
  rw [n1_const_mul, Real.enorm_eq_ofReal (by positivity)]
  refine (mul_le_mul_right h5 _).trans (le_of_eq ?_)
  rw [div_eq_inv_mul, ENNReal.ofReal_mul (by positivity), ENNReal.ofReal_mul ENNReal.toReal_nonneg,
    ENNReal.ofReal_toReal hK]

end

end MathlibExt.KhesinClosed
