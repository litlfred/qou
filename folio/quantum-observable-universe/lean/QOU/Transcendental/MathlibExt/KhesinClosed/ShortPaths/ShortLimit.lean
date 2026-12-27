import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.ShortBox
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.BoxError
import QOU.Transcendental.MathlibExt.KhesinClosed.UnitLimit.ExistsGoodLegs
import QOU.Transcendental.MathlibExt.KhesinClosed.MeanOfSums
import QOU.Transcendental.MathlibExt.KhesinClosed.MeanHelicity
import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicLimit.AesmLinking
import QOU.Transcendental.MathlibExt.KhesinClosed.PathsTheorem.OrbitLinkingIff

/-!
# The mean linking number of orbits closed by short paths: `short_limit`

Fix a linking form `K` with the bound `1/r²`. The orbit box of `K`, divided by `T₁ T₂`, has an
`L¹` limit `Q` (`box_error_mean` and the mean ergodic theorem), and `∫ Q` is the helicity. For
any short paths, the linking number of the closed orbits differs from the orbit box by at most the
integral of `|K|` over the path strips (`enorm_sub_boxInt_le`); short paths make that `o(T₁ T₂)`
in the mean. So the linking numbers divided by `T₁ T₂` tend to the same `Q`, whatever the short
paths are.

