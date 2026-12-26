import QOU.Transcendental.MathlibExt.KhesinClosed.ChartTranslation

/-!
# Paths that move every small set into one place

Two families of paths that are spread out can be joined (`Moves.join`). So on a connected manifold
without boundary points every point has a neighbourhood that moves, along paths that are spread out,
into a given open set (`exists_moves`).

Archimedean step: T2 a chain of translations in charts
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- First the path of `τ`, then the path of `ρ`. -/
def joinPath {M : Type*} (τ ρ : ℝ → M → M) (s : ℝ) (x : M) : M :=
  if s ≤ 1 / 2 then τ (2 * s) x else ρ (2 * s - 1) (τ 1 x)

lemma joinPath_left {M : Type*} (τ ρ : ℝ → M → M) {s : ℝ} (hs : s ≤ 1 / 2) (x : M) :
    joinPath τ ρ s x = τ (2 * s) x := if_pos hs

lemma joinPath_right {M : Type*} {τ ρ : ℝ → M → M} {s : ℝ} (hs : 1 / 2 ≤ s) {x : M}
    (h : ρ 0 (τ 1 x) = τ 1 x) : joinPath τ ρ s x = ρ (2 * s - 1) (τ 1 x) := by
  rcases hs.lt_or_eq with h1 | h1
  · exact if_neg (not_le.2 h1)
  · subst h1
    rw [joinPath_left _ _ le_rfl]
    norm_num [h]

/-- The velocity of a path that is run through at another speed. -/
lemma vel_comp_affine {c : ℝ → M} {k d s : ℝ}
    (h : MDifferentiableAt 𝓘(ℝ, ℝ) I c (k * s + d)) :
    vel (I := I) (fun s => c (k * s + d)) s = k • vel (I := I) c (k * s + d) := by
  have h1 : HasFDerivAt (fun s : ℝ => k * s + d) ((1 : ℝ →L[ℝ] ℝ).smulRight k) s := by
    have := ((hasDerivAt_id s).const_mul k).add_const d
    simpa using this.hasFDerivAt
  have h2 := (h.hasMFDerivAt.comp s h1.hasMFDerivAt).mfderiv
  change (mfderiv 𝓘(ℝ, ℝ) I (c ∘ fun s => k * s + d) s) (1 : ℝ) = _
  rw [h2]
  change mfderiv 𝓘(ℝ, ℝ) I c (k * s + d) ((1 : ℝ) • k) = k • mfderiv 𝓘(ℝ, ℝ) I c (k * s + d) (1 : ℝ)
  rw [← map_smul]
  congr 1
  simp

lemma len_smul {G : Metric2 I M} {x : M} (k : ℝ) (v : TangentSpace I x) :
    len G x (k • v) = |k| * len G x v := by
  unfold len
  rw [map_smul, map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul, smul_eq_mul, ← mul_assoc,
    Real.sqrt_mul (mul_self_nonneg k), Real.sqrt_mul_self_eq_abs]

