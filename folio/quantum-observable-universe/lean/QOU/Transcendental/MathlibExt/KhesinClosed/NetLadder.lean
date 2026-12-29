import QOU.Transcendental.MathlibExt.KhesinClosed.NetLadder.ExistsRungSpeed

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

namespace Net

variable {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')
include N
variable [CompactSpace M] [IsManifold I ∞ M]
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
