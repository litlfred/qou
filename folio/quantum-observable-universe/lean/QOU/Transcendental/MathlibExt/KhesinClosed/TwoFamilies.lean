import QOU.Transcendental.MathlibExt.KhesinClosed.Rungs
import QOU.Transcendental.MathlibExt.KhesinClosed.LadderSum

/-!
# The mean linking number of two families of loops

Let `a` and `b` be families of loops on a closed simply connected 3-manifold that are spread out off
the points `m₁ ≠ m₂`. Then the linking numbers of the loops of `a` and `b` have a bound whose mean
over the two starting points is bounded uniformly in the parameters (`link_families`). The loops of
`b` fall into finitely many classes of nearby loops; in each class they are joined by a ladder to a
fixed loop.

Archimedean step: T1 a compact space has finite nets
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

/-- The index on the circle with `K` places. -/
def wrap (K : ℕ) (hK : 0 < K) (j : ℕ) : Fin K := if h : j < K then ⟨j, h⟩ else ⟨0, hK⟩

lemma wrap_of_lt {K : ℕ} (hK : 0 < K) {j : ℕ} (h : j < K) : wrap K hK j = ⟨j, h⟩ := dif_pos h

lemma wrap_self {K : ℕ} (hK : 0 < K) : wrap K hK K = wrap K hK 0 := by
  rw [wrap, dif_neg (lt_irrefl K), wrap_of_lt hK hK]

omit [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] in
lemma loop_wrap {K : ℕ} (hK : 0 < K) {t : ℕ → ℝ} (t0 : t 0 = 0) (tK : t K = 1) {c : ℝ → M}
    (hc : c 1 = c 0) {j : ℕ} (hj : j ≤ K) : c (t (wrap K hK j)) = c (t j) := by
  rcases Nat.lt_or_eq_of_le hj with h | rfl
  · rw [wrap_of_lt hK h]
  · rw [wrap, dif_neg (lt_irrefl _), t0, tK, hc]

omit [ChartedSpace H M] in
lemma OffFam.piece {e : Q → M → ℝ → M} (h : OffFam ν m e) {u v : ℝ} (hu : 0 ≤ u) (huv : u ≤ v)
    (hv : v ≤ 1) : OffFam ν m fun q y => piece (e q y) u v := by
  have h1 : ∀ s ∈ Icc (0 : ℝ) 1, u + s * (v - u) ∈ Icc (0 : ℝ) 1 := fun s hs => by
    have := piece_mem huv hs
    exact ⟨hu.trans this.1, this.2.trans hv⟩
  obtain ⟨U, hU, c, hc, h2⟩ := h.off
  exact ⟨⟨U, hU, c, hc, fun q t ht => h2 q _ (h1 t ht)⟩, fun q t ht => h.meas q _ (h1 t ht),
    fun q y => (h.cont q y).comp (by fun_prop) h1⟩

