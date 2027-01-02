import QOU.Transcendental.MathlibExt.GaussLinking.CrossingLocal

/-!
# The jump of the potential when a curve passes under another one

Let `γ s₀ - η t` lie on the ray `-ℝ≥0 N` exactly for the finitely many `t ∈ T`, each crossing being
transversal. Then the potential `cpot N b η (γ s)` has a limit from each side of `s₀`, and the two
limits differ by `4π` times the sum over `T` of the signs of `N · (γ' × η')` (`cpot_jump`).

Archimedean step: T2 jump of the potential at a crossing
-/

open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

namespace MathlibExt.GaussLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- For small `δ` the intervals `[t - δ, t + δ]`, `t ∈ T`, are disjoint and inside `(0, b)`. -/
lemma exists_radius {b : ℝ} {T : Finset ℝ} (hT : ∀ t ∈ T, t ∈ Ioo 0 b) {ρ : ℝ → ℝ}
    (hρ : ∀ t ∈ T, 0 < ρ t) : ∃ δ > 0, (∀ t ∈ T, δ < ρ t ∧ 0 < t - δ ∧ t + δ < b) ∧
      ∀ t ∈ T, ∀ t' ∈ T, t ≠ t' → 2 * δ < |t - t'| := by
  have h1 : ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ t ∈ T, δ < ρ t ∧ 0 < t - δ ∧ t + δ < b := by
    refine (Finset.eventually_all _).2 fun t ht => Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
    obtain ⟨h2, h3⟩ := hT t ht
    filter_upwards [gt_mem_nhds (hρ t ht), gt_mem_nhds h2, gt_mem_nhds (sub_pos.2 h3)]
      with δ e1 e2 e3 using ⟨e1, by linarith, by linarith⟩
  have h2 : ∀ᶠ δ in 𝓝[>] (0 : ℝ), ∀ t ∈ T, ∀ t' ∈ T, t ≠ t' → 2 * δ < |t - t'| := by
    refine (Finset.eventually_all _).2 fun t _ => (Finset.eventually_all _).2 fun t' _ => ?_
    by_cases h : t = t'
    · exact Filter.Eventually.of_forall fun _ h' => absurd h h'
    · refine Filter.Eventually.filter_mono nhdsWithin_le_nhds ?_
      filter_upwards [gt_mem_nhds (half_pos (abs_pos.2 (sub_ne_zero.2 h)))] with δ e1 _
      linarith
  obtain ⟨δ, ⟨h3, h4⟩, h5⟩ := ((h1.and h2).and self_mem_nhdsWithin).exists
  exact ⟨δ, h5, h3, h4⟩

