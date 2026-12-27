import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies

/-!
# The linking number is locally constant

If two loops `a` and `a'` are uniformly near each other, compared with their distance to a loop `b`,
then they have the same linking number with `b` (`link_stable`). The cells of the ladder between `a`
and `a'` lie in charts that `b` does not enter.

Archimedean step: T1 a continuous curve is uniformly continuous
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}

/-- A loop does not link a cell in a chart that it does not enter. -/
lemma link_cell_eq_zero (hμ : IsVolumeForm μ) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {ρ : ℝ} {b : ℝ → M} (hb : IsLoop I b)
    (hbk : ∀ s ∈ Icc (0 : ℝ) 1, b s ∉ k.source) {e : Fin 4 → ℝ → M}
    (hc : CellEnds (e 0) (e 1) (e 2) (e 3)) (hs : ∀ i, PiecewiseC1 I (e i) 1)
    (hin : ∀ i, ∀ t ∈ Icc (0 : ℝ) 1, e i t ∈ k.source ∧ nrm (k (e i t)) ≤ ρ) {n : ℤ}
    (hn : Link μ b (bdry (e 0) (e 1) (e 2) (e 3)) n) : n = 0 := by
  choose E hE0 hE using fun i => exists_chart_speed hk (hs i) fun t ht => (hin i t ht).1
  have h1 := link_cell_le (A := 0) hμ hk (Finset.sum_nonneg fun j (_ : j ∈ Finset.univ) => hE0 j)
    (lt_add_one (ρ + 4 * ∑ j, E j)) hb (Eventually.of_forall fun s hs h => absurd h (hbk s hs)) hc
        hs
      hin (fun i => by
        filter_upwards [hE i] with t h ht
        exact (h ht).trans (Finset.single_le_sum (f := E) (fun j _ => hE0 j) (Finset.mem_univ i)))
            hn
  simp only [zero_mul, mul_zero, ENNReal.ofReal_zero, Finset.sum_const_zero, nonpos_iff_eq_zero,
    ENNReal.ofReal_eq_zero] at h1
  exact_mod_cast abs_nonpos_iff.1 h1

variable [CompactSpace M] [SimplyConnectedSpace M]