omit [MeasurableSpace M] in
lemma speed_piece {ℓ : Gauge I M} (hℓ : IsGauge ℓ) {c : ℝ → M} (hc : PiecewiseC1 I c 1) {C : ℝ}
    (hC : 0 ≤ C) (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (c t) (vel c t) ≤ C) {u v : ℝ} (hu : 0 ≤ u)
    (huv : u < v) (hv : v ≤ 1) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ℓ (piece c u v t) (vel (piece c u v) t) ≤ C := by
  have h1 := gauge_affine hℓ hc h (c' := piece c u v) (α := v - u) (β := u) (sub_pos.2 huv).ne'
    (isOpen_Ioo (a := 0) (b := 1)) (fun t ht => by
      have := piece_mem huv.le (Ioo_subset_Icc_self ht)
      rw [mul_comm, add_comm]
      exact ⟨hu.trans this.1, this.2.trans hv⟩) fun t _ => by
        change c (u + t * (v - u)) = _
        rw [mul_comm, add_comm]
  have h3 : ∀ᵐ t : ℝ, t ∉ ({0, 1} : Set ℝ) :=
    measure_eq_zero_iff_ae_notMem.1 (((countable_singleton 1).insert _).measure_zero _)
  filter_upwards [h1, h3] with t h1 h3 ht
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at h3
  refine (h1 ⟨lt_of_le_of_ne ht.1 (Ne.symm h3.1), lt_of_le_of_ne ht.2 h3.2⟩).trans ?_
  rw [abs_of_pos (sub_pos.2 huv)]
  exact mul_le_of_le_one_left hC (by linarith)

/-- The loops of `b` that are near the points `x j` at the times `t j`. -/
def InClass {K : ℕ} (b : Q → M → ℝ → M) (t : ℕ → ℝ) (x : Fin K → M) (δ : ℝ) (q : Q) (y : M) :
    Prop :=
  ∀ j : Fin K, dist (b q y (t j)) (x j) < δ

/-- The starting point of a rung: the point of the loop, if it is near `x`, and otherwise `p`. -/
def foot (b : Q → M → ℝ → M) (t : ℝ) (x : M) (δ : ℝ) (p : M) (q : Q) (y : M) : M :=
  if dist (b q y t) x < δ then b q y t else p

section foot

variable {b : Q → M → ℝ → M} {t : ℝ} {x p : M} {δ : ℝ}

omit [ChartedSpace H M] [MeasurableSpace M] in
lemma foot_near (hp : dist p x < δ) (q : Q) (y : M) : foot b t x δ p q y ∈ Metric.ball x δ := by
  unfold foot
  split_ifs with h
  · exact h
  · exact hp

omit [ChartedSpace H M] in
lemma measurable_foot [BorelSpace M] (h : ∀ q, Measurable fun y => b q y t) (q : Q) :
    Measurable (foot b t x δ p q) :=
  Measurable.ite (measurableSet_lt ((continuous_id.dist continuous_const).measurable.comp (h q))
    measurable_const) (h q) measurable_const

omit [ChartedSpace H M] in
lemma foot_spread {U : Set M} {c : ℝ≥0∞} (h : ∀ q, ∀ A, MeasurableSet A → A ⊆ U →
    ν {y | b q y t ∈ A} ≤ c * ν A) (q : Q) (A : Set M) (hA : MeasurableSet A) (hAU : A ⊆ U)
    (hpA : p ∉ A) : ν {y | foot b t x δ p q y ∈ A} ≤ c * ν A := by
  refine (measure_mono fun y hy => ?_).trans (h q A hA hAU)
  have hy' : foot b t x δ p q y ∈ A := hy
  unfold foot at hy'
  split_ifs at hy' with h1
  · exact hy'
  · exact absurd hy' hpA

end foot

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

/-- **The mean linking number of two families of loops** is bounded uniformly in the parameters. -/
theorem link_families (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) {a : P → M → ℝ → M} (ha : Fam I ν m a)
    (hal : ∀ p x, a p x 1 = a p x 0) {m' : M} {b : Q → M → ℝ → M} (hb : Fam I ν m' b)
    (hbl : ∀ q y, b q y 1 = b q y 0) (hm : m ≠ m') :
    ∃ F : P → Q → M × M → ℝ≥0∞, Dom ν F ∧ ∀ p q, ∀ᵐ y ∂ν, ∀ᵐ x ∂ν, ∀ n : ℤ,
      Link μ (a p x) (b q y) n → ENNReal.ofReal |(n : ℝ)| ≤ F p q (x, y) := by
  have hbo : OffFam ν m b :=
      ⟨hb.off hm, hb.meas, fun q y => continuousOn_of_piecewise (hb.smooth q y)⟩
  obtain ⟨U, hU, c, hc0, hc⟩ := hb.off hm
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 hU
  obtain ⟨d, hd, hch⟩ := exists_chart_ball (I := I) (M := M) hI one_pos
  let ε := min (r / 3) (d / 5)
  have hε : 0 < ε := lt_min (by positivity) (by positivity)
  have hε1 : 3 * ε ≤ r := by have := min_le_left (r / 3) (d / 5); simp only [ε]; linarith
  have hε2 : 5 * ε ≤ d := by have := min_le_right (r / 3) (d / 5); simp only [ε]; linarith
  obtain ⟨δ', hδ', hch'⟩ := exists_chart_ball (I := I) (M := M) hI hε
  let δ := min δ' (d / 5)
  have hδ : 0 < δ := lt_min hδ' (by positivity)
  have hδ2 : 5 * δ ≤ d := by have := min_le_right δ' (d / 5); simp only [δ]; linarith
  choose k ρ hk hkρ _ using hch
  choose k' ρ' hk' hkρ' hkε using hch'
  -- the times
  obtain ⟨η, hη, heq⟩ := hb.equi (d / 5) (by positivity)
  obtain ⟨K', hK'⟩ := exists_nat_one_div_lt hη
  let K := K' + 1
  have hK : 0 < K := Nat.succ_pos _
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  let t : ℕ → ℝ := fun j => min 1 (j / K)
  have ht1 : ∀ j ≤ K, t j = j / K := fun j hj =>
    min_eq_right ((div_le_one hKr).2 (Nat.cast_le.2 hj))
  have ht : ∀ j, t j ∈ Icc (0 : ℝ) 1 := fun j =>
    ⟨le_min zero_le_one (by positivity), min_le_left _ _⟩
  have hstep : ∀ j < K, t (j + 1) = t j + 1 / K := fun j hj => by
    rw [ht1 _ hj, ht1 _ hj.le]; push_cast; ring
  have hlt : ∀ j < K, t j < t (j + 1) := fun j hj => by
    rw [hstep j hj]; have : (0 : ℝ) < 1 / K := by positivity
    linarith
  have heq' : ∀ q y, ∀ j < K, ∀ s ∈ Icc (t j) (t (j + 1)), 5 * dist (b q y s) (b q y (t j)) < d :=
    fun q y j hj s hs => by
      have h1 := heq q y s ⟨(ht j).1.trans hs.1, hs.2.trans (ht _).2⟩ (t j) (ht j) (by
        rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.2 hs.1)]
        have h2 := hs.2
        rw [hstep j hj] at h2
        have h3 : (1 : ℝ) / K < η := by simpa [K] using hK'
        linarith)
      linarith
  -- the classes
  obtain ⟨s, -, hsf, hs⟩ := Metric.totallyBounded_iff.1 (isCompact_univ (X := M)).totallyBounded δ
      hδ
    |>.imp fun s h => (⟨trivial, h.1, h.2⟩ : True ∧ s.Finite ∧ _)
  haveI := hsf.fintype
  have h1 : ∀ σ : Fin K → s, ∃ F : P → Q → M × M → ℝ≥0∞, Dom ν F ∧ ∀ p q, ∀ᵐ y ∂ν,
      InClass b t (fun j => (σ j : M)) δ q y → (∀ s ∈ Icc (0 : ℝ) 1, b q y s ≠ m) →
        ∀ᵐ x ∂ν, ∀ n : ℤ, Link μ (a p x) (b q y) n → ENNReal.ofReal |(n : ℝ)| ≤ F p q (x, y) :=
    fun σ => by
      by_cases h : ∃ q y, InClass b t (fun j => (σ j : M)) δ q y ∧
          ∀ s ∈ Icc (0 : ℝ) 1, b q y s ≠ m
      · obtain ⟨q₀, y₀, h2, h3⟩ := h
        exact class_dom hI hμ hν ha hal hb.smooth hbl hbo hb.speed hd hε2 hδ2 hc0
          (fun q t ht A hA hAU => hc q t ht A hA
            (hAU.trans ((Metric.ball_subset_ball hε1).trans hrU))) hK
          (by rw [ht1 0 hK.le, Nat.cast_zero, zero_div]) (by rw [ht1 K le_rfl, div_self hKr.ne'])
          ht hlt heq' (fun j => hk _) (fun j => hk' _) (fun j => hkρ _)
          (fun j y hy => hkρ' _ y (Metric.ball_subset_ball (min_le_left _ _) hy)) (fun j => hkε _)
          h2 h3
      · exact ⟨fun _ _ _ => 0, ⟨0, ENNReal.zero_ne_top, fun _ _ => ⟨measurable_const, by simp⟩⟩,
          fun p q => Eventually.of_forall fun y h2 h3 => absurd ⟨q, y, h2, h3⟩ h⟩
  choose F hF h2 using h1
  refine ⟨_, Dom.sum Finset.univ hF, fun p q => ?_⟩
  filter_upwards [ae_all_iff.2 fun σ => h2 σ p q, hb.misses q (fun _ => m) (piecewiseC1_const m)
    fun _ _ => hm] with y hy hym
  have h3 : ∀ j : Fin K, ∃ z : s, dist (b q y (t j)) z < δ := fun j => by
    obtain ⟨z, hz, h4⟩ := mem_iUnion₂.1 (hs (mem_univ (b q y (t j))))
    exact ⟨⟨z, hz⟩, h4⟩
  choose σ hσ using h3
  filter_upwards [hy σ hσ fun s hs => hym s hs 0 ⟨le_rfl, zero_le_one⟩] with x hx n hn
  exact (hx n hn).trans (Finset.single_le_sum (f := fun σ => F σ p q (x, y))
    (fun _ _ => zero_le _) (Finset.mem_univ σ))

end

end MathlibExt.KhesinClosed
