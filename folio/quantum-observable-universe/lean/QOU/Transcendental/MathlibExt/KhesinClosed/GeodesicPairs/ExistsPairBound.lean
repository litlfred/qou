import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPairs.GaussLPiece

/-!
# The absolute Gauss integral of two shortest geodesics: `exists_pair_bound`

One step towards `absGauss_geodesics`; see `GeodesicPairs.lean`.

Archimedean step: T2 exists_pair_bound
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M}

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

end

end MathlibExt.KhesinClosed