/-- **The linking number is locally constant in the first loop.** -/
theorem link_stable (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    {ε : ℝ} (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ a a' b : ℝ → M, IsLoop I a → IsLoop I a' →
      IsLoop I b → (∀ s ∈ Icc (0 : ℝ) 1, dist (a s) (a' s) < δ) →
        (∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, ε ≤ dist (a s) (b t)) →
          ∀ n n', Link μ a b n → Link μ a' b n' → n = n' := by
  obtain ⟨d, hd, hch⟩ := exists_chart_ball (I := I) (M := M) hI hε
  obtain ⟨d', hd', hch'⟩ := exists_chart_ball (I := I) (M := M) hI
    (lt_min (show 0 < d / 4 by linarith) hε)
  choose k ρ hk hkρ hks using hch
  choose k' ρ' hk' hkρ' hks' using hch'
  refine ⟨min d' (d / 4), by positivity, fun a a' b ha ha' hb haa hab n n' hn hn' => ?_⟩
  have h1 : ∀ s ∈ Icc (0 : ℝ) 1, dist (a s) (a' s) < d' := fun s hs =>
    (haa s hs).trans_le (min_le_left _ _)
  have h2 : ∀ s ∈ Icc (0 : ℝ) 1, dist (a s) (a' s) < d / 4 := fun s hs =>
    (haa s hs).trans_le (min_le_right _ _)
  have ca := continuousOn_of_piecewise ha.piecewise
  have ca' := continuousOn_of_piecewise ha'.piecewise
  obtain ⟨η, hη, h4⟩ := Metric.uniformContinuousOn_iff.1
    (isCompact_Icc.uniformContinuousOn_of_continuous ca) (d / 4) (by positivity)
  obtain ⟨η', hη', h4'⟩ := Metric.uniformContinuousOn_iff.1
    (isCompact_Icc.uniformContinuousOn_of_continuous ca') (d / 4) (by positivity)
  obtain ⟨K', hK'⟩ := exists_nat_one_div_lt (lt_min hη hη')
  let K := K' + 1
  have hK : 0 < K := Nat.succ_pos _
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  let t : ℕ → ℝ := fun j => min 1 (j / K)
  have ht1 : ∀ j ≤ K, t j = j / K := fun j hj =>
    min_eq_right ((div_le_one hKr).2 (Nat.cast_le.2 hj))
  have ht : ∀ j, t j ∈ Icc (0 : ℝ) 1 := fun j =>
    ⟨le_min zero_le_one (by positivity), min_le_left _ _⟩
  have t0 : t 0 = 0 := by rw [ht1 0 hK.le, Nat.cast_zero, zero_div]
  have tK : t K = 1 := by rw [ht1 K le_rfl, div_self hKr.ne']
  have hstep : ∀ j < K, t (j + 1) = t j + 1 / K := fun j hj => by
    rw [ht1 _ hj, ht1 _ hj.le]; push_cast; ring
  have hKp : (0 : ℝ) < 1 / K := by positivity
  have hKs : (1 : ℝ) / K < min η η' := by simpa [K] using hK'
  have hlt : ∀ j < K, t j < t (j + 1) := fun j hj => by rw [hstep j hj]; linarith
  have hpm : ∀ j < K, ∀ s ∈ Icc (0 : ℝ) 1, t j + s * (t (j + 1) - t j) ∈ Icc (0 : ℝ) 1 ∧
      dist (t j + s * (t (j + 1) - t j)) (t j) < min η η' := fun j hj s hs => by
    have h5 := piece_mem (hlt j hj).le hs
    refine ⟨⟨(ht j).1.trans h5.1, h5.2.trans (ht _).2⟩, ?_⟩
    rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.2 h5.1)]
    have h6 := h5.2
    have h7 := hstep j hj
    linarith
  let r : ℕ → ℝ → M := fun j =>
      cseg (k' (a (t j))) (k' (a (t j)) (a (t j))) (k' (a (t j)) (a' (t j)))
  have hr0 : ∀ j, r j 0 = a (t j) := fun j => by
    simp only [r]
    rw [cseg_zero, (k' _).left_inv (hkρ' _ _ (Metric.mem_ball_self hd')).1]
  have hr1 : ∀ j, r j 1 = a' (t j) := fun j => by
    simp only [r]
    rw [cseg_one, (k' _).left_inv (hkρ' _ _ (by
      rw [Metric.mem_ball, dist_comm]; exact h1 _ (ht j))).1]
  have hrn' : ∀ j s, dist (r j s) (a (t j)) < min (d / 4) ε := fun j s =>
    Metric.mem_ball.1 (hks' _ ((hk' _).symm_mem _))
  have hrn : ∀ j s, dist (r j s) (a (t j)) < d / 4 := fun j s =>
    (hrn' j s).trans_le (min_le_left _ _)
  have hrs : ∀ j, PiecewiseC1 I (r j) 1 := fun j => piecewiseC1_cseg (hk' _) _ _
  have hsrc : ∀ s ∈ Icc (0 : ℝ) 1, ∀ z, dist z (a s) < ε → ∀ u ∈ Icc (0 : ℝ) 1, b u ≠ z :=
    fun s hs z hz u hu h => by
      have := hab s hs u hu
      rw [dist_comm, h] at this
      linarith
  have hbr : ∀ j ≤ K, Apart b (r j) := fun j _ u hu s _ =>
    hsrc _ (ht j) _ ((hrn' j s).trans_le (min_le_right _ _)) u hu
  let e : Fin K → Fin 4 → ℝ → M := fun j => ladder a a' t r j
  have hends : ∀ j : Fin K, CellEnds (e j 0) (e j 1) (e j 2) (e j 3) := fun j =>
    ladder_ends (hr0 _) (hr1 _) (hr0 _) (hr1 _)
  have hes : ∀ j i, PiecewiseC1 I (e j i) 1 := fun j i => by
    have h1 := piecewiseC1_piece ha.piecewise (ht j).1 (hlt j j.2) (ht (j + 1)).2
    have h2 := piecewiseC1_piece ha'.piecewise (ht j).1 (hlt j j.2) (ht (j + 1)).2
    fin_cases i
    exacts [h1, hrs _, h2, hrs _]
  have hin : ∀ (j : Fin K) i, ∀ s ∈ Icc (0 : ℝ) 1, e j i s ∈ Metric.ball (a (t j)) d :=
    fun j i s hs => by
      obtain ⟨p1, p2⟩ := hpm j j.2 s hs
      have e1 := h4 _ p1 _ (ht j) (p2.trans_le (min_le_left _ _))
      have e2 := h4' _ p1 _ (ht j) (p2.trans_le (min_le_right _ _))
      have e3 := h4 _ (ht (j + 1)) _ (ht j) (by
        have := (hpm j j.2 1 ⟨zero_le_one, le_rfl⟩).2
        rw [one_mul, add_sub_cancel] at this
        exact this.trans_le (min_le_left _ _))
      have e4 := h2 _ (ht j)
      rw [dist_comm] at e4
      fin_cases i
      · exact Metric.mem_ball.2 (e1.trans (by linarith))
      · refine Metric.mem_ball.2 ((dist_triangle _ (a (t (j + 1))) _).trans_lt ?_)
        have := hrn (j + 1) s
        change dist (r (j + 1) s) _ + _ < _
        linarith
      · refine Metric.mem_ball.2 ((dist_triangle _ (a' (t j)) _).trans_lt ?_)
        change dist (a' _) _ + _ < _
        linarith
      · exact Metric.mem_ball.2 ((hrn j s).trans (by linarith))
  have hbk : ∀ j : Fin K, ∀ u ∈ Icc (0 : ℝ) 1, b u ∉ (k (a (t j))).source := fun j u hu h =>
    hsrc _ (ht j) _ (Metric.mem_ball.1 (hks _ h)) u hu rfl
  have hcell : ∀ j : Fin K, Apart b (bdry (e j 0) (e j 1) (e j 2) (e j 3)) := fun j u hu s hs h =>
    hbk j u hu (h ▸ bdry_mem (A := (k (a (t j))).source) (fun s hs => (hkρ _ _ (hin j 0 s hs)).1)
      (fun s hs => (hkρ _ _ (hin j 1 s hs)).1) (fun s hs => (hkρ _ _ (hin j 2 s hs)).1)
        (fun s hs => (hkρ _ _ (hin j 3 s hs)).1) s hs)
  choose l hl using fun j => exists_link hI hμ hb
    (isLoop_bdry (hends j) (hes j 0) (hes j 1) (hes j 2) (hes j 3)) (hcell j)
  have hl0 : ∀ j, l j = 0 := fun j => link_cell_eq_zero hμ (hk _) hb (hbk j) (hends j) (hes j)
    (fun i s hs => hkρ _ _ (hin j i s hs)) (hl j)
  have h5 := ladder_sum hI hμ hb ha ha' t0 tK ht hlt (r := r) (fun j _ => hrs j)
    (by simp only [r, t0, tK, ha.closed, ha'.closed]) (fun j _ => hr0 j) (fun j _ => hr1 j)
    hn.1.symm hn'.1.symm hbr (hn.symm hI hμ ha hb) (hn'.symm hI hμ ha' hb) hl
  rw [h5]; simp [hl0]

end MathlibExt.KhesinClosed
