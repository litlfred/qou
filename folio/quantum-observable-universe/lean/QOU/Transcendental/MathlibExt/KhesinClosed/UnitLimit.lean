import QOU.Transcendental.MathlibExt.KhesinClosed.UnitLimit.AeFloor

/-!
# The mean linking number of long orbits

There are legs, a middle point and one integrable function `Q` with integral `∫ α(ξ)`, such that for
almost all large times almost all pairs of orbits, closed through the middle point, have a linking
number, and these numbers, divided by the product of the times, converge to `Q` in `L¹`
(`exists_unit_limit`).

Archimedean step: T3 exists_unit_limit mean ergodic theorem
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

/-- **The mean linking number of long orbits.** -/
theorem exists_unit_limit [SimplyConnectedSpace M] [IsFiniteMeasure ν] {ξ : Field I M}
    {g : ℝ → M → M} (h : IsFieldOn I μ ξ) (hν : IsVolumeMeasure μ ν) (hg : IsFlow ξ g) :
    ∃ (c : M → M → ℝ → M) (Q : M × M → ℝ), IsPathSystem I c ∧ Integrable Q (ν.prod ν) ∧
      (∀ α, IsPotential μ ξ α → ∫ p, Q p ∂(ν.prod ν) = ∫ x, α x (ξ x) ∂ν) ∧
      (∀ᶠ T : ℝ × ℝ in large, ∀ᵐ p ∂(ν.prod ν), ∃ n,
        Link μ (unitOrbit g c T.1 p.1) (unitOrbit g c T.2 p.2) n) ∧
      ∀ N : ℝ × ℝ → M × M → ℝ, (∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), ∀ n : ℤ,
        Link μ (unitOrbit g c T.1 p.1) (unitOrbit g c T.2 p.2) n → N T p = n) →
        (∀ᶠ T in large, AEStronglyMeasurable (N T) (ν.prod ν)) ∧
          Tendsto (fun T : ℝ × ℝ => n1 (ν.prod ν) fun p => N T p / (T.1 * T.2) - Q p) large
            (𝓝 0) := by
  have hμ := h.volume
  have hI := h.interior
  obtain ⟨k, ρ, hk, hρ, htip⟩ := exists_good_legs hI hμ hν
  have pr := flow_pres h hν hg
  have gm : Measurable fun q : ℝ × M => g q.1 q.2 := (continuous_flow_manifold h hν hg).measurable
  obtain ⟨z₁, z₂, hz⟩ := exists_pair_ne R3
  obtain ⟨A, B, m1, m2⟩ := exists_middle hρ.tip_meas htip gm pr z₁ z₂
  obtain ⟨Λ, hΛ, hΛn, C, hC⟩ := error_mean hk hρ hI hμ hν h hg A B hz
  obtain ⟨Q, hQ, hQi, hlim⟩ := exists_mean_limit (φ := Prod.map (g 1) id) (ψ := Prod.map id (g 1))
    ((pr 1).prod (MeasurePreserving.id ν)) ((MeasurePreserving.id ν).prod (pr 1)) hΛ
  have hps := isPathSystem_midPath (I := I) (k := k) (ρ := ρ) (ν := ν) hI hk hρ A B
  -- the good times
  have hgood : ∀ᶠ T : ℝ × ℝ in large, 0 < T.1 ∧ 0 < T.2 ∧ (⌊T.1⌋₊ : ℝ) ≠ T.1 ∧
      (⌊T.2⌋₊ : ℝ) ≠ T.2 ∧ ∀ᵐ p ∂(ν.prod ν), ∀ i j, Apart (crv g k ρ A B z₁ T.1 ⌊T.1⌋₊ i p.1)
        (crv g k ρ A B z₂ T.2 ⌊T.2⌋₊ j p.2) := by
    have q1 : ∀ {P : ℝ → Prop}, (∀ᵐ t : ℝ, P t) → ∀ᵐ T : ℝ × ℝ, P T.1 := fun h =>
      Measure.quasiMeasurePreserving_fst.ae h
    have q2 : ∀ {P : ℝ → Prop}, (∀ᵐ t : ℝ, P t) → ∀ᵐ T : ℝ × ℝ, P T.2 := fun h =>
      Measure.quasiMeasurePreserving_snd.ae h
    have t1 : ∀ᶠ T : ℝ × ℝ in large, 0 < T.1 ∧ 0 < T.2 := by
      have : ∀ᶠ T : ℝ × ℝ in atTop ×ˢ atTop, 0 < T.1 ∧ 0 < T.2 :=
        (eventually_gt_atTop 0).prod_mk (eventually_gt_atTop 0)
      exact this.filter_mono inf_le_left
    have t2 : ∀ {P : ℝ × ℝ → Prop}, (∀ᵐ T, P T) → ∀ᶠ T in large, P T := fun h =>
      Filter.Eventually.filter_mono inf_le_right h
    filter_upwards [t1, t2 (q1 ae_floor), t2 (q2 ae_floor), t2 (q1 m1), t2 (q2 m1), t2 m2]
      with T e1 e2 e3 e4 e5 e6
    refine ⟨e1.1, e1.2, e2, e3, ae_apart_crv hI hμ hν hk hρ h hg hz ?_ ?_ e6 _ _⟩
    · filter_upwards [e4] with x hx t ht using (hx t ht).2
    · filter_upwards [e5] with x hx t ht using (hx t ht).1
  have hgs : ∀ p x, PiecewiseC1 I (orb g p x) 1 := fun p x => by
    have h1 : ContDiff ℝ 1 fun t : ℝ => p * t := by fun_prop
    exact ⟨∅, fun s t _ _ _ _ => (((isCurve_flow hg x).contMDiff h.smooth h.interior).comp
      h1.contMDiff).contMDiffOn⟩
  have hcm := isPath_midPath hk hρ A B
  have lo : ∀ {T : ℝ}, 0 < T → ∀ x, IsLoop I (unitOrbit g (midPath k ρ A B) T x) := fun hT x =>
    isLoop_unitOrbit hg.zero hcm hT (hgs _ _)
  have hex : ∀ᶠ T : ℝ × ℝ in large, ∀ᵐ p ∂(ν.prod ν), ∃ n, Link μ
      (unitOrbit g (midPath k ρ A B) T.1 p.1) (unitOrbit g (midPath k ρ A B) T.2 p.2) n := by
    filter_upwards [hgood] with T ⟨a1, a2, _, _, a5⟩
    filter_upwards [a5] with p h1
    have m₁ := unitOrbit_mem (S := trc g k ρ A B z₁ T.1 ⌊T.1⌋₊ p.1) a1 (fun x y => (hcm x y).1)
      (mem_trc (Sum.inr 0) p.1) (mem_trc (Sum.inr 2) p.1)
    have m₂ := unitOrbit_mem (S := trc g k ρ A B z₂ T.2 ⌊T.2⌋₊ p.2) a2 (fun x y => (hcm x y).1)
      (mem_trc (Sum.inr 0) p.2) (mem_trc (Sum.inr 2) p.2)
    refine exists_link hI hμ (lo a1 _) (lo a2 _) fun s hs t ht e => ?_
    obtain ⟨i, s', hs', e1⟩ := mem_iUnion.1 (m₁ s hs)
    obtain ⟨j, t', ht', e2⟩ := mem_iUnion.1 (m₂ t ht)
    exact h1 i j s' hs' t' ht' (e1.trans (e.trans e2.symm))
  have mo : ∀ (T s : ℝ), Measurable fun x => unitOrbit g (midPath k ρ A B) T x s := fun T s => by
    unfold unitOrbit closedOrbit
    split_ifs
    · exact gm.comp (measurable_const.prodMk measurable_id)
    · exact hps.measurable.comp (((pr T).measurable.prodMk measurable_id).prodMk measurable_const)
  refine ⟨midPath k ρ A B, Q, hps, hQ, fun α hα => ?_, hex, fun N hN => ?_⟩
  · rw [hQi]; exact mean_eq_helicity hk hρ h hν hg hα hz hΛ hΛn
  have hme : ∀ᶠ T in large, AEStronglyMeasurable (N T) (ν.prod ν) := by
    filter_upwards [hN, hex, hgood] with T b1 b2 ⟨a1, a2, _⟩
    obtain ⟨L, hL, hLn, -⟩ := exists_linkFun hI hμ (Z := M × M)
      (X := fun p => unitOrbit g (midPath k ρ A B) T.1 p.1)
      (Y := fun p => unitOrbit g (midPath k ρ A B) T.2 p.2)
      (fun t _ => (mo _ t).comp measurable_fst) (fun t _ => (mo _ t).comp measurable_snd)
      (fun p => lo a1 _) fun p => lo a2 _
    refine hL.aestronglyMeasurable.congr ?_
    filter_upwards [b1, b2] with p c1 ⟨n, hn⟩
    rw [c1 n hn, hLn p n hn]
  refine ⟨hme, hlim large N C inf_le_left ?_⟩
  filter_upwards [hme, hN, hgood] with T b1 b2 ⟨a1, a2, a3, a4, a5⟩
  exact ⟨b1, hC T a1 a2 a3 a4 a5 (N T) b2⟩

end

end MathlibExt.KhesinClosed
