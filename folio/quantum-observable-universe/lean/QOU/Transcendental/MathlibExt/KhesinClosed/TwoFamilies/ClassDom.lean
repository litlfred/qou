import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies.FootSpread

/-!
# The mean linking number of two families of loops: `class_dom`

One step towards `link_families`; see `TwoFamilies.lean`.

Archimedean step: T1 class_dom
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M} {Q : Type*}
  {m : M}
variable [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] [BorelSpace M]
  [IsFiniteMeasure ν] {P : Type*} {μ : ThreeForm I M}

/-- **The mean linking number with the loops of one class.** -/
theorem class_dom (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    (hal : ∀ p x, a p x 1 = a p x 0) {b : Q → M → ℝ → M} (hbs : ∀ q y, PiecewiseC1 I (b q y) 1)
    (hbl : ∀ q y, b q y 1 = b q y 0) (hbo : OffFam ν m b)
    (hsp : ∀ ℓ : Gauge I M, IsGauge ℓ → ∃ C : ℝ, 0 ≤ C ∧ ∀ q y, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
      ℓ (b q y t) (vel (b q y) t) ≤ C)
    {ε δ d : ℝ} (hd : 0 < d) (hε : 5 * ε ≤ d) (hδ : 5 * δ ≤ d) {c : ℝ≥0∞} (hc0 : c ≠ ⊤)
    (hc : ∀ q, ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A → A ⊆ Metric.ball m (3 * ε) →
      ν {y | b q y t ∈ A} ≤ c * ν A)
    {K : ℕ} (hK : 0 < K) {t : ℕ → ℝ} (t0 : t 0 = 0) (tK : t K = 1)
    (ht : ∀ j, t j ∈ Icc (0 : ℝ) 1) (hlt : ∀ j < K, t j < t (j + 1))
    (heq : ∀ q y, ∀ j < K, ∀ s ∈ Icc (t j) (t (j + 1)), 5 * dist (b q y s) (b q y (t j)) < d)
    {x : Fin K → M} {k k' : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ}
    (hk : ∀ j, SmoothChart I (k j)) (hk' : ∀ j, SmoothChart I (k' j))
    (hkρ : ∀ j, ∀ y ∈ Metric.ball (x j) d, y ∈ (k j).source ∧ nrm (k j y) ≤ ρ j)
    (hkρ' : ∀ j, ∀ y ∈ Metric.ball (x j) δ, y ∈ (k' j).source ∧ nrm (k' j y) ≤ ρ' j)
    (hkε : ∀ j, (k' j).source ⊆ Metric.ball (x j) ε) {q₀ : Q} {y₀ : M}
    (h₀ : InClass b t x δ q₀ y₀) (h₀m : ∀ s ∈ Icc (0 : ℝ) 1, b q₀ y₀ s ≠ m) :
    ∃ F : P → Q → M × M → ℝ≥0∞, Dom ν F ∧ ∀ p q, ∀ᵐ y ∂ν, InClass b t x δ q y →
      (∀ s ∈ Icc (0 : ℝ) 1, b q y s ≠ m) → ∀ᵐ x ∂ν, ∀ n : ℤ, Link μ (a p x) (b q y) n →
        ENNReal.ofReal |(n : ℝ)| ≤ F p q (x, y) := by
  set b₀ := b q₀ y₀ with hb₀
  have hb₀' : IsLoop I b₀ := ⟨hbs _ _, hbl _ _⟩
  -- the rungs
  let r : Fin K → Q → M → ℝ → M := fun j q y =>
    cseg (k' j) (k' j (foot b (t j) (x j) δ (b₀ (t j)) q y)) (k' j (b₀ (t j)))
  have hfoot : ∀ (j : Fin K) q y, foot b (t j) (x j) δ (b₀ (t j)) q y ∈ (k' j).source ∧
      nrm (k' j (foot b (t j) (x j) δ (b₀ (t j)) q y)) ≤ ρ' j := fun j q y =>
    hkρ' j _ (foot_near (h₀ j) q y)
  have hp : ∀ j : Fin K, b₀ (t j) ∈ (k' j).source ∧ nrm (k' j (b₀ (t j))) ≤ ρ' j := fun j =>
    hkρ' j _ (h₀ j)
  have hro : ∀ j, OffFam ν m (r j) := fun j => offFam_rung hI hμ hν (hk' j) (hkε j)
    (measurable_foot fun q => hbo.meas q _ (ht j)) (hfoot j) hc0
      (foot_spread fun q => hc q _ (ht j)) (hp j) (h₀m _ (ht j))
  have hrm : ∀ j q, ∀ᵐ y ∂ν, ∀ s ∈ Icc (0 : ℝ) 1, r j q y s ≠ m := fun j =>
    rung_misses hI hμ hν (hk' j) (hkε j) (hfoot j)
      (foot_spread fun q => hc q _ (ht j)) (hp j) (h₀m _ (ht j))
  have hrs : ∀ j q y, PiecewiseC1 I (r j q y) 1 := fun j q y => piecewiseC1_cseg (hk' j) _ _
  let rr : ℕ → Q → M → ℝ → M := fun j => r (wrap K hK j)
  let e : Fin K → Fin 4 → Q → M → ℝ → M := fun j i q y =>
    ladder (b q y) b₀ t (fun j => rr j q y) j i
  have hes : ∀ j i q y, PiecewiseC1 I (e j i q y) 1 := fun j i q y => by
    have h1 := piecewiseC1_piece (hbs q y) (ht j).1 (hlt j j.2) (ht (j + 1)).2
    have h2 := piecewiseC1_piece hb₀'.piecewise (ht j).1 (hlt j j.2) (ht (j + 1)).2
    fin_cases i
    exacts [h1, hrs _ q y, h2, hrs _ q y]
  have heo : ∀ j i, OffFam ν m (e j i) := fun j i => by
    fin_cases i
    · exact hbo.piece (ht j).1 (hlt j j.2).le (ht (j + 1)).2
    · exact hro _
    · refine offFam_curve (continuousOn_of_piecewise (hes j 2 q₀ y₀)) fun s hs => h₀m _ ?_
      have := piece_mem (hlt j j.2).le hs
      exact ⟨(ht j).1.trans this.1, this.2.trans (ht (j + 1)).2⟩
    · exact hro _
  -- the speeds
  have hE : ∀ j, ∃ E : ℝ, 0 ≤ E ∧ ∀ i q y, ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 →
      chartGauge (I := I) (k j) (ρ j) (e j i q y s) (vel (e j i q y) s) ≤ E := fun j => by
    have hℓ := isGauge_chart (hk j) (ρ j)
    obtain ⟨C, hC, h1⟩ := hsp _ hℓ
    choose D hD h2 using fun i => speed_cseg hℓ (hk' i) (ρ' i)
    have h3 : ∀ i, D i ≤ C + ∑ i, D i := fun i =>
      (Finset.single_le_sum (f := D) (fun i _ => hD i) (Finset.mem_univ i)).trans (by linarith)
    have h4 : C ≤ C + ∑ i,
        D i := by linarith [Finset.sum_nonneg fun i (_ : i ∈ Finset.univ) => hD i]
    have h5 : ∀ l q y, ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 →
        chartGauge (I := I) (k j) (ρ j) (r l q y s) (vel (r l q y) s) ≤ C + ∑ i, D i :=
      fun l q y => Eventually.of_forall fun s hs =>
        (h2 l _ _ (hfoot l q y).2 (hp l).2 s hs).trans (h3 l)
    refine ⟨C + ∑ i, D i, hC.trans h4, fun i q y => ?_⟩
    have h6 : ∀ q y, ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → chartGauge (I := I) (k j) (ρ j)
        (piece (b q y) (t j) (t (j + 1)) s) (vel (piece (b q y) (t j) (t (j + 1))) s) ≤
          C + ∑ i, D i := fun q y => by
      filter_upwards [speed_piece hℓ (hbs q y) hC (h1 q y) (ht j).1 (hlt j j.2) (ht (j + 1)).2]
        with s h hs using (h hs).trans h4
    fin_cases i
    exacts [h6 q y, h5 _ q y, h6 q₀ y₀, h5 _ q y]
  choose E hE0 hE1 using hE
  -- the ladder of a loop in the class
  have hb0 : ∀ j ≤ K, b₀ (t (wrap K hK j)) = b₀ (t j) := fun j hj =>
      loop_wrap hK t0 tK hb₀'.closed hj
  have hr0 : ∀ q y, InClass b t x δ q y → ∀ j ≤ K, rr j q y 0 = b q y (t j) := fun q y h j hj => by
    change cseg _ _ _ 0 = _
    rw [cseg_zero, (k' _).left_inv (hfoot _ q y).1, foot, if_pos (h _),
      loop_wrap hK t0 tK (hbl q y) hj]
  have hr1 : ∀ q y, ∀ j ≤ K, rr j q y 1 = b₀ (t j) := fun q y j hj => by
    change cseg _ _ _ 1 = _
    rw [cseg_one, (k' _).left_inv (hp _).1, hb0 j hj]
  have hin : ∀ q y, InClass b t x δ q y → ∀ (j : Fin K) i, ∀ s ∈ Icc (0 : ℝ) 1,
      e j i q y s ∈ Metric.ball (x j) d := fun q y h j i s hs => by
    have h1 : ∀ q y, InClass b t x δ q y →
        piece (b q y) (t j) (t (j + 1)) s ∈ Metric.ball (x j) d := fun q y h => by
      have h2 := heq q y j j.2 _ (piece_mem (hlt j j.2).le hs)
      rw [Metric.mem_ball]
      refine (dist_triangle _ (b q y (t j)) _).trans_lt ?_
      change dist (b q y (t j + s * (t (j + 1) - t j))) (b q y (t j)) + _ < _
      linarith [h j]
    have h2 : ∀ l, r l q y s ∈ Metric.ball (x l) ε := fun l => hkε l ((hk' l).symm_mem _)
    fin_cases i
    · exact h1 q y h
    · have h3 := Metric.mem_ball.1 (h2 (wrap K hK (j + 1)))
      have h4 := h₀ (wrap K hK (j + 1))
      rw [← hb₀, hb0 _ j.2, dist_comm] at h4
      have h5 := heq q₀ y₀ j j.2 (t (j + 1)) ⟨(hlt j j.2).le, le_rfl⟩
      have h6 := h₀ j
      change dist (r (wrap K hK (j + 1)) q y s) (x j) < d
      have h7 := dist_triangle4 (r (wrap K hK (j + 1)) q y s) (x (wrap K hK (j + 1)))
        (b₀ (t (j + 1))) (x j)
      have h8 := dist_triangle (b₀ (t (j + 1))) (b₀ (t j)) (x j)
      linarith
    · exact h1 q₀ y₀ h₀
    · have h3 := Metric.mem_ball.1 (h2 (wrap K hK j))
      change dist (r (wrap K hK j) q y s) (x j) < d
      rw [wrap_of_lt hK j.2] at h3 ⊢
      linarith
  choose F hF h1 using fun j => cell_dom hI hμ hν ha hal (heo j) (hk j) (ρ j) (hE0 j)
  obtain ⟨F₀, hF₀, h2⟩ := link_fixed (Q := Q) hI hμ hν ha hal hb₀' h₀m
  refine ⟨_, hF₀.add (Dom.sum Finset.univ hF), fun p q => ?_⟩
  filter_upwards [ae_all_iff.2 fun j => hrm j q] with y hy hcl hym
  have h3 : ∀ᵐ x ∂ν, ∀ j, Apart (a p x) (r j q y) := ae_all_iff.2 fun j =>
    ha.misses p _ (hrs j q y) (hy j)
  filter_upwards [h3, h2 p q y, ha.misses p _ (hbs q y) hym, ha.misses p _ hb₀'.piecewise h₀m]
    with x hx hx0 hxb hxb0 n hn
  have hal' : IsLoop I (a p x) := ⟨ha.smooth p x, hal p x⟩
  have hbl' : IsLoop I (b q y) := ⟨hbs q y, hbl q y⟩
  obtain ⟨n', hn'⟩ := exists_link hI hμ hal' hb₀' hxb0
  have hends : ∀ j : Fin K, CellEnds (e j 0 q y) (e j 1 q y) (e j 2 q y) (e j 3 q y) := fun j =>
    ladder_ends (hr0 q y hcl j j.2.le) (hr1 q y j j.2.le) (hr0 q y hcl (j + 1) j.2)
      (hr1 q y (j + 1) j.2)
  have hap : ∀ j i, Apart (a p x) (e j i q y) := fun j i => by
    have h1 : ∀ c, Apart (a p x) c → Apart (a p x) (piece c (t j) (t (j + 1))) :=
      fun c hc s hs u hu => hc s hs _ (by
        have := piece_mem (hlt j j.2).le hu
        exact ⟨(ht j).1.trans this.1, this.2.trans (ht (j + 1)).2⟩)
    fin_cases i
    exacts [h1 _ hxb, hx _, h1 _ hxb0, hx _]
  choose l hl using fun j => exists_link hI hμ hal'
    (isLoop_bdry (hends j) (hes j 0 q y) (hes j 1 q y) (hes j 2 q y) (hes j 3 q y))
      (fun s hs u hu => bdry_mem (A := {z | a p x s ≠ z}) (fun u hu => hap j 0 s hs u hu)
        (fun u hu => hap j 1 s hs u hu) (fun u hu => hap j 2 s hs u hu)
          (fun u hu => hap j 3 s hs u hu) u hu)
  have h4 := ladder_sum hI hμ hal' hbl' hb₀' t0 tK ht hlt (r := fun j => rr j q y)
    (fun j _ => hrs _ q y) (by simp only [rr, wrap_self]) (hr0 q y hcl) (hr1 q y) hxb hxb0
      (fun j _ => hx _) hn hn' hl
  rw [h4, Int.cast_add, Int.cast_sum]
  calc ENNReal.ofReal |(n' : ℝ) + ∑ j, ((l j : ℤ) : ℝ)|
      ≤ ENNReal.ofReal (|(n' : ℝ)| + ∑ j, |((l j : ℤ) : ℝ)|) := ENNReal.ofReal_le_ofReal
        ((abs_add_le _ _).trans (add_le_add le_rfl (Finset.abs_sum_le_sum_abs _ _)))
    _ = ENNReal.ofReal |(n' : ℝ)| + ∑ j, ENNReal.ofReal |((l j : ℤ) : ℝ)| := by
        rw [ENNReal.ofReal_add (abs_nonneg _) (Finset.sum_nonneg fun _ _ => abs_nonneg _),
          ENNReal.ofReal_sum_of_nonneg fun _ _ => abs_nonneg _]
    _ ≤ _ := add_le_add (hx0 n' hn') (Finset.sum_le_sum fun j _ => h1 j p q x y (hends j)
        (fun i => hes j i q y) (fun i s hs => hkρ j _ (hin q y hcl j i s hs)) (fun i => by
          filter_upwards [chart_speed (hk j) (hes j i q y) (hE1 j i q y)] with s h hs
          exact h hs (hkρ j _ (hin q y hcl j i s hs)).1 (hkρ j _ (hin q y hcl j i s hs)).2) _
              (hl j))

end

end MathlibExt.KhesinClosed
