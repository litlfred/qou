import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing

/-!
# The absolute Gauss integral of two shortest geodesics

`absGauss_geodesics`: the absolute Gauss integral of a shortest geodesic and a piece of another one
in a ball of a chart is bounded, uniformly for all geodesics of bounded length that do not meet.

Archimedean step: T2 absGauss_geodesics
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma enorm_gauss_smul {L L' : ℝ} (hL : 0 ≤ L) (hL' : 0 ≤ L') (p q v w : R3) :
    ‖gauss p q (L • v) (L' • w)‖ₑ = ENNReal.ofReal L * (ENNReal.ofReal L' * ‖gauss p q v w‖ₑ) := by
  rw [gauss_smul_left, gauss_smul_right, enorm_mul, enorm_mul, Real.enorm_of_nonneg hL,
    Real.enorm_of_nonneg hL']

lemma gauss_zero_left (p q w : R3) : gauss p q 0 w = 0 := by
  have := gauss_smul_left p q 0 w 0
  rwa [zero_smul, zero_mul] at this

lemma gauss_zero_right (p q v : R3) : gauss p q v 0 = 0 := by
  have := gauss_smul_right p q v 0 0
  rwa [zero_smul, zero_mul] at this

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M}

omit [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M] in
/-- The integral over a piece of a curve, by the time of the curve. -/
lemma gaussL_piece {k : OpenPartialHomeomorph M R3} {c' : ℝ → M} {a b : ℝ} (hab : a < b) (x : M)
    (w : R3) : gaussL k (piece c' a b) x w =
      ∫⁻ t in Icc a b, ‖gauss (k x) (k (c' t)) w (deriv (fun t => k (c' t)) t)‖ₑ := by
  have hba : 0 < b - a := sub_pos.2 hab
  have h2 := lintegral_affine (k := k) (homog_gauss_right k x w) c' (α := b - a) (β := a) hba.ne'
    (Icc a b)
  rw [← h2]
  have h3 : (fun t => (b - a) * t + a) ⁻¹' Icc a b = Icc 0 1 := by
    ext t
    rw [mem_preimage, mem_Icc, mem_Icc, le_add_iff_nonneg_left, mul_nonneg_iff_of_pos_left hba,
      ← le_sub_iff_add_le, mul_le_iff_le_one_right hba]
  rw [h3, gaussL, lineL]
  have h4 : piece c' a b = fun t => c' ((b - a) * t + a) := funext fun t => by
    rw [piece]; congr 1; ring
  rw [h4]

/-- Two short pieces. -/
lemma exists_pair_bound (hG : IsMetric G) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {x₀ : M} (hx : InChart I k x₀) (R D : ℝ) : ∃ (C : ℝ≥0∞) (N : ℕ), C ≠ ⊤ ∧ 0 < N ∧
      ∀ (c c' : ℝ → M) (x y x' y' : M), Shortest G c x y → Shortest G c' x' y' →
        (curveLength G c).toReal ≤ D → (curveLength G c').toReal ≤ D → Apart c c' →
          ∀ a b a' b' : ℝ, 0 ≤ a → a < b → b ≤ 1 → b - a ≤ 1 / N → 0 ≤ a' → a' < b' → b' ≤ 1 →
            b' - a' ≤ 1 / N → (∀ t ∈ Icc a' b', c' t ∈ chartCBall k R) →
              ∫⁻ s in Icc a b, (chartBall k R).indicator (fun x => ∫⁻ t in Icc a' b',
                ‖gauss (k x) (k (c' t)) (deriv (fun t => k (c t)) s)
                  (deriv (fun t => k (c' t)) t)‖ₑ) (c s) ≤ C := by
  obtain ⟨δ, K, C, hδ, -, hC, -, hang⟩ := lintegral_two_geodesics (contDiff_chartMetric hG hk hx)
    (chartMetric_symm hG) (chartMetric_pos hG hk) (R + 1)
  obtain ⟨η, hη, hstay⟩ := exists_stay hG hk hx R D
  obtain ⟨N, hN, hN1, hN2⟩ := exists_number hδ hη D
  refine ⟨C, N, hC, hN, fun c c' x y x' y' h h' hD hD' hap a b a' b' h0 hab h1 hlen h0' hab' h1'
    hlen' hin' => ?_⟩
  set L := (curveLength G c).toReal with hLdef
  set L' := (curveLength G c').toReal with hLdef'
  have hsub : Icc a b ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc h0 h1
  have hsub' : Icc a' b' ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc h0' h1'
  by_cases hmeet : ∃ s ∈ Icc a b, c s ∈ chartBall k R
  swap
  · push Not at hmeet
    rw [setLIntegral_congr_fun (g := fun _ => 0) measurableSet_Icc fun s hs =>
      indicator_of_notMem (hmeet s hs) _]
    simp
  obtain ⟨s₀, hs₀, hcs₀⟩ := hmeet
  have hin : ∀ t ∈ Icc a b, c t ∈ k.source ∧ ‖k (c t)‖ ≤ R + 1 := fun t ht => by
    have h2 := hstay c x y h hD s₀ (hsub hs₀) t (hsub ht) (by
      refine le_trans ?_ (hlen.trans hN1)
      rw [abs_le]
      constructor <;> linarith [hs₀.1, hs₀.2, ht.1, ht.2])
        ⟨hcs₀.1, (show nrm (k (c s₀)) < R from hcs₀.2).le⟩
    exact ⟨h2.1, (norm_le_nrm _).trans h2.2⟩
  have hin2 : ∀ t ∈ Icc a' b', c' t ∈ k.source ∧ ‖k (c' t)‖ ≤ R + 1 := fun t ht =>
    ⟨(hin' t ht).1, (norm_le_nrm _).trans ((show nrm (k (c' t)) ≤ R from (hin' t ht).2).trans
      (lt_add_one R).le)⟩
  refine (lintegral_mono fun s => indicator_le_self' (fun _ _ => zero_le _) _).trans ?_
  rcases (ENNReal.toReal_nonneg (a := curveLength G c)).eq_or_lt with hL | hL
  · have h2 := h.deriv_zero hG hk h0 h1 (fun t ht => (hin t ht).1) hL.symm
    rw [lintegral_congr_ae (g := fun _ => 0) ((ae_restrict_iff' measurableSet_Icc).2
      (h2.mono fun t ht hm => by simp only [ht hm, gauss_zero_left, enorm_zero, lintegral_zero]))]
    simp
  rcases (ENNReal.toReal_nonneg (a := curveLength G c')).eq_or_lt with hL' | hL'
  · have h2 := h'.deriv_zero hG hk h0' h1' (fun t ht => (hin2 t ht).1) hL'.symm
    have h3 : ∀ s, ∫⁻ t in Icc a' b', ‖gauss (k (c s)) (k (c' t)) (deriv (fun t => k (c t)) s)
        (deriv (fun t => k (c' t)) t)‖ₑ = 0 := fun s => by
      rw [lintegral_congr_ae (g := fun _ => 0) ((ae_restrict_iff' measurableSet_Icc).2
        (h2.mono fun t ht hm => by simp only [ht hm, gauss_zero_right, enorm_zero]))]
      simp
    simp_rw [h3]; simp
  obtain ⟨u, u', u'', hu, hu1, hu2⟩ := h.unitGeo hG hk hx h0 hab h1 hin hL
  obtain ⟨v, v', v'', hv, hv1, hv2⟩ := h'.unitGeo hG hk hx h0' hab' h1' hin2 hL'
  rw [← hLdef] at hu hu1 hu2 hL
  rw [← hLdef'] at hv hv1 hv2 hL'
  have hΛ : L * (b - a) ≤ δ := (mul_le_mul_of_nonneg_left hlen hL.le).trans (hN2 L hD)
  have hΛ' : L' * (b' - a') ≤ δ := (mul_le_mul_of_nonneg_left hlen' hL'.le).trans (hN2 L' hD')
  have back : ∀ {L a b σ : ℝ}, 0 < L → σ ∈ Icc 0 (L * (b - a)) →
      a + L⁻¹ * σ ∈ Icc a b ∧ L * (a + L⁻¹ * σ - a) = σ := fun {L a b σ} hL hσ => by
    have h4 : 0 ≤ L⁻¹ * σ := mul_nonneg (inv_pos.2 hL).le hσ.1
    have h5 : L⁻¹ * σ ≤ b - a := by rw [inv_mul_le_iff₀ hL]; exact hσ.2
    refine ⟨⟨by linarith, by linarith⟩, ?_⟩
    rw [add_sub_cancel_left, ← mul_assoc, mul_inv_cancel₀ hL.ne', one_mul]
  have h3 := hang _ _ u u' u'' v v' v'' (mul_nonneg hL.le (sub_nonneg.2 hab.le))
    (mul_nonneg hL'.le (sub_nonneg.2 hab'.le)) hΛ hΛ' hu hv fun σ hσ τ hτ he => by
      obtain ⟨m1, e1⟩ := back hL hσ
      obtain ⟨m2, e2⟩ := back hL' hτ
      have h6 := hu1 _ m1
      have h7 := hv1 _ m2
      rw [e1] at h6
      rw [e2, ← he, ← h6] at h7
      refine hap _ (hsub m1) _ (hsub' m2) ?_
      rw [← k.left_inv (hin _ m1).1, ← h7, k.left_inv (hin2 _ m2).1]
  refine le_trans (le_of_eq ?_) h3
  calc ∫⁻ s in Icc a b, ∫⁻ t in Icc a' b', ‖gauss (k (c s)) (k (c' t)) (deriv (fun t => k (c t)) s)
        (deriv (fun t => k (c' t)) t)‖ₑ
      = ∫⁻ s in Icc a b, ENNReal.ofReal L * ∫⁻ τ in Icc 0 (L' * (b' - a')),
          ‖gauss (u (L * (s - a))) (v τ) (u' (L * (s - a))) (v' τ)‖ₑ := by
        refine lintegral_congr_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
        filter_upwards [hu2] with s h2 hs
        rw [← lintegral_scale_time hL' a' b' fun τ =>
          ‖gauss (u (L * (s - a))) (v τ) (u' (L * (s - a))) (v' τ)‖ₑ,
          ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        refine lintegral_congr_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
        filter_upwards [hv2] with t h4 ht
        rw [h2 hs, h4 ht, hu1 s hs, hv1 t ht, enorm_gauss_smul hL.le hL'.le]
    _ = _ := lintegral_scale_time hL a b fun σ => ∫⁻ τ in Icc 0 (L' * (b' - a')),
          ‖gauss (u σ) (v τ) (u' σ) (v' τ)‖ₑ

/-- **The absolute Gauss integral of two shortest geodesics.** -/
theorem absGauss_geodesics (hG : IsMetric G) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀) (R D : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧
      ∀ (c c' : ℝ → M) (x y x' y' : M), Shortest G c x y → Shortest G c' x' y' →
        (curveLength G c).toReal ≤ D → (curveLength G c').toReal ≤ D → Apart c c' →
          ∀ a' b' : ℝ, 0 ≤ a' → a' < b' → b' ≤ 1 →
            (∀ t ∈ Icc (0 : ℝ) 1, piece c' a' b' t ∈ chartCBall k R) →
              absGauss k R c (piece c' a' b') ≤ C := by
  obtain ⟨C, N, hC, hN, hpair⟩ := exists_pair_bound hG hk hx R D
  refine ⟨N * (N * C), ENNReal.mul_ne_top (ENNReal.natCast_ne_top N) (ENNReal.mul_ne_top
    (ENNReal.natCast_ne_top N) hC), fun c c' x y x' y' h h' hD hD' hap a' b' h0' hab' h1' hin' =>
        ?_⟩
  have hba : 0 < b' - a' := sub_pos.2 hab'
  have hin2 : ∀ t ∈ Icc a' b', c' t ∈ chartCBall k R := fun t ht => by
    have := hin' ((t - a') / (b' - a')) ⟨div_nonneg (sub_nonneg.2 ht.1) hba.le, by
      rw [div_le_one hba]; linarith [ht.2]⟩
    rwa [piece, div_mul_cancel₀ _ hba.ne', add_sub_cancel] at this
  -- the second curve, by its own time
  let F : ℝ → ℝ → ℝ≥0∞ := fun s t => ‖gauss (k (c s)) (k (c' t)) (deriv (fun t => k (c t)) s)
    (deriv (fun t => k (c' t)) t)‖ₑ
  have e1 : ∀ a b, a < b → ∀ s, gaussL k (piece c' a b) (c s) (deriv (fun t => k (c t)) s) =
      ∫⁻ t in Icc a b, F s t := fun a b hab s => gaussL_piece hab _ _
  have hcc := continuousOn_of_piecewise h.path.2.2
  have hcc' := continuousOn_of_piecewise h'.path.2.2
  have hm := measurableSet_inBall k R hcc
  have hmeas : ∀ j : Fin N, AEMeasurable (fun s => ∫⁻ t in Icc a' b' ∩
      Icc ((j : ℝ) / N) (((j : ℝ) + 1) / N), F s t) (volume.restrict (inBall k R c)) := fun j => by
    rw [Icc_inter_Icc]
    rcases lt_or_ge (a' ⊔ (j : ℝ) / N) (b' ⊓ (((j : ℝ) + 1) / N)) with hlt | hge
    · simp_rw [← e1 _ _ hlt]
      have hsub : ∀ t ∈ Icc (0 : ℝ) 1, a' ⊔ (j : ℝ) / N + t * (b' ⊓ (((j : ℝ) + 1) / N) -
          a' ⊔ (j : ℝ) / N) ∈ Icc a' b' := fun t ht => by
        have := piece_mem hlt.le ht
        exact ⟨le_sup_left.trans this.1, this.2.trans inf_le_left⟩
      refine aemeasurable_gaussL R hcc (hcc'.comp (by fun_prop) fun t ht =>
        Icc_subset_Icc h0' h1' (hsub t ht)) fun t ht => (hin2 _ (hsub t ht)).1
    · have h5 : (volume : Measure ℝ) (Icc (a' ⊔ (j : ℝ) / N) (b' ⊓ (((j : ℝ) + 1) / N))) = 0 := by
        rw [Real.volume_Icc, ENNReal.ofReal_eq_zero]; linarith
      simp only [Measure.restrict_eq_zero.2 h5, lintegral_zero_measure]
      exact aemeasurable_const
  have hsplit : ∀ s, ∫⁻ t in Icc a' b', F s t ≤ ∑ j : Fin N, ∫⁻ t in Icc a' b' ∩
      Icc ((j : ℝ) / N) (((j : ℝ) + 1) / N), F s t := fun s => by
    have h2 := lintegral_pieces_le hN ((Icc a' b').indicator (F s))
    have h3 : ∫⁻ t in Icc a' b', F s t = ∫⁻ t in Icc (0 : ℝ) 1, (Icc a' b').indicator (F s) t := by
      rw [lintegral_indicator measurableSet_Icc, Measure.restrict_restrict measurableSet_Icc,
        inter_eq_left.2 (Icc_subset_Icc h0' h1')]
    rw [h3]
    refine h2.trans (le_of_eq (Finset.sum_congr rfl fun j _ => ?_))
    rw [lintegral_indicator measurableSet_Icc, Measure.restrict_restrict measurableSet_Icc]
  have e2 : absGauss k R c (piece c' a' b') ≤ ∑ j : Fin N, ∑ i : Fin N,
      ∫⁻ s in Icc ((i : ℝ) / N) (((i : ℝ) + 1) / N), (chartBall k R).indicator (fun x =>
        ∫⁻ t in Icc a' b' ∩ Icc ((j : ℝ) / N) (((j : ℝ) + 1) / N), ‖gauss (k x) (k (c' t))
          (deriv (fun t => k (c t)) s) (deriv (fun t => k (c' t)) t)‖ₑ) (c s) := by
    rw [absGauss_eq R hcc]
    simp_rw [e1 _ _ hab']
    refine (lintegral_mono hsplit).trans ?_
    rw [lintegral_finset_sum' _ fun j _ => hmeas j]
    refine Finset.sum_le_sum fun j _ => le_trans ?_ (lintegral_pieces_le hN _)
    rw [← lintegral_indicator hm, ← lintegral_indicator measurableSet_Icc]
    refine lintegral_mono fun s => ?_
    by_cases hs : s ∈ inBall k R c
    · rw [indicator_of_mem hs, indicator_of_mem hs.1,
        indicator_of_mem (show c s ∈ chartBall k R from hs.2)]
    · rw [indicator_of_notMem hs]; exact zero_le _
  refine e2.trans ?_
  have e3 : ∀ j i : Fin N, ∫⁻ s in Icc ((i : ℝ) / N) (((i : ℝ) + 1) / N),
      (chartBall k R).indicator (fun x => ∫⁻ t in Icc a' b' ∩
        Icc ((j : ℝ) / N) (((j : ℝ) + 1) / N), ‖gauss (k x) (k (c' t))
          (deriv (fun t => k (c t)) s) (deriv (fun t => k (c' t)) t)‖ₑ) (c s) ≤ C := fun j i => by
    obtain ⟨p0, p1, p2, p3⟩ := piece_bounds hN i
    obtain ⟨q0, q1, q2, q3⟩ := piece_bounds hN j
    rw [Icc_inter_Icc]
    rcases lt_or_ge (a' ⊔ (j : ℝ) / N) (b' ⊓ (((j : ℝ) + 1) / N)) with hlt | hge
    · exact hpair c c' x y x' y' h h' hD hD' hap _ _ _ _ p0 p1 p2 p3.le (le_sup_of_le_left h0') hlt
        (inf_le_of_left_le h1') (by
          have h5 : (j : ℝ) / N ≤ a' ⊔ (j : ℝ) / N := le_sup_right
          have h6 : b' ⊓ (((j : ℝ) + 1) / N) ≤ ((j : ℝ) + 1) / N := inf_le_right
          linarith) fun t ht => hin2 t ⟨le_sup_left.trans ht.1, ht.2.trans inf_le_left⟩
    · have h5 : (volume : Measure ℝ) (Icc (a' ⊔ (j : ℝ) / N) (b' ⊓ (((j : ℝ) + 1) / N))) = 0 := by
        rw [Real.volume_Icc, ENNReal.ofReal_eq_zero]; linarith
      simp only [Measure.restrict_eq_zero.2 h5, lintegral_zero_measure, indicator_zero,
        lintegral_zero]
      exact zero_le _
  calc _ ≤ ∑ _j : Fin N, ∑ _i : Fin N, C :=
        Finset.sum_le_sum fun j _ => Finset.sum_le_sum fun i _ => e3 j i
    _ = _ := by simp

end

end MathlibExt.KhesinClosed