Archimedean step: T3 the mean ergodic theorem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- The short-path counts tend to the limit `Q` of the orbit sums of the linking numbers `Λ` of the
cone-leg loops. -/
theorem meanLimit_of_box [SimplyConnectedSpace M] [IsFiniteMeasure ν] {ξ : Field I M}
    {g : ℝ → M → M} (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g)
    {G : Metric2 I M} (hG : IsMetric G) {K : Kernel I M} (hK : IsLinkingForm μ ν K)
    (hKb : HasInverseSquareBound G K) {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
    (hk : SmoothChart I k) (hρ : Legs I ν k ρ) {z₁ z₂ : R3} (hz : z₁ ≠ z₂) {Λ : M × M → ℝ}
    (hΛn : ∀ p, ∀ n : ℤ, Link μ (legLoop g (cone k ρ z₁) 1 p.1) (legLoop g (cone k ρ z₂) 1 p.2) n →
      Λ p = n) {Q : M × M → ℝ} (hQ : Integrable Q (ν.prod ν))
    (hlim : ∀ (l : Filter (ℝ × ℝ)) (N : ℝ × ℝ → M × M → ℝ) (C : ℝ), l ≤ atTop ×ˢ atTop →
      (∀ᶠ T in l, AEStronglyMeasurable (N T) (ν.prod ν) ∧
        n1 (ν.prod ν) (fun x => N T x - orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ T x) ≤
          ENNReal.ofReal (C * (1 + T.1 + T.2))) →
      Tendsto (fun T : ℝ × ℝ => n1 (ν.prod ν) fun x => N T x / (T.1 * T.2) - Q x) l (𝓝 0))
    {c : M → M → ℝ → M} {N : ℝ × ℝ → M × M → ℤ} (hsp : IsShortPaths ν K g c)
    (hN : ∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), OrbitLinking μ g c T p (N T p)) :
    MeanLimit ν N Q := by
  have hμ := h.volume
  have hI := h.interior
  obtain ⟨C, hC⟩ := box_error_mean hk hρ hI hμ hν h hg hG hK hKb hz hΛn
  have gm : Measurable fun q : ℝ × M => g q.1 q.2 := (continuous_flow_manifold h hν hg).measurable
  have hξ : SmoothField 0 ξ := fun x₀ => (h.smooth x₀).of_le (by simp)
  have hbm : ∀ T : ℝ × ℝ, Measurable fun p => boxInt K ξ g T p := fun T =>
    ((measurable_fbox (hK.measurable ξ ξ hξ hξ) gm).stronglyMeasurable.integral_prod_right'
      (ν := volume.restrict (Icc 0 T.1 ×ˢ Icc 0 T.2))).measurable
  have tpos : ∀ᶠ T : ℝ × ℝ in large, 0 < T.1 ∧ 0 < T.2 :=
    ((eventually_gt_atTop 0).prod_mk (eventually_gt_atTop 0)).filter_mono inf_le_left
  have hbox : Tendsto (fun T : ℝ × ℝ =>
      n1 (ν.prod ν) fun p => boxInt K ξ g T p / (T.1 * T.2) - Q p) large (𝓝 0) :=
    hlim large _ C inf_le_left (by
      filter_upwards [tpos] with T hT using ⟨(hbm T).aestronglyMeasurable, hC T hT.1.le hT.2.le⟩)
  have hme : ∀ᶠ T in large, AEStronglyMeasurable (fun p => (N T p : ℝ)) (ν.prod ν) := by
    filter_upwards [tpos, hN] with T hT hn
    exact aesm_linking hν h hg hsp.path hsp.measurable hT.1 hT.2 (by
      filter_upwards [hn] with p hp
      exact ⟨N T p, (orbitLinking_iff h hg hsp.path hT.1 hT.2 p _).1 hp, rfl⟩)
  refine ⟨hme, ?_⟩
  have hsum := hsp.small.add hbox
  rw [add_zero] at hsum
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hsum
    (Eventually.of_forall fun _ => zero_le _) ?_
  filter_upwards [tpos, hN] with T hT hn
  have hTT : 0 < T.1 * T.2 := mul_pos hT.1 hT.2
  set D := (Icc 0 (T.1 + 1) ×ˢ Icc 0 (T.2 + 1)) \ (Icc (0 : ℝ) T.1 ×ˢ Icc (0 : ℝ) T.2)
  set r : ℝ≥0∞ := (ENNReal.ofReal (T.1 * T.2))⁻¹
  have pt : ∀ᵐ p ∂(ν.prod ν), ‖(N T p : ℝ) / (T.1 * T.2) - Q p‖ₑ ≤
      absInt K (closedOrbit g c T.1 p.1) (closedOrbit g c T.2 p.2) D * r +
        ‖boxInt K ξ g T p / (T.1 * T.2) - Q p‖ₑ := by
    filter_upwards [hn] with p hp
    have e := enorm_sub_boxInt_le hK hg hT.1 hT.2 (x := p.1) (y := p.2)
      (isLoop_unitOrbit hg.zero hsp.path hT.1 (piecewise_orb h hg _ _))
      (isLoop_unitOrbit hg.zero hsp.path hT.2 (piecewise_orb h hg _ _)) hp
    calc ‖(N T p : ℝ) / (T.1 * T.2) - Q p‖ₑ
        = ‖((N T p : ℝ) - boxInt K ξ g T p) * (T.1 * T.2)⁻¹ +
            (boxInt K ξ g T p / (T.1 * T.2) - Q p)‖ₑ := by congr 1; ring
      _ ≤ _ := enorm_add_le _ _
      _ ≤ _ := by
        refine add_le_add_right ?_ _
        rw [enorm_mul, Real.enorm_of_nonneg (inv_nonneg.2 hTT.le), ENNReal.ofReal_inv_of_pos hTT]
        exact mul_le_mul_right' e _
  have hB : AEMeasurable (fun p => ‖boxInt K ξ g T p / (T.1 * T.2) - Q p‖ₑ) (ν.prod ν) :=
    (((hbm T).aemeasurable.div_const _).sub hQ.aemeasurable).enorm
  refine (lintegral_mono_ae pt).trans (le_of_eq ?_)
  rw [lintegral_add_right' _ hB, lintegral_mul_const' _ _
    (ENNReal.inv_ne_top.2 (ENNReal.ofReal_pos.2 hTT).ne'), ← div_eq_mul_inv]
  rfl

/-- **The mean linking number of orbits closed by short paths**: one limit `Q` for every choice of
short paths, with `∫ Q` the helicity. -/
theorem short_limit [SimplyConnectedSpace M] [IsFiniteMeasure ν] {ξ : Field I M}
    {g : ℝ → M → M} (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g)
    {G : Metric2 I M} (hG : IsMetric G) {K : Kernel I M} (hK : IsLinkingForm μ ν K)
    (hKb : HasInverseSquareBound G K) :
    ∃ Q : M × M → ℝ, Integrable Q (ν.prod ν) ∧
      (∀ α, IsPotential μ ξ α → ∫ p, Q p ∂(ν.prod ν) = ∫ x, α x (ξ x) ∂ν) ∧
      ∀ (c : M → M → ℝ → M) (N : ℝ × ℝ → M × M → ℤ), IsShortPaths ν K g c →
        (∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), OrbitLinking μ g c T p (N T p)) → MeanLimit ν N Q := by
  obtain ⟨k, ρ, hk, hρ, -⟩ := exists_good_legs h.interior h.volume hν
  obtain ⟨z₁, z₂, hz⟩ := exists_pair_ne R3
  obtain ⟨Λ, hΛ, hΛn, -⟩ := error_mean hk hρ h.interior h.volume hν h hg 0 0 hz
  have pr := flow_pres h hν hg
  obtain ⟨Q, hQ, hQi, hlim⟩ := exists_mean_limit (φ := Prod.map (g 1) id)
    (ψ := Prod.map id (g 1)) ((pr 1).prod (MeasurePreserving.id ν))
    ((MeasurePreserving.id ν).prod (pr 1)) hΛ
  exact ⟨Q, hQ, fun α hα => by rw [hQi]; exact mean_eq_helicity hk hρ h hν hg hα hz hΛ hΛn,
    fun c N hsp hN => meanLimit_of_box h hν hg hG hK hKb hk hρ hz hΛn hQ hlim hsp hN⟩

end

end MathlibExt.KhesinClosed
