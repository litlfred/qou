import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies

/-!
# Closed polygons and ladders with equal steps

`grid K j` is the time `j / K`. A curve is piecewise `C¹` if its pieces between the times of the
grid are (`piecewiseC1_of_pieces`), so edges that fit together form a loop (`isLoop_poly`). The
linking numbers of a loop with two loops that are joined by a ladder in charts differ at most by a
multiple of the absolute Gauss integrals with the edges of the cells (`ladder_le`).

Archimedean step: T1 the integer part of a real number
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
  MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

/-! ### The grid -/

/-- The times `j / K`. -/
def grid (K : ℕ) (j : ℕ) : ℝ := min 1 (j / K)

section grid

variable {K : ℕ} (hK : 0 < K)

lemma grid_zero : grid K 0 = 0 := by simp [grid]

include hK

lemma grid_of_le {j : ℕ} (hj : j ≤ K) : grid K j = j / K :=
  min_eq_right ((div_le_one (Nat.cast_pos.2 hK)).2 (Nat.cast_le.2 hj))

lemma grid_self : grid K K = 1 := by
  rw [grid_of_le hK le_rfl, div_self (Nat.cast_pos.2 hK).ne']

omit hK in
lemma grid_mem (j : ℕ) : grid K j ∈ Icc (0 : ℝ) 1 :=
  ⟨le_min zero_le_one (by positivity), min_le_left _ _⟩

lemma grid_step {j : ℕ} (hj : j < K) : grid K (j + 1) - grid K j = 1 / K := by
  rw [grid_of_le hK hj, grid_of_le hK hj.le]; push_cast; ring

lemma grid_lt {j : ℕ} (hj : j < K) : grid K j < grid K (j + 1) := by
  have h1 := grid_step hK hj
  have : (0 : ℝ) < 1 / K := by have := (Nat.cast_pos (α := ℝ)).2 hK; positivity
  linarith

/-- Every time is in a step. -/
lemma exists_step {s : ℝ} (h0 : 0 ≤ s) (h1 : s < 1) : ∃ j < K, grid K j ≤ s ∧
    s < grid K (j + 1) := by
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  have h2 : 0 ≤ s * K := by positivity
  have h3 : ⌊s * K⌋₊ < K := (Nat.floor_lt h2).2 (by nlinarith)
  refine ⟨⌊s * K⌋₊, h3, ?_, ?_⟩
  · rw [grid_of_le hK h3.le, div_le_iff₀ hKr]; exact Nat.floor_le h2
  · rw [grid_of_le hK h3, lt_div_iff₀ hKr]; push_cast; exact Nat.lt_floor_add_one _

end grid

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- **A curve with piecewise `C¹` pieces.** -/
lemma piecewiseC1_of_pieces {K : ℕ} (hK : 0 < K) {b : ℝ → M}
    (h : ∀ j < K, PiecewiseC1 I (piece b (grid K j) (grid K (j + 1))) 1) : PiecewiseC1 I b 1 := by
  choose S hS using fun j : Fin K => h j j.2
  refine ⟨(Finset.range (K + 1)).image (grid K) ∪ Finset.univ.biUnion fun j : Fin K =>
    (S j).image fun r => grid K j + r * (grid K (j + 1) - grid K j), fun s t hs hst ht hd => ?_⟩
  obtain ⟨j, hj, h1, h2⟩ := exists_step hK hs (hst.trans_le ht)
  have h3 : t ≤ grid K (j + 1) := by
    by_contra h4
    exact disjoint_left.1 hd ⟨h2, not_le.1 h4⟩ (Finset.mem_coe.2 (Finset.mem_union_left _
      (Finset.mem_image.2 ⟨j + 1, Finset.mem_range.2 (by omega), rfl⟩)))
  have hw : 0 < grid K (j + 1) - grid K j := sub_pos.2 (grid_lt hK hj)
  set u := grid K j
  set w := grid K (j + 1) - u with hwd
  have hc : ContDiff ℝ 1 fun r : ℝ => (r - u) / w := by fun_prop
  have h5 := (hS ⟨j, hj⟩ ((s - u) / w) ((t - u) / w) (div_nonneg (by linarith) hw.le)
    (div_lt_div_of_pos_right (by linarith) hw) ((div_le_one hw).2 (by linarith))
      (disjoint_left.2 fun r hr hrS => by
        have a1 := (div_lt_iff₀ hw).1 hr.1
        have a2 := (lt_div_iff₀ hw).1 hr.2
        have a3 : u + r * w ∈ Ioo s t := ⟨by linarith, by linarith⟩
        exact disjoint_left.1 hd a3 (Finset.mem_coe.2
          (Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨⟨j, hj⟩, Finset.mem_univ _,
            Finset.mem_image.2 ⟨r, hrS, rfl⟩⟩))))).comp (s := Icc s t)
        hc.contMDiff.contMDiffOn fun r hr =>
          ⟨div_le_div_of_nonneg_right (by linarith [hr.1]) hw.le,
            div_le_div_of_nonneg_right (by linarith [hr.2]) hw.le⟩
  refine h5.congr fun r _ => ?_
  simp only [Function.comp_apply, piece]
  rw [← hwd, div_mul_cancel₀ _ hw.ne']
  congr 1; ring

/-- The polygon with the edges `e j`. -/
def poly {K : ℕ} (hK : 0 < K) (e : Fin K → ℝ → M) (t : ℝ) : M :=
  e (wrap K hK ⌊t * K⌋₊) (t * K - ⌊t * K⌋₊)

omit [MetricSpace M] [ChartedSpace H M] in
lemma poly_piece {K : ℕ} (hK : 0 < K) {e : Fin K → ℝ → M}
    (he : ∀ j : Fin K, e j 1 = e (wrap K hK (j + 1)) 0) (j : Fin K) :
    ∀ s ∈ Icc (0 : ℝ) 1, piece (poly hK e) (grid K j) (grid K (j + 1)) s = e j s := fun s hs => by
  have hKr : (0 : ℝ) < K := Nat.cast_pos.2 hK
  have h1 : (grid K j + s * (grid K (j + 1) - grid K j)) * K = j + s := by
    rw [grid_step hK j.2, grid_of_le hK j.2.le]; field_simp
  rw [piece, poly, h1]
  rcases hs.2.lt_or_eq with h | rfl
  · have h2 : ⌊(j : ℝ) + s⌋₊ = j := by
      rw [Nat.floor_eq_iff (add_nonneg (Nat.cast_nonneg _) hs.1)]
      exact ⟨by linarith [hs.1], by linarith⟩
    rw [h2, wrap_of_lt hK j.2, add_sub_cancel_left]
  · have h2 : ⌊(j : ℝ) + 1⌋₊ = j + 1 := by
      have : ((j : ℝ) + 1) = ((j + 1 : ℕ) : ℝ) := by push_cast; rfl
      rw [this, Nat.floor_natCast]
    rw [h2, he j]; congr 1; push_cast; ring

/-- A piecewise `C¹` curve depends only on the times in the unit interval. -/
lemma piecewiseC1_congr {a b : ℝ → M} (h : PiecewiseC1 I a 1)
    (hab : ∀ s ∈ Icc (0 : ℝ) 1, b s = a s) : PiecewiseC1 I b 1 := by
  obtain ⟨S, hS⟩ := h
  exact ⟨S, fun s t h0 hst h1 hd => (hS s t h0 hst h1 hd).congr fun r hr =>
    hab r ⟨h0.trans hr.1, hr.2.trans h1⟩⟩

/-- **The closed polygon is a loop.** -/
lemma isLoop_poly {K : ℕ} (hK : 0 < K) {e : Fin K → ℝ → M} (hs : ∀ j, PiecewiseC1 I (e j) 1)
    (he : ∀ j : Fin K, e j 1 = e (wrap K hK (j + 1)) 0) : IsLoop I (poly hK e) := by
  refine ⟨piecewiseC1_of_pieces hK fun j hj => piecewiseC1_congr (hs ⟨j, hj⟩)
    (poly_piece hK he ⟨j, hj⟩), ?_⟩
  have h1 : ⌊(1 : ℝ) * K⌋₊ = K := by rw [one_mul, Nat.floor_natCast]
  have h2 : ⌊(0 : ℝ) * K⌋₊ = 0 := by rw [zero_mul, Nat.floor_zero]
  rw [poly, poly, h1, h2, wrap_self hK]
  congr 1; simp

omit [MetricSpace M] [ChartedSpace H M] in
/-- A property of all points of the pieces holds for all points. -/
lemma forall_of_pieces {K : ℕ} (hK : 0 < K) {b : ℝ → M} {p : M → Prop}
    (h : ∀ j < K, ∀ s ∈ Icc (0 : ℝ) 1, p (piece b (grid K j) (grid K (j + 1)) s)) :
    ∀ s ∈ Icc (0 : ℝ) 1, p (b s) := fun s hs => by
  have key : ∀ j < K, grid K j ≤ s → s ≤ grid K (j + 1) → p (b s) := fun j hj h1 h2 => by
    have hw : 0 < grid K (j + 1) - grid K j := sub_pos.2 (grid_lt hK hj)
    have h3 := h j hj ((s - grid K j) / (grid K (j + 1) - grid K j))
      ⟨div_nonneg (by linarith) hw.le, (div_le_one hw).2 (by linarith)⟩
    rwa [piece, div_mul_cancel₀ _ hw.ne', add_sub_cancel] at h3
  rcases hs.2.lt_or_eq with h4 | rfl
  · obtain ⟨j, hj, h1, h2⟩ := exists_step hK hs.1 h4
    exact key j hj h1 h2.le
  · obtain ⟨n, rfl⟩ : ∃ n, K = n + 1 := ⟨K - 1, by omega⟩
    exact key n (by omega) (grid_mem _).2 (grid_self hK).ge

variable [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] {μ : ThreeForm I M}

/-- **The linking numbers along a ladder in charts.** -/
theorem ladder_le (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    {a b b' : ℝ → M} (ha : IsLoop I a) (hb : IsLoop I b) (hb' : IsLoop I b') {K : ℕ} (hK : 0 < K)
    {r : Fin K → ℝ → M} (hr : ∀ j, PiecewiseC1 I (r j) 1) (r0 : ∀ j : Fin K, r j 0 = b (grid K j))
    (r1 : ∀ j : Fin K, r j 1 = b' (grid K j)) (hab : Apart a b) (hab' : Apart a b')
    (har : ∀ j, Apart a (r j)) {l : Fin K → OpenPartialHomeomorph M R3} {ρ E R : Fin K → ℝ}
    (hl : ∀ j, SmoothChart I (l j)) (hE0 : ∀ j, 0 ≤ E j) (hR : ∀ j, ρ j + 4 * E j < R j)
    (hin : ∀ (j : Fin K) i, ∀ t ∈ Icc (0 : ℝ) 1,
      ladder b b' (grid K) (fun j => r (wrap K hK j)) j i t ∈ chartCBall (l j) (ρ j))
    (hE : ∀ (j : Fin K) i, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t =>
      l j (ladder b b' (grid K) (fun j => r (wrap K hK j)) j i t)) t) ≤ E j)
    {n n' : ℤ} (hn : Link μ a b n) (hn' : Link μ a b' n') :
    ENNReal.ofReal |(n : ℝ)| ≤ ENNReal.ofReal |(n' : ℝ)| + ∑ j : Fin K, 4 * ∑ i,
      absGauss (l j) (R j) a (ladder b b' (grid K) (fun j => r (wrap K hK j)) j i) := by
  set t := grid K
  have t0 : t 0 = 0 := grid_zero
  have tK : t K = 1 := grid_self hK
  have ht : ∀ j, t j ∈ Icc (0 : ℝ) 1 := grid_mem
  have hlt : ∀ j < K, t j < t (j + 1) := fun j hj => grid_lt hK hj
  let rr : ℕ → ℝ → M := fun j => r (wrap K hK j)
  let e : Fin K → Fin 4 → ℝ → M := fun j i => ladder b b' t rr j i
  have hr0 : ∀ j ≤ K, rr j 0 = b (t j) := fun j hj =>
    (r0 _).trans (loop_wrap hK t0 tK hb.closed hj)
  have hr1 : ∀ j ≤ K, rr j 1 = b' (t j) := fun j hj =>
    (r1 _).trans (loop_wrap hK t0 tK hb'.closed hj)
  have hes : ∀ j i, PiecewiseC1 I (e j i) 1 := fun j i => by
    have h1 := piecewiseC1_piece hb.piecewise (ht j).1 (hlt j j.2) (ht (j + 1)).2
    have h2 := piecewiseC1_piece hb'.piecewise (ht j).1 (hlt j j.2) (ht (j + 1)).2
    fin_cases i
    exacts [h1, hr _, h2, hr _]
  have hends : ∀ j : Fin K, CellEnds (e j 0) (e j 1) (e j 2) (e j 3) := fun j =>
    ladder_ends (hr0 j j.2.le) (hr1 j j.2.le) (hr0 (j + 1) j.2) (hr1 (j + 1) j.2)
  have hap : ∀ j i, Apart a (e j i) := fun j i => by
    have h1 : ∀ c, Apart a c → Apart a (piece c (t j) (t (j + 1))) :=
      fun c hc s hs u hu => hc s hs _ (by
        have := piece_mem (hlt j j.2).le hu
        exact ⟨(ht j).1.trans this.1, this.2.trans (ht (j + 1)).2⟩)
    fin_cases i
    exacts [h1 _ hab, har _, h1 _ hab', har _]
  choose m hm using fun j => exists_link hI hμ ha
    (isLoop_bdry (hends j) (hes j 0) (hes j 1) (hes j 2) (hes j 3))
      (fun s hs u hu => bdry_mem (A := {z | a s ≠ z}) (fun u hu => hap j 0 s hs u hu)
        (fun u hu => hap j 1 s hs u hu) (fun u hu => hap j 2 s hs u hu)
          (fun u hu => hap j 3 s hs u hu) u hu)
  have h4 := ladder_sum hI hμ ha hb hb' t0 tK ht hlt (r := rr) (fun j _ => hr _)
    (by simp only [rr, wrap_self]) hr0 hr1 hab hab' (fun j _ => har _) hn hn' hm
  rw [h4, Int.cast_add, Int.cast_sum]
  calc ENNReal.ofReal |(n' : ℝ) + ∑ j, ((m j : ℤ) : ℝ)|
      ≤ ENNReal.ofReal (|(n' : ℝ)| + ∑ j, |((m j : ℤ) : ℝ)|) := ENNReal.ofReal_le_ofReal
        ((abs_add_le _ _).trans (add_le_add le_rfl (Finset.abs_sum_le_sum_abs _ _)))
    _ = ENNReal.ofReal |(n' : ℝ)| + ∑ j, ENNReal.ofReal |((m j : ℤ) : ℝ)| := by
        rw [ENNReal.ofReal_add (abs_nonneg _) (Finset.sum_nonneg fun _ _ => abs_nonneg _),
          ENNReal.ofReal_sum_of_nonneg fun _ _ => abs_nonneg _]
    _ ≤ _ := add_le_add le_rfl (Finset.sum_le_sum fun j _ =>
        link_cell_gauss hμ (hl j) (hE0 j) (hR j) ha (hends j) (hes j) (hin j) (hE j) (hm j))

end

end MathlibExt.KhesinClosed