/-- A piecewise `C¹` curve is differentiable at almost every time. -/
lemma ae_mdifferentiableAt_of_piecewise {c : ℝ → M} {L : ℝ} (h : PiecewiseC1 I c L) :
    ∀ᵐ s : ℝ, s ∈ Icc 0 L → MDifferentiableAt 𝓘(ℝ, ℝ) I c s := by
  obtain ⟨S, hS⟩ := h
  have h0 : (volume : Measure ℝ) (({0, L} : Set ℝ) ∪ S) = 0 :=
    (((countable_singleton L).insert 0).union S.countable_toSet).measure_zero _
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h0] with s hs hsI
  have h1 : 0 < s := lt_of_le_of_ne hsI.1 fun h => hs (Or.inl (Or.inl h.symm))
  have h2 : s < L := lt_of_le_of_ne hsI.2 fun h => hs (Or.inl (Or.inr h))
  have hn : Ioo 0 L ∩ (S : Set ℝ)ᶜ ∈ 𝓝 s :=
    inter_mem (Ioo_mem_nhds h1 h2) (S.finite_toSet.isClosed.isOpen_compl.mem_nhds
      fun h => hs (Or.inr h))
  obtain ⟨u, v, ⟨hu, hv⟩, huv⟩ := mem_nhds_iff_exists_Ioo_subset.1 hn
  obtain ⟨u', hu', hu''⟩ := exists_between hu
  obtain ⟨v', hv', hv''⟩ := exists_between hv
  have hsub : Icc u' v' ⊆ Ioo u v := fun z hz => ⟨hu'.trans_le hz.1, hz.2.trans_lt hv''⟩
  have h3 := hS u' v' (huv (hsub ⟨le_rfl, (hu''.trans hv').le⟩)).1.1.le (hu''.trans hv')
    (huv (hsub ⟨(hu''.trans hv').le, le_rfl⟩)).1.2.le
    (disjoint_left.2 fun z hz => (huv (hsub (Ioo_subset_Icc_self hz))).2)
  exact (h3.contMDiffAt (Icc_mem_nhds hu'' hv')).mdifferentiableAt le_rfl

/-- A curve that is run through at another speed is piecewise `C¹`. -/
lemma contMDiffOn_affine {c : ℝ → M} {a b k d : ℝ} (hk : 0 < k)
    (h : ContMDiffOn 𝓘(ℝ, ℝ) I 1 c (Icc (k * a + d) (k * b + d))) :
    ContMDiffOn 𝓘(ℝ, ℝ) I 1 (fun s => c (k * s + d)) (Icc a b) := by
  have h2 : ContDiff ℝ 1 fun s : ℝ => k * s + d := by fun_prop
  refine h.comp h2.contMDiff.contMDiffOn fun s hs => ⟨?_, ?_⟩
  · have := mul_le_mul_of_nonneg_left hs.1 hk.le
    linarith
  · have := mul_le_mul_of_nonneg_left hs.2 hk.le
    linarith

/-- Two piecewise `C¹` paths, one after the other. -/
lemma piecewiseC1_join {τ ρ : ℝ → M → M} {x : M} (h1 : PiecewiseC1 I (fun s => τ s x) 1)
    (h2 : PiecewiseC1 I (fun s => ρ s (τ 1 x)) 1) (h0 : ρ 0 (τ 1 x) = τ 1 x) :
    PiecewiseC1 I (fun s => joinPath τ ρ s x) 1 := by
  obtain ⟨S, hS⟩ := h1
  obtain ⟨T, hT⟩ := h2
  refine ⟨S.image (fun s => s / 2) ∪ T.image (fun s => (s + 1) / 2) ∪ {1 / 2},
    fun s t hs hst ht hd => ?_⟩
  rw [disjoint_left] at hd
  have hhalf : ¬ (s < 1 / 2 ∧ 1 / 2 < t) := fun h => hd (mem_Ioo.2 h) (by simp)
  rcases le_or_gt t (1 / 2) with h | h
  · have h3 : ContMDiffOn 𝓘(ℝ, ℝ) I 1 (fun s => τ (2 * s + 0) x) (Icc s t) := by
      refine contMDiffOn_affine (c := fun s => τ s x) two_pos
        (hS _ _ (by linarith) (by linarith) (by linarith) (disjoint_left.2 fun z hz hzS => ?_))
      refine hd (a := z / 2) ⟨by linarith [hz.1], by linarith [hz.2]⟩ ?_
      simp only [Finset.coe_union, Finset.coe_image, Finset.coe_singleton]
      exact Or.inl (Or.inl ⟨z, hzS, rfl⟩)
    refine h3.congr fun z hz => ?_
    rw [joinPath_left _ _ (hz.2.trans h), add_zero]
  · have hs2 : 1 / 2 ≤ s := by by_contra h3; exact hhalf ⟨not_le.1 h3, h⟩
    have h3 : ContMDiffOn 𝓘(ℝ, ℝ) I 1 (fun s => ρ (2 * s + (-1)) (τ 1 x)) (Icc s t) := by
      refine contMDiffOn_affine (c := fun s => ρ s (τ 1 x)) two_pos
        (hT _ _ (by linarith) (by linarith) (by linarith) (disjoint_left.2 fun z hz hzS => ?_))
      refine hd (a := (z + 1) / 2) ⟨by linarith [hz.1], by linarith [hz.2]⟩ ?_
      simp only [Finset.coe_union, Finset.coe_image, Finset.coe_singleton]
      exact Or.inl (Or.inr ⟨z, hzS, rfl⟩)
    refine h3.congr fun z hz => ?_
    rw [joinPath_right (hs2.trans hz.1) h0, sub_eq_add_neg]

/-- The speed of a curve depends only on the curve near the time. -/
lemma len_vel_congr {G : Metric2 I M} {c c' : ℝ → M} {s : ℝ} (h : c =ᶠ[𝓝 s] c') :
    len G (c s) (vel c s) = len G (c' s) (vel c' s) := by
  have key : ∀ (p q : M) (D : ℝ →L[ℝ] E3), p = q →
      len G p (D 1 : TangentSpace I p) = len G q (D 1 : TangentSpace I q) := by
    rintro p _ D rfl; rfl
  unfold vel
  rw [h.mfderiv_eq]
  exact key _ _ (mfderiv 𝓘(ℝ, ℝ) I c' s) h.eq_of_nhds

/-- An affine change of time does not carry null sets of times to other sets. -/
lemma quasi_affine (d : ℝ) :
    Measure.QuasiMeasurePreserving (fun s : ℝ => 2 * s + d) volume volume := by
  have a1 : Measure.QuasiMeasurePreserving (fun s : ℝ => 2 * s) volume volume :=
    ⟨measurable_const_mul 2, by
      rw [Real.map_volume_mul_left two_ne_zero]
      exact Measure.smul_absolutelyContinuous⟩
  exact (measurePreserving_add_right volume d).quasiMeasurePreserving.comp a1

/-- The speed of two paths, one after the other. -/
lemma speed_join {G : Metric2 I M} {τ ρ : ℝ → M → M} {x : M} {C D : ℝ} (hC : 0 ≤ C) (hD : 0 ≤ D)
    (h0 : ρ 0 (τ 1 x) = τ 1 x) (h1 : PiecewiseC1 I (fun s => τ s x) 1)
    (h2 : PiecewiseC1 I (fun s => ρ s (τ 1 x)) 1)
    (h3 : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → len G (τ s x) (vel (fun s => τ s x) s) ≤ C)
    (h4 : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 →
      len G (ρ s (τ 1 x)) (vel (fun s => ρ s (τ 1 x)) s) ≤ D) :
    ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 →
      len G (joinPath τ ρ s x) (vel (fun s => joinPath τ ρ s x) s) ≤ 2 * (C + D) := by
  have f1 := (quasi_affine 0).ae (h3.and (ae_mdifferentiableAt_of_piecewise h1))
  have f2 := (quasi_affine (-1)).ae (h4.and (ae_mdifferentiableAt_of_piecewise h2))
  have f3 : ∀ᵐ s : ℝ, s ≠ 1 / 2 := by simp [ae_iff]
  filter_upwards [f1, f2, f3] with s g1 g2 g3 hs
  rcases lt_or_gt_of_ne g3 with h | h
  · have hs' : 2 * s + 0 ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hs.1], by linarith⟩
    have e : (fun s => joinPath τ ρ s x) =ᶠ[𝓝 s] fun s => τ (2 * s + 0) x := by
      filter_upwards [Iio_mem_nhds h] with z hz
      rw [joinPath_left _ _ (le_of_lt hz), add_zero]
    refine (len_vel_congr e).trans_le ?_
    rw [vel_comp_affine (c := fun s => τ s x) (g1.2 hs'), len_smul, abs_two]
    have := g1.1 hs'
    linarith
  · have hs' : 2 * s + (-1) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith [hs.2]⟩
    have e : (fun s => joinPath τ ρ s x) =ᶠ[𝓝 s] fun s => ρ (2 * s + (-1)) (τ 1 x) := by
      filter_upwards [Ioi_mem_nhds h] with z hz
      rw [joinPath_right (le_of_lt hz) h0, sub_eq_add_neg]
    refine (len_vel_congr e).trans_le ?_
    rw [vel_comp_affine (c := fun s => ρ s (τ 1 x)) (g2.2 hs'), len_smul, abs_two]
    have := g2.1 hs'
    linarith

variable [MeasurableSpace M] [BorelSpace M] {ν : Measure M}

/-- **Joining.** -/
theorem Moves.join {V V₂ W : Set M} {τ ρ : ℝ → M → M} (hV₂ : IsOpen V₂) (h1 : Moves I ν V V₂ τ)
    (h2 : Moves I ν V₂ W ρ) : Moves I ν V W (joinPath τ ρ) where
  zero := fun x hx => by
    rw [joinPath_left _ _ (by norm_num), mul_zero, h1.zero x hx]
  mem := fun x hx => by
    rw [joinPath_right (by norm_num) (h2.zero _ (h1.mem x hx))]
    norm_num
    exact h2.mem _ (h1.mem x hx)
  path := fun x hx => piecewiseC1_join (h1.path x hx) (h2.path _ (h1.mem x hx))
    (h2.zero _ (h1.mem x hx))
  cont := by
    have c1 : ContinuousOn (fun p : ℝ × M => joinPath τ ρ p.1 p.2) (Icc 0 (1 / 2) ×ˢ V) := by
      have : ContinuousOn (fun p : ℝ × M => τ (2 * p.1) p.2) (Icc 0 (1 / 2) ×ˢ V) :=
        h1.cont.comp (f := fun p : ℝ × M => (2 * p.1, p.2)) (by fun_prop) fun p hp =>
          ⟨⟨by linarith [hp.1.1], by linarith [hp.1.2]⟩, hp.2⟩
      exact this.congr fun p hp => joinPath_left _ _ hp.1.2 _
    have c2 : ContinuousOn (fun p : ℝ × M => joinPath τ ρ p.1 p.2) (Icc (1 / 2) 1 ×ˢ V) := by
      have c3 : ContinuousOn (fun p : ℝ × M => τ 1 p.2) (Icc (1 / 2) 1 ×ˢ V) :=
        h1.cont.comp (f := fun p : ℝ × M => (1, p.2)) (by fun_prop) fun p hp =>
          ⟨⟨zero_le_one, le_rfl⟩, hp.2⟩
      have : ContinuousOn (fun p : ℝ × M => ρ (2 * p.1 - 1) (τ 1 p.2)) (Icc (1 / 2) 1 ×ˢ V) :=
        h2.cont.comp (f := fun p : ℝ × M => (2 * p.1 - 1, τ 1 p.2))
          (ContinuousOn.prodMk (by fun_prop) c3) fun p hp =>
          ⟨⟨by linarith [hp.1.1], by linarith [hp.1.2]⟩, h1.mem _ hp.2⟩
      exact this.congr fun p hp => joinPath_right hp.1.1 (h2.zero _ (h1.mem _ hp.2))
    intro p hp
    have hU : Icc (0 : ℝ) 1 ×ˢ V = Icc 0 (1 / 2) ×ˢ V ∪ Icc (1 / 2) 1 ×ˢ V := by
      rw [← union_prod, Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)]
    have hout : ∀ (A : Set ℝ), IsClosed A → p.1 ∉ A → ContinuousWithinAt
        (fun p : ℝ × M => joinPath τ ρ p.1 p.2) (A ×ˢ V) p := fun A hA hpA => by
      refine continuousWithinAt_of_notMem_closure fun h => hpA ?_
      have := closure_mono (prod_mono_right (subset_univ V)) h
      rw [closure_prod_eq, hA.closure_eq] at this
      exact this.1
    rw [hU]
    refine ContinuousWithinAt.union ?_ ?_
    · by_cases h : p.1 ∈ Icc (0 : ℝ) (1 / 2)
      · exact c1 p ⟨h, hp.2⟩
      · exact hout _ isClosed_Icc h
    · by_cases h : p.1 ∈ Icc (1 / 2 : ℝ) 1
      · exact c2 p ⟨h, hp.2⟩
      · exact hout _ isClosed_Icc h
  spread := by
    obtain ⟨C, hC, h3⟩ := h1.spread
    obtain ⟨D, hD, h4⟩ := h2.spread
    refine ⟨C + C * D, ENNReal.add_ne_top.2 ⟨hC, ENNReal.mul_ne_top hC hD⟩, fun s hs A hA => ?_⟩
    rcases le_total s (1 / 2) with h | h
    · have e : V ∩ joinPath τ ρ s ⁻¹' A = V ∩ τ (2 * s) ⁻¹' A := by
        ext x
        simp only [mem_inter_iff, mem_preimage, joinPath_left _ _ h]
      rw [e]
      exact (h3 _ ⟨by linarith [hs.1], by linarith⟩ A hA).trans
        (mul_le_mul_right' le_self_add _)
    · have hs' : 2 * s - 1 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith [hs.2]⟩
      have hm : MeasurableSet (V₂ ∩ ρ (2 * s - 1) ⁻¹' A) := by
        have c3 : ContinuousOn (ρ (2 * s - 1)) V₂ :=
          h2.cont.comp (f := fun x : M => (2 * s - 1, x)) (by fun_prop) fun x hx => ⟨hs', hx⟩
        have h5 : Measurable (V₂.restrict (ρ (2 * s - 1))) := c3.restrict.measurable
        have h6 := (MeasurableEmbedding.subtype_coe hV₂.measurableSet).measurableSet_image.2 (h5 hA)
        convert h6 using 1
        ext u
        simp only [mem_inter_iff, mem_preimage, mem_image, Subtype.exists, restrict_apply]
        constructor
        · rintro ⟨a, b⟩; exact ⟨u, a, b, rfl⟩
        · rintro ⟨w, a, b, rfl⟩; exact ⟨a, b⟩
      have e : V ∩ joinPath τ ρ s ⁻¹' A ⊆ V ∩ τ 1 ⁻¹' (V₂ ∩ ρ (2 * s - 1) ⁻¹' A) := by
        rintro x ⟨hx, hxA⟩
        refine ⟨hx, h1.mem x hx, ?_⟩
        rwa [mem_preimage, joinPath_right h (h2.zero _ (h1.mem x hx))] at hxA
      calc ν (V ∩ joinPath τ ρ s ⁻¹' A) ≤ ν (V ∩ τ 1 ⁻¹' (V₂ ∩ ρ (2 * s - 1) ⁻¹' A)) :=
            measure_mono e
        _ ≤ C * ν (V₂ ∩ ρ (2 * s - 1) ⁻¹' A) := h3 1 ⟨zero_le_one, le_rfl⟩ _ hm
        _ ≤ C * (D * ν A) := mul_le_mul_left' (h4 _ hs' A hA) C
        _ = C * D * ν A := (mul_assoc _ _ _).symm
        _ ≤ _ := mul_le_mul_right' le_add_self _
  misses := fun b L hb => by
    have n1 := h1.misses b L hb
    have n2 := h2.misses b L hb
    obtain ⟨C, hC, h3⟩ := h1.spread
    set N := {x ∈ V₂ | ∃ s ∈ Icc (0 : ℝ) 1, ∃ t ∈ Icc 0 L, ρ s x = b t}
    have n3 : ν (V ∩ τ 1 ⁻¹' toMeasurable ν N) = 0 := by
      refine le_antisymm ((h3 1 ⟨zero_le_one, le_rfl⟩ _ (measurableSet_toMeasurable ν N)).trans ?_)
        (zero_le _)
      rw [measure_toMeasurable, n2, mul_zero]
    refine measure_mono_null ?_ (measure_union_null n1 n3)
    rintro x ⟨hx, s, hs, t, ht, e⟩
    rcases le_total s (1 / 2) with h | h
    · rw [joinPath_left _ _ h] at e
      exact Or.inl ⟨hx, 2 * s, ⟨by linarith [hs.1], by linarith⟩, t, ht, e⟩
    · rw [joinPath_right h (h2.zero _ (h1.mem x hx))] at e
      exact Or.inr ⟨hx, subset_toMeasurable ν N ⟨h1.mem x hx, 2 * s - 1,
        ⟨by linarith, by linarith [hs.2]⟩, t, ht, e⟩⟩
  speed := fun G hG => by
    obtain ⟨C, hC, h3⟩ := h1.speed G hG
    obtain ⟨D, hD, h4⟩ := h2.speed G hG
    exact ⟨2 * (C + D), by positivity, fun x hx => speed_join hC hD (h2.zero _ (h1.mem x hx))
      (h1.path x hx) (h2.path _ (h1.mem x hx)) (h3 x hx) (h4 _ (h1.mem x hx))⟩

variable [IsManifold I ∞ M] [T2Space M] {μ : ThreeForm I M}

/-- **Every small set moves into a given open set.** -/
theorem exists_moves [PreconnectedSpace M] (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
    (hint : ∀ x : M, extChartAt I x x ∈ interior (range I)) {W : Set M} (hW : IsOpen W)
    (hne : W.Nonempty) (x : M) : ∃ V : Set M, IsOpen V ∧ x ∈ V ∧ ∃ ρ, Moves I ν V W ρ := by
  let S : Set M := {x | ∃ V : Set M, IsOpen V ∧ x ∈ V ∧ ∃ ρ, Moves I ν V W ρ}
  -- every point has a neighbourhood on which membership in `S` spreads
  have key : ∀ x₀ : M, ∃ N ∈ 𝓝 x₀, ∀ a ∈ N, ∀ b ∈ N, b ∈ S → a ∈ S := by
    intro x₀
    obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (target_mem_nhds (hint x₀))
    refine ⟨(extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' Metric.ball (extChartAt I x₀ x₀) r,
      inter_mem (extChartAt_source_mem_nhds x₀)
        ((continuousAt_extChartAt x₀).preimage_mem_nhds (Metric.ball_mem_nhds _ hr)),
      fun a ha b hb' hbS => ?_⟩
    obtain ⟨V₂, hV₂, hbV, ρ, hρ⟩ := hbS
    obtain ⟨V, hV, haV, τ, hτ⟩ := exists_translation hμ hν hb ha.1 hb'.1 ha.2 hb'.2
      (hV₂.mem_nhds hbV)
    exact ⟨V, hV, haV, _, hτ.join hV₂ hρ⟩
  have ho : IsOpen S := isOpen_iff_mem_nhds.2 fun x hx => by
    obtain ⟨N, hN, h⟩ := key x
    exact mem_of_superset hN fun a ha => h a ha x (mem_of_mem_nhds hN) hx
  have hc : IsClosed S := isOpen_compl_iff.1 <| isOpen_iff_mem_nhds.2 fun x hx => by
    obtain ⟨N, hN, h⟩ := key x
    exact mem_of_superset hN fun a ha haS => hx (h x (mem_of_mem_nhds hN) a ha haS)
  have hSne : S.Nonempty := by
    obtain ⟨w, hw⟩ := hne
    obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.1 (target_mem_nhds (hint w))
    exact ⟨w, exists_translation hμ hν hb (mem_extChartAt_source w) (mem_extChartAt_source w)
      (Metric.mem_ball_self hr) (Metric.mem_ball_self hr) (hW.mem_nhds hw)⟩
  have := IsClopen.eq_univ ⟨hc, ho⟩ hSne
  exact (this ▸ mem_univ x : x ∈ S)

end

end MathlibExt.KhesinClosed
