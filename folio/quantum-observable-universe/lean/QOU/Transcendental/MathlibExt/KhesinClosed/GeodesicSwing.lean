import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPieces

/-!
# A shortest geodesic turns around a point by a bounded angle

`swing_geodesic`: the integral `swing` is bounded uniformly for all shortest geodesics of bounded
length and all points of a ball of a chart. The geodesic is cut into pieces that are short.

Archimedean step: T2 swing_geodesic
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

local infixl:74 " ⨯₃ " => crossProduct

/-- The unit interval, cut into `N` pieces. -/
lemma lintegral_pieces_le {N : ℕ} (hN : 0 < N) (f : ℝ → ℝ≥0∞) :
    ∫⁻ s in Icc (0 : ℝ) 1, f s ≤
      ∑ i : Fin N, ∫⁻ s in Icc ((i : ℝ) / N) (((i : ℝ) + 1) / N), f s := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hsub : Icc (0 : ℝ) 1 ⊆ ⋃ i : Fin N, Icc ((i : ℝ) / N) (((i : ℝ) + 1) / N) := fun s hs => by
    rcases hs.2.eq_or_lt with h1 | h1
    · refine mem_iUnion.2 ⟨⟨N - 1, by omega⟩, ?_, ?_⟩
      · rw [h1, div_le_one hN']; exact_mod_cast Nat.sub_le _ _
      · rw [h1, le_div_iff₀ hN', one_mul]
        have : ((N - 1 : ℕ) : ℝ) + 1 = N := by exact_mod_cast Nat.sub_add_cancel hN
        exact this.ge
    · have h2 : 0 ≤ s * N := mul_nonneg hs.1 hN'.le
      have h3 : ⌊s * N⌋₊ < N := by
        rw [Nat.floor_lt h2]; nlinarith
      refine mem_iUnion.2 ⟨⟨⌊s * N⌋₊, h3⟩, ?_, ?_⟩
      · rw [div_le_iff₀ hN']; exact Nat.floor_le h2
      · rw [le_div_iff₀ hN']; exact (Nat.lt_floor_add_one _).le
  refine (lintegral_mono_set hsub).trans ((lintegral_iUnion_le _ _).trans (le_of_eq ?_))
  exact tsum_fintype _

lemma piece_bounds {N : ℕ} (hN : 0 < N) (i : Fin N) : (0 : ℝ) ≤ (i : ℝ) / N ∧
    (i : ℝ) / N < ((i : ℝ) + 1) / N ∧ ((i : ℝ) + 1) / N ≤ 1 ∧
      ((i : ℝ) + 1) / N - (i : ℝ) / N = 1 / N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  refine ⟨by positivity, by gcongr; linarith, ?_, by ring⟩
  rw [div_le_one hN']; exact_mod_cast i.2

lemma exists_norm_bound {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [ProperSpace V]
    [NormedAddCommGroup W] {g : V → W} (hg : Continuous g) (R : ℝ) :
    ∃ P : ℝ, ∀ x ∈ Metric.closedBall (0 : V) R, ‖g x‖ ≤ P :=
  (isCompact_closedBall (0 : V) R).exists_bound_of_continuousOn hg.continuousOn

/-- Short geodesics with unit speed do not come back to themselves. -/
lemma exists_geo_sep {g : R3 → R3 →L[ℝ] R3 →L[ℝ] ℝ} (hg : ContDiff ℝ 2 g)
    (hs : ∀ x v w, g x v w = g x w v) (hp : ∀ x v, v ≠ 0 → 0 < g x v v) (R : ℝ) :
    ∃ δ K c : ℝ, 0 < δ ∧ 1 ≤ K ∧ 0 < c ∧ ∀ (L : ℝ) (u u' u'' : ℝ → R3), L ≤ δ →
      UnitGeo g R L u u' u'' → Tame K L u u' u'' ∧
        ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 L, c * |s - t| ≤ ‖u s - u t‖ := by
  obtain ⟨_, K, _, _, hK, _, ht, _⟩ := lintegral_two_geodesics hg hs hp R
  obtain ⟨P, hP⟩ : ∃ P : ℝ, ∀ x ∈ Metric.closedBall (0 : R3) R, ‖g x‖ ≤ P :=
    exists_norm_bound hg.continuous R
  let c₁ : ℝ := (√(|P| + 1))⁻¹
  have hc₁ : 0 < c₁ := by positivity
  refine ⟨c₁ / (2 * K), K, c₁ / 2, by positivity, hK, by positivity,
    fun L u u' u'' hL hu => ⟨ht _ _ _ _ hu, fun s hs' t ht' => ?_⟩⟩
  have hT := ht _ _ _ _ hu
  have h1 : c₁ ≤ ‖u' t‖ := by
    have h2 : 1 ≤ (|P| + 1) * ‖u' t‖ ^ 2 := by
      have h3 := (g (u t)).le_opNorm₂ (u' t) (u' t)
      rw [hu.unit t ht', norm_one] at h3
      have h4 := hP (u t) (mem_closedBall_zero_iff.2 (hu.ball t ht'))
      have h5 : ‖g (u t)‖ * ‖u' t‖ * ‖u' t‖ ≤ (|P| + 1) * ‖u' t‖ * ‖u' t‖ := by
        gcongr; linarith [le_abs_self P]
      linarith [show (|P| + 1) * ‖u' t‖ * ‖u' t‖ = (|P| + 1) * ‖u' t‖ ^ 2 by ring]
    rw [inv_le_iff_one_le_mul₀ (by positivity)]
    have h6 : (‖u' t‖ * √(|P| + 1)) ^ 2 = (|P| + 1) * ‖u' t‖ ^ 2 := by
      rw [mul_pow, Real.sq_sqrt (by positivity)]; ring
    rw [← h6] at h2
    exact (one_le_sq_iff₀ (by positivity)).1 h2
  have h2 := (taylor_le (convex_Icc 0 L) hT.du hT.du' hT.bu' hs' ht').2 t right_mem_uIcc
  have h3 : |s - t| ≤ c₁ / (2 * K) := (abs_sub_le_of_le_of_le hs'.1 (hs'.2.trans hL) ht'.1
    (ht'.2.trans hL)).trans (by simp)
  have h4 : ‖(s - t) • u' t‖ ≤ ‖u s - u t‖ + ‖u s - u t - (s - t) • u' t‖ := by
    have e : u s - u t - (u s - u t - (s - t) • u' t) = (s - t) • u' t := by abel
    have h5 := norm_sub_le (u s - u t) (u s - u t - (s - t) • u' t)
    exact (congrArg norm e).ge.trans h5
  rw [norm_smul, Real.norm_eq_abs] at h4
  have h5 : K * (s - t) ^ 2 ≤ c₁ / 2 * |s - t| := by
    rw [← sq_abs, pow_two, ← mul_assoc]
    refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
    calc K * |s - t| ≤ K * (c₁ / (2 * K)) := by gcongr
      _ = c₁ / 2 := by field_simp
  have h6 := mul_le_mul_of_nonneg_left h1 (abs_nonneg (s - t))
  linarith

lemma turnJ_smul {L : ℝ} (hL : 0 ≤ L) (E v : R3) :
    turnJ E (L • v) = ENNReal.ofReal L * turnJ E v := by
  rw [turnJ, turnJ, map_smul, norm_smul, norm_smul, Real.norm_of_nonneg hL, mul_add, mul_div_assoc,
    ENNReal.ofReal_mul hL, ENNReal.ofReal_mul hL, mul_assoc]

lemma turnJ_zero (E : R3) : turnJ E 0 = 0 := by simp [turnJ]

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M}

omit [IsManifold I ∞ M] [T2Space M] in
/-- A shortest curve of length zero has no velocity. -/
lemma Shortest.deriv_zero (hG : IsMetric G) {c : ℝ → M} {x y : M} (h : Shortest G c x y)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {a b : ℝ} (h0 : 0 ≤ a) (h1 : b ≤ 1)
    (hs : ∀ t ∈ Icc a b, c t ∈ k.source) (hL : (curveLength G c).toReal = 0) :
    ∀ᵐ t : ℝ, t ∈ Icc a b → deriv (fun t => k (c t)) t = 0 := by
  have ha : ∀ᵐ t : ℝ, t ≠ a := (countable_singleton a).ae_notMem _
  filter_upwards [h.energy hk h0 h1 hs hG, ha] with t h2 h3 ht
  have h4 := h2 ⟨lt_of_le_of_ne ht.1 h3.symm, ht.2⟩
  rw [hL, zero_pow two_ne_zero] at h4
  by_contra h5
  exact (chartMetric_pos hG hk _ _ h5).ne' h4

/-- The number of pieces. -/
lemma exists_number {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) (D : ℝ) :
    ∃ N : ℕ, 0 < N ∧ (1 : ℝ) / N ≤ η ∧ ∀ L, L ≤ D → L * (1 / N) ≤ δ := by
  obtain ⟨n, hn⟩ := exists_nat_gt (max (1 / η) (|D| / δ))
  have h1 := (le_max_left _ _).trans_lt hn
  have h2 := (le_max_right _ _).trans_lt hn
  have hn0 : (0 : ℝ) < n := lt_of_le_of_lt (by positivity) h1
  refine ⟨n, by exact_mod_cast hn0, ?_, fun L hL => ?_⟩
  · rw [div_le_iff₀ hn0]; rw [div_lt_iff₀ hη] at h1; linarith
  · rw [mul_one_div, div_le_iff₀ hn0]; rw [div_lt_iff₀ hδ] at h2
    linarith [le_abs_self D]

/-- **A shortest geodesic turns around a point by a bounded angle.** -/
theorem swing_geodesic (hG : IsMetric G) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {x₀ : M} (hx : InChart I k x₀) (r D : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (c : ℝ → M) (x y : M),
      Shortest G c x y → (curveLength G c).toReal ≤ D → ∀ q : R3,
        (∀ s ∈ Icc (0 : ℝ) 1, c s ≠ k.symm q) → swing k r c q ≤ C := by
  obtain ⟨δ, K, κ, hδ, hK, hκ, hsep⟩ := exists_geo_sep (contDiff_chartMetric hG hk hx)
    (chartMetric_symm hG) (chartMetric_pos hG hk) (r + 2)
  obtain ⟨C, hC, hang⟩ := exists_angle_le hκ (zero_le_one.trans hK) δ
  obtain ⟨η, hη, hstay⟩ := exists_stay hG hk hx (r + 1) D
  obtain ⟨N, hN, hN1, hN2⟩ := exists_number hδ hη D
  refine ⟨N * (ENNReal.ofReal K * C), ENNReal.mul_ne_top (ENNReal.natCast_ne_top N)
    (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hC), fun c x y h hD q hq => ?_⟩
  set L := (curveLength G c).toReal with hLdef
  refine (lintegral_pieces_le hN _).trans ?_
  refine (Finset.sum_le_card_nsmul _ _ (ENNReal.ofReal K * C) fun i _ => ?_).trans
    (by rw [Finset.card_univ, Fintype.card_fin, nsmul_eq_mul])
  obtain ⟨h0, hab, h1, hlen⟩ := piece_bounds hN i
  set a := (i : ℝ) / N
  set b := ((i : ℝ) + 1) / N
  have hsub : Icc a b ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc h0 h1
  by_cases hmeet : ∃ s ∈ Icc a b, c s ∈ chartCBall k (r + 1)
  swap
  · push Not at hmeet
    rw [setLIntegral_congr_fun (g := fun _ => 0) measurableSet_Icc fun s hs =>
      indicator_of_notMem (hmeet s hs) _]
    simp
  obtain ⟨s₀, hs₀, hcs₀⟩ := hmeet
  have hin : ∀ t ∈ Icc a b, c t ∈ k.source ∧ ‖k (c t)‖ ≤ r + 2 := fun t ht => by
    have h2 := hstay c x y h hD s₀ (hsub hs₀) t (hsub ht) (by
      refine le_trans ?_ hN1
      rw [← hlen, abs_le]
      constructor <;> linarith [hs₀.1, hs₀.2, ht.1, ht.2]) hcs₀
    refine ⟨h2.1, (norm_le_nrm _).trans ((show nrm (k (c t)) ≤ r + 1 + 1 from h2.2).trans ?_)⟩
    linarith
  have hstep : ∫⁻ s in Icc a b, (chartCBall k (r + 1)).indicator (fun x =>
      turnJ (k x - q) (deriv (fun t => k (c t)) s)) (c s) ≤
        ∫⁻ s in Icc a b, turnJ (k (c s) - q) (deriv (fun t => k (c t)) s) :=
    lintegral_mono fun s => indicator_le_self' (fun _ _ => zero_le _) _
  refine hstep.trans ?_
  rcases (ENNReal.toReal_nonneg (a := curveLength G c)).eq_or_lt with hL | hL
  · have h2 := h.deriv_zero hG hk h0 h1 (fun t ht => (hin t ht).1) hL.symm
    rw [lintegral_congr_ae (g := fun _ => 0) ((ae_restrict_iff' measurableSet_Icc).2
      (h2.mono fun t ht hm => by rw [ht hm, turnJ_zero]))]
    simp
  obtain ⟨u, u', u'', hu, hu1, hu2⟩ := h.unitGeo hG hk hx h0 hab h1 hin hL
  rw [← hLdef] at hu hu1 hu2 hL
  have hΛ : L * (b - a) ≤ δ := by rw [hlen]; exact hN2 L hD
  obtain ⟨hT, hse⟩ := hsep _ u u' u'' hΛ hu
  have h3 := hang _ u u' u'' hΛ hT hse q fun σ hσ he => by
    have hσ' : a + L⁻¹ * σ ∈ Icc a b := by
      have h4 : 0 ≤ L⁻¹ * σ := mul_nonneg (inv_pos.2 hL).le hσ.1
      have h5 : L⁻¹ * σ ≤ b - a := by rw [inv_mul_le_iff₀ hL]; exact hσ.2
      exact ⟨by linarith, by linarith⟩
    have h6 := hu1 _ hσ'
    rw [add_sub_cancel_left, ← mul_assoc, mul_inv_cancel₀ hL.ne', one_mul, he] at h6
    exact hq _ (hsub hσ') (by rw [← h6, k.left_inv (hin _ hσ').1])
  calc ∫⁻ s in Icc a b, turnJ (k (c s) - q) (deriv (fun t => k (c t)) s)
      = ∫⁻ s in Icc a b, ENNReal.ofReal L * turnJ (u (L * (s - a)) - q) (u' (L * (s - a))) := by
        refine lintegral_congr_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
        filter_upwards [hu2] with s h2 hs
        rw [h2 hs, hu1 s hs, turnJ_smul hL.le]
    _ = ∫⁻ σ in Icc 0 (L * (b - a)), turnJ (u σ - q) (u' σ) :=
        lintegral_scale_time hL a b fun σ => turnJ (u σ - q) (u' σ)
    _ ≤ ∫⁻ σ in Icc 0 (L * (b - a)), ENNReal.ofReal K *
          (ENNReal.ofReal (‖(u σ - q) ⨯₃ u' σ‖ / ‖u σ - q‖ ^ 2) +
            ENNReal.ofReal (√‖u σ - q‖)⁻¹) := by
        refine setLIntegral_mono' measurableSet_Icc fun σ hσ => ?_
        rw [turnJ, mul_add]
        refine add_le_add ?_ ?_
        · exact le_mul_of_one_le_left (zero_le _) (by
            rw [← ENNReal.ofReal_one]; exact ENNReal.ofReal_le_ofReal hK)
        · exact mul_le_mul_right' (ENNReal.ofReal_le_ofReal (hT.bu σ hσ)) _
    _ ≤ _ := by
        rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        exact mul_le_mul_left' h3 _

end

end MathlibExt.KhesinClosed