theorem cpot_jump {a b : ℝ} {γ η : ℝ → E3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η)
    (hd : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) {N : E3} (hN : N ⬝ᵥ N = 1) {s₀ : ℝ}
    (hs₀ : s₀ ∈ Ioo 0 a) {T : Finset ℝ} (hTne : T.Nonempty)
    (hT : ∀ t ∈ Icc 0 b, γ s₀ - η t ∉ U N ↔ t ∈ T) (hTb : ∀ t ∈ T, t ∈ Ioo 0 b)
    (hγd : DifferentiableAt ℝ γ s₀) (hηd : ∀ t ∈ T, DifferentiableAt ℝ η t)
    (hx : ∀ t ∈ T, N ⬝ᵥ (deriv γ s₀ ⨯₃ deriv η t) ≠ 0) :
    (∀ᶠ s in 𝓝[≠] s₀, γ s ∈ V N b η) ∧ ∃ R L : ℝ,
      Tendsto (fun s => cpot N b η (γ s)) (𝓝[>] s₀) (𝓝 R) ∧
      Tendsto (fun s => cpot N b η (γ s)) (𝓝[<] s₀) (𝓝 L) ∧
      R - L = 4 * π * ∑ t ∈ T, (SignType.sign (N ⬝ᵥ (deriv γ s₀ ⨯₃ deriv η t)) : ℝ) := by
  have hs₀' : s₀ ∈ Icc 0 a := Ioo_subset_Icc_self hs₀
  have hγc : ContinuousAt γ s₀ := (hγ.cont s₀ hs₀').continuousAt (Icc_mem_nhds hs₀.1 hs₀.2)
  -- a second direction that is admissible at `γ s₀`
  have hNU : N ∈ U N := by
    change 0 < nrm N + N ⬝ᵥ N
    rw [hN]; linarith [nrm_nonneg N]
  obtain ⟨M, hMU, hM, hMV⟩ := hη.exists_dir (hd s₀ hs₀') (isOpen_U N) ⟨N, hNU⟩
    fun r hr c hc => U_cone hr hc
  have hNM : 0 < 1 + N ⬝ᵥ M := one_add_pos hM hMU
  have hNM1 : N ⬝ᵥ M < 1 := by
    refine dot_lt_one hN hM ?_
    rintro rfl
    obtain ⟨t, ht⟩ := hTne
    have h1 := Ioo_subset_Icc_self (hTb t ht)
    exact (hT t h1).2 ht (hMV t h1)
  obtain ⟨C, hC, B', hB'⟩ := hη.ex
  -- the local jump at each crossing
  have hloc := fun t (ht : t ∈ T) => by
    have h1 := Ioo_subset_Icc_self (hTb t ht)
    have hne := hd s₀ hs₀' t h1
    have hc := (hT t h1).2 ht
    have hsr := sign_ratio (r := γ s₀ - η t) hN hM hNM hNM1 (sub_ne_zero.2 hne) hc (hx t ht)
    have him : (dtrans N M (γ s₀ - η t) (deriv γ s₀) / dtrans N M (γ s₀ - η t) (-deriv η t)).im ≠ 0 :=
      fun h0 => by
        have h2 := hsr.2
        rw [h0, sign_zero, eq_comm, sign_eq_zero_iff] at h2
        exact hx t ht h2
    exact winding_jump (c := fun s t => trans N M (γ s - η t))
      (c' := fun s t => dtrans N M (γ s - η t) (-deriv η t)) hsr.1 him
      (trans_expand (M := M) hN hγd.hasDerivAt (hηd t ht).hasDerivAt hne hc) hC
  choose! ρ hρ hρ0 hjump using hloc
  obtain ⟨δ, hδ, hδT, hδd⟩ := exists_radius hTb hρ
  let I : ℝ → Set ℝ := fun t => Ioc (t - δ) (t + δ)
  let Ic : ℝ → Set ℝ := fun t => Icc (t - δ) (t + δ)
  let K : Set ℝ := Ioc 0 b \ ⋃ t ∈ T, I t
  let Kc : Set ℝ := Icc 0 b \ ⋃ t ∈ T, Ioo (t - δ) (t + δ)
  have hIb : ∀ t ∈ T, I t ⊆ Ioc 0 b := fun t ht u hu =>
    ⟨(hδT t ht).2.1.trans hu.1, hu.2.trans (hδT t ht).2.2.le⟩
  have hIcb : ∀ t ∈ T, Ic t ⊆ Icc 0 b := fun t ht u hu =>
    ⟨(hδT t ht).2.1.le.trans hu.1, hu.2.trans (hδT t ht).2.2.le⟩
  have hIm : MeasurableSet (⋃ t ∈ T, I t) := T.measurableSet_biUnion fun t _ => measurableSet_Ioc
  have hKm : MeasurableSet K := measurableSet_Ioc.diff hIm
  have hKc : IsCompact Kc := isCompact_Icc.diff (isOpen_biUnion fun t _ => isOpen_Ioo)
  have hKK : K ⊆ Kc := fun u hu => ⟨Ioc_subset_Icc_self hu.1, fun h => hu.2 (by
    obtain ⟨t, ht, h2⟩ := mem_iUnion₂.1 h
    exact mem_iUnion₂.2 ⟨t, ht, Ioo_subset_Ioc_self h2⟩)⟩
  have hKN : ∀ u ∈ Kc, γ s₀ - η u ∈ U N := fun u hu => by
    by_contra h
    exact hu.2 (mem_iUnion₂.2 ⟨u, (hT u hu.1).1 h, by constructor <;> linarith⟩)
  have hpair : (T : Set ℝ).PairwiseDisjoint I := fun t ht t' ht' hne => by
    refine Set.disjoint_left.2 fun u hu hu' => ?_
    have h1 := hδd t ht t' ht' hne
    rcases lt_abs.1 h1 with h | h <;> linarith [hu.1, hu.2, hu'.1, hu'.2]
  -- near `s₀`
  have evM : ∀ᶠ s in 𝓝 s₀, γ s ∈ V M b η := hγc.eventually ((hη.isOpen_V M).mem_nhds hMV)
  have evI : ∀ᶠ s in 𝓝 s₀, s ∈ Icc 0 a := Icc_mem_nhds hs₀.1 hs₀.2
  have evK : ∀ᶠ s in 𝓝 s₀, ∀ u ∈ Kc, γ s - η u ∈ U N := by
    have hS : IsCompact ((fun u => γ s₀ - η u) '' Kc) :=
      hKc.image_of_continuousOn (continuousOn_const.sub (hη.cont.mono diff_subset))
    obtain ⟨ε, hε, hεU⟩ := hS.exists_cthickening_subset_open (isOpen_U N)
      (by rintro _ ⟨u, hu, rfl⟩; exact hKN u hu)
    filter_upwards [hγc (Metric.ball_mem_nhds _ hε)] with s hs u hu
    refine hεU (Metric.mem_cthickening_of_dist_le _ (γ s₀ - η u) ε _ ⟨u, hu, rfl⟩ ?_)
    rw [dist_sub_right]; exact (Metric.mem_ball.1 hs).le
  have evT : ∀ᶠ s in 𝓝[≠] s₀, ∀ t ∈ T, ∀ u ∈ Ic t, γ s - η u ∈ U N := by
    refine (Finset.eventually_all _).2 fun t ht => ?_
    have h1 : ∀ᶠ s in 𝓝 s₀, |s - s₀| < ρ t := Metric.ball_mem_nhds s₀ (hρ t ht)
    filter_upwards [h1.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with s e1 e2 u hu
    by_contra h
    refine hρ0 t ht s u e1 ?_ e2 (trans_eq_zero hN h)
    exact (abs_le.2 ⟨by linarith [hu.1], by linarith [hu.2]⟩).trans_lt (hδT t ht).1
  have evV : ∀ᶠ s in 𝓝[≠] s₀, γ s ∈ V N b η := by
    filter_upwards [evK.filter_mono nhdsWithin_le_nhds, evT] with s e1 e2 u hu
    by_cases h : u ∈ ⋃ t ∈ T, Ioo (t - δ) (t + δ)
    · obtain ⟨t, ht, h2⟩ := mem_iUnion₂.1 h
      exact e2 t ht u (Ioo_subset_Icc_self h2)
    · exact e1 u ⟨hu, h⟩
  refine ⟨evV, ?_⟩
  -- the integral of the logarithmic derivative near a crossing
  let Λ : ℝ → ℝ → ℝ := fun t s =>
    (∫ u in I t, dtrans N M (γ s - η u) (-deriv η u) / trans N M (γ s - η u)).im
  have hlim : ∀ t ∈ T, ∃ R L : ℝ, Tendsto (Λ t) (𝓝[>] s₀) (𝓝 R) ∧ Tendsto (Λ t) (𝓝[<] s₀) (𝓝 L) ∧
      R - L = -(2 * π * SignType.sign (N ⬝ᵥ (deriv γ s₀ ⨯₃ deriv η t))) := by
    intro t ht
    have h1 := Ioo_subset_Icc_self (hTb t ht)
    have hsr := sign_ratio (r := γ s₀ - η t) hN hM hNM hNM1 (sub_ne_zero.2 (hd s₀ hs₀' t h1))
      ((hT t h1).2 ht) (hx t ht)
    rw [← hsr.2]
    have hcs : ∀ u, ContinuousAt (fun s => trans N M (γ s - η u)) s₀ := fun u =>
      ContinuousAt.comp (g := trans N M) (f := fun s => γ s - η u)
        (continuous_trans N M).continuousAt (hγc.sub continuousAt_const)
    refine hjump t ht δ hδ (hδT t ht).1 (Eventually.of_forall fun s => ?_) ?_ ?_ (hcs _) (hcs _)
    · exact (continuous_trans N M).comp_continuousOn
        (continuousOn_const.sub (hη.cont.mono (hIcb t ht)))
    · filter_upwards [evI] with s hs u hu
      have hu' : u ∈ Ioo 0 b := ⟨(hδT t ht).2.1.trans hu.1.1, hu.1.2.trans (hδT t ht).2.2⟩
      exact hasDerivAt_trans N M (((hB' u ⟨hu', hu.2⟩).1.hasDerivAt).const_sub (γ s))
        (sub_ne_zero.2 (hd s hs u (Ioo_subset_Icc_self hu')))
    · filter_upwards [evT, evM.filter_mono nhdsWithin_le_nhds] with s e1 e2
      exact (hη.dlog_data hN hM hNM isCompact_Icc (hIcb t ht) (e1 t ht)
        (fun u hu => e2 u (hIcb t ht hu)) measurableSet_Ioc Ioc_subset_Icc_self (hIb t ht)).1
  choose! R L hR hL hRL using hlim
  -- the regular part of the potential
  let A : ℝ → ℝ := fun s => (∫ u in K, monoField N (γ s - η u) ⬝ᵥ deriv η u) +
    ∑ t ∈ T, ∫ u in I t, monoField M (γ s - η u) ⬝ᵥ deriv η u
  have hA : ContinuousAt A s₀ := by
    refine ContinuousAt.add ?_ (tendsto_finset_sum _ fun t ht => ?_)
    · exact ContinuousAt.comp (f := γ)
        (g := fun y => ∫ u in K, monoField N (y - η u) ⬝ᵥ deriv η u)
        (hη.part_data hKc diff_subset hKN hKm hKK diff_subset).2 hγc
    · exact ContinuousAt.comp (f := γ)
        (g := fun y => ∫ u in I t, monoField M (y - η u) ⬝ᵥ deriv η u)
        (hη.part_data isCompact_Icc (hIcb t ht) (fun u hu => hMV u (hIcb t ht hu))
          measurableSet_Ioc Ioc_subset_Icc_self (hIb t ht)).2 hγc
  have hsplit : ∀ᶠ s in 𝓝[≠] s₀, cpot N b η (γ s) = A s + ∑ t ∈ T, -(2 * Λ t s) := by
    filter_upwards [evV, evT, evM.filter_mono nhdsWithin_le_nhds] with s e1 e2 e3
    have hint : IntegrableOn (fun u => monoField N (γ s - η u) ⬝ᵥ deriv η u) (Ioc 0 b) :=
      (hη.part_data isCompact_Icc subset_rfl e1 measurableSet_Ioc Ioc_subset_Icc_self
        subset_rfl).1.self_of_nhds
    have h1 : cpot N b η (γ s) = (∫ u in K, monoField N (γ s - η u) ⬝ᵥ deriv η u) +
        ∑ t ∈ T, ∫ u in I t, monoField N (γ s - η u) ⬝ᵥ deriv η u := by
      rw [← integral_biUnion_finset T (fun t _ => measurableSet_Ioc) hpair
        fun t ht => hint.mono_set (hIb t ht)]
      have h2 : (⋃ t ∈ T, I t) ⊆ Ioc 0 b := iUnion₂_subset hIb
      have h3 := setIntegral_sdiff hIm hint h2
      rw [h3, sub_add_cancel]
      rfl
    rw [h1, add_assoc, ← Finset.sum_add_distrib]
    congr 1
    refine Finset.sum_congr rfl fun t ht => ?_
    have h4 := (hη.dlog_data hN hM hNM isCompact_Icc (hIcb t ht) (e2 t ht)
      (fun u hu => e3 u (hIcb t ht hu)) measurableSet_Ioc Ioc_subset_Icc_self (hIb t ht)).2
    change Λ t s = _ at h4
    rw [h4]; ring
  have hgt : 𝓝[>] s₀ ≤ 𝓝[≠] s₀ := nhdsWithin_mono _ fun s (hs : s₀ < s) => hs.ne'
  have hlt : 𝓝[<] s₀ ≤ 𝓝[≠] s₀ := nhdsWithin_mono _ fun s (hs : s < s₀) => hs.ne
  refine ⟨A s₀ + ∑ t ∈ T, -(2 * R t), A s₀ + ∑ t ∈ T, -(2 * L t), ?_, ?_, ?_⟩
  · refine Tendsto.congr' (EventuallyEq.symm (hgt hsplit)) ((hA.tendsto.mono_left nhdsWithin_le_nhds).add
      (tendsto_finset_sum _ fun t ht => ((hR t ht).const_mul 2).neg))
  · refine Tendsto.congr' (EventuallyEq.symm (hlt hsplit)) ((hA.tendsto.mono_left nhdsWithin_le_nhds).add
      (tendsto_finset_sum _ fun t ht => ((hL t ht).const_mul 2).neg))
  · rw [add_sub_add_left_eq_sub, ← Finset.sum_sub_distrib, Finset.mul_sum]
    refine Finset.sum_congr rfl fun t ht => ?_
    linarith [hRL t ht]

end MathlibExt.GaussLinking
