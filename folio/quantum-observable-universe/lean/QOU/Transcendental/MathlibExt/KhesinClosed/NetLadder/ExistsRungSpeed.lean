import QOU.Transcendental.MathlibExt.KhesinClosed.NetLadder.RungMem

/-!
# Ladders between loops near the same net: `exists_rung_speed`

One step towards `ladder_bound`; see `NetLadder.lean`.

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

end Net

end

end MathlibExt.KhesinClosed
