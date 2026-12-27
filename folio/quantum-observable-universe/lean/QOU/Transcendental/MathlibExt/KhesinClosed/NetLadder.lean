import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon

/-!
# Ladders between loops near the same net

Two loops that are near the points `x j` of a net at the times of the grid are joined by a ladder
whose rungs are segments of the small charts. Their linking numbers with a third loop differ at most
by a sum of absolute Gauss integrals (`Net.ladder_bound`), with constants that depend only on the
net and on the speeds.

Archimedean step: T1 a ladder has finitely many cells
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- The loop `b` is near the points `x j` at the times of the grid. -/
structure NearNet {K : ℕ} (d δ : ℝ) (x : Fin K → M) (b : ℝ → M) : Prop where
  at_grid : ∀ j : Fin K, b (grid K j) ∈ Metric.ball (x j) δ
  step : ∀ j : Fin K, ∀ s ∈ Icc (0 : ℝ) 1,
    piece b (grid K j) (grid K (j + 1)) s ∈ Metric.ball (x j) d

/-- The rung between the curves `b` and `b'` at the time `j / K`. -/
def rungP {K : ℕ} (κ : Fin K → OpenPartialHomeomorph M R3) (b b' : ℝ → M) (j : Fin K) : ℝ → M :=
  cseg (κ j) (κ j (b (grid K j))) (κ j (b' (grid K j)))

/-- The sum of the absolute Gauss integrals of `a` with the edges of the ladder. -/
def ladG {K : ℕ} (hK : 0 < K) (l κ : Fin K → OpenPartialHomeomorph M R3) (R : Fin K → ℝ)
    (a b b' : ℝ → M) : ℝ≥0∞ :=
  ∑ j : Fin K, 4 * (absGauss (l j) (R j) a (piece b (grid K j) (grid K (j + 1))) +
    absGauss (l j) (R j) a (rungP κ b b' (wrap K hK (j + 1))) +
      absGauss (l j) (R j) a (piece b' (grid K j) (grid K (j + 1))) +
        absGauss (l j) (R j) a (rungP κ b b' j))

namespace Net

variable {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')

include N

lemma rung_mem (b b' : ℝ → M) (j : Fin K) (t : ℝ) :
    rungP κ b b' j t ∈ Metric.ball (x j) ε := N.κs j ((N.hκ j).symm_mem _)

variable [CompactSpace M] [IsManifold I ∞ M]

omit [CompactSpace M] [IsManifold I ∞ M] in
/-- The speeds of the rungs in the charts. -/
lemma exists_rung_speed : ∃ E : Fin K → ℝ, (∀ j, 0 ≤ E j) ∧ ∀ (j m : Fin K) (p q : R3),
    nrm p ≤ ρ' m → nrm q ≤ ρ' m → ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
      cseg (κ m) p q t ∈ chartCBall (l j) (ρ j) →
        nrm (deriv (fun t => l j (cseg (κ m) p q t)) t) ≤ E j := by
  choose D hD h using fun j m => speed_cseg (isGauge_chart (N.hl j) (ρ j)) (N.hκ m) (ρ' m)
  refine ⟨fun j => ∑ m, D j m, fun j => Finset.sum_nonneg fun m _ => hD j m,
    fun j m p q hp hq => ?_⟩
  filter_upwards [chart_speed (N.hl j) (piecewiseC1_cseg (N.hκ m) p q) (Eventually.of_forall
    fun t ht => h j m p q hp hq t ht)] with t h1 ht hm
  exact (h1 ht hm.1 hm.2).trans
    (Finset.single_le_sum (f := D j) (fun m _ => hD j m) (Finset.mem_univ m))

variable [SimplyConnectedSpace M] {μ : ThreeForm I M}

/-- **The linking numbers of a loop with two loops near the same net.** -/
theorem ladder_bound (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    (A : Fin K → ℝ) (hA : ∀ j, 0 ≤ A j) : ∃ R : Fin K → ℝ, (∀ j, ρ j < R j) ∧
      ∀ a b b' : ℝ → M, IsLoop I a → IsLoop I b → IsLoop I b' →
        (∀ j : Fin K, b (grid K j) ∈ Metric.ball (x j) δ) →
        (∀ j : Fin K, b' (grid K j) ∈ Metric.ball (x j) δ) →
        (∀ j : Fin K, ∀ s ∈ Icc (0 : ℝ) 1,
          piece b (grid K j) (grid K (j + 1)) s ∈ chartCBall (l j) (ρ j)) →
        (∀ j : Fin K, ∀ s ∈ Icc (0 : ℝ) 1,
          piece b' (grid K j) (grid K (j + 1)) s ∈ chartCBall (l j) (ρ j)) →
        (∀ j : Fin K, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
          nrm (deriv (fun t => l j (piece b (grid K j) (grid K (j + 1)) t)) t) ≤ A j) →
        (∀ j : Fin K, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
          nrm (deriv (fun t => l j (piece b' (grid K j) (grid K (j + 1)) t)) t) ≤ A j) →
        Apart a b → Apart a b' → (∀ j, Apart a (rungP κ b b' j)) → ∀ n n' : ℤ, Link μ a b n →
          Link μ a b' n' → ENNReal.ofReal |(n : ℝ)| ≤
            ENNReal.ofReal |(n' : ℝ)| + ladG hK l κ R a b b' := by
  obtain ⟨E, hE, h⟩ := N.exists_rung_speed
  refine ⟨fun j => ρ j + 4 * (A j + E j) + 1, fun j => by linarith [hA j, hE j],
    fun a b b' ha hb hb' gb gb' sb sb' vb vb' hab hab' har n n' hn hn' => ?_⟩
  have c1 : ∀ m, nrm (κ m (b (grid K m))) ≤ ρ' m := fun m => (N.κb m (gb m)).2
  have c2 : ∀ m, nrm (κ m (b' (grid K m))) ≤ ρ' m := fun m => (N.κb m (gb' m)).2
  have r1 : ∀ j t, rungP κ b b' j t ∈ chartCBall (l j) (ρ j) := fun j t =>
    N.lb j (Metric.ball_subset_ball (N.εd j) (N.rung_mem b b' j t))
  have r2 : ∀ j : Fin K, ∀ t, rungP κ b b' (wrap K hK (j + 1)) t ∈ chartCBall (l j) (ρ j) :=
    fun j t => N.lb j (Metric.ball_subset_ball' (by linarith [N.adj j])
      (N.rung_mem b b' (wrap K hK (j + 1)) t))
  have e1 : ∀ j : Fin K, wrap K hK (j : ℕ) = j := fun j => wrap_of_lt hK j.2
  have r3 : ∀ j : Fin K, ∀ t, rungP κ b b' (wrap K hK j) t ∈ chartCBall (l j) (ρ j) :=
    fun j t => by rw [e1]; exact r1 j t
  have key := ladder_le hI hμ ha hb hb' hK (r := rungP κ b b')
    (fun j => piecewiseC1_cseg (N.hκ j) _ _)
    (fun j => by rw [rungP, cseg_zero, (κ j).left_inv (N.κb j (gb j)).1])
    (fun j => by rw [rungP, cseg_one, (κ j).left_inv (N.κb j (gb' j)).1]) hab hab' har
    (l := l) (ρ := ρ) (E := fun j => A j + E j) (R := fun j => ρ j + 4 * (A j + E j) + 1) N.hl
    (fun j => add_nonneg (hA j) (hE j)) (fun j => by linarith)
    (fun j i t ht => by
      fin_cases i
      exacts [sb j t ht, r2 j t, sb' j t ht, r3 j t])
    (fun j i => by
      fin_cases i
      · filter_upwards [vb j] with t h1 ht using (h1 ht).trans (by linarith [hE j])
      · filter_upwards [h j (wrap K hK (j + 1)) _ _ (c1 _) (c2 _)] with t h1 ht
        exact (h1 ht (r2 j t)).trans (by linarith [hA j])
      · filter_upwards [vb' j] with t h1 ht using (h1 ht).trans (by linarith [hE j])
      · filter_upwards [h j (wrap K hK j) _ _ (c1 _) (c2 _)] with t h1 ht
        exact (h1 ht (r3 j t)).trans (by linarith [hA j])) hn hn'
  refine key.trans (le_of_eq ?_)
  congr 1
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Fin.sum_univ_four]
  simp only [ladder, e1]
  rfl

end Net

end

end MathlibExt.KhesinClosed
