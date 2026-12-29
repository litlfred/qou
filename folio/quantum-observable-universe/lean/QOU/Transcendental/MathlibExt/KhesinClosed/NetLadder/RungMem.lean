import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon

/-!
# Ladders between loops near the same net: `rung_mem`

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

end Net

end

end MathlibExt.KhesinClosed
