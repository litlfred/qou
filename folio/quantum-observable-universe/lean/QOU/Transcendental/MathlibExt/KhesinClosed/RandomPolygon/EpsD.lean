import QOU.Transcendental.MathlibExt.KhesinClosed.RandomPolygon.MapPair

/-!
# Random polygons: `εd`

One step towards `Net.mean_dbl_edge`; see `RandomPolygon.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

variable (I) in
/-- Charts `l j` and `κ j` around the points `x j` of a closed chain. -/
structure Net {K : ℕ} (hK : 0 < K) (d δ ε : ℝ) (x : Fin K → M)
    (l κ : Fin K → OpenPartialHomeomorph M R3) (ρ ρ' : Fin K → ℝ) : Prop where
  two : 2 ≤ K
  pos : 0 < δ
  le : δ ≤ ε
  hl : ∀ j, SmoothChart I (l j)
  hκ : ∀ j, SmoothChart I (κ j)
  lx : ∀ j, ∃ x₀, InChart I (l j) x₀
  κx : ∀ j, ∃ x₀, InChart I (κ j) x₀
  lb : ∀ j, Metric.ball (x j) d ⊆ chartCBall (l j) (ρ j)
  κb : ∀ j, Metric.ball (x j) δ ⊆ chartCBall (κ j) (ρ' j)
  κs : ∀ j, (κ j).source ⊆ Metric.ball (x j) ε
  adj : ∀ j : Fin K, dist (x (wrap K hK (j + 1))) (x j) + ε ≤ d

/-- The edges of the polygon with the vertices `v j`. -/
def edgeP {K : ℕ} (hK : 0 < K) (l : Fin K → OpenPartialHomeomorph M R3) (ρ : Fin K → ℝ)
    (v : Fin K → M) (j : Fin K) : ℝ → M :=
  cseg (l j) (coo (l j) (ρ j) (v j)) (coo (l j) (ρ j) (v (wrap K hK (j + 1))))

/-- The closed polygon with the vertices `v j`. -/
def pol {K : ℕ} (hK : 0 < K) (l : Fin K → OpenPartialHomeomorph M R3) (ρ : Fin K → ℝ)
    (v : Fin K → M) : ℝ → M := poly hK (edgeP hK l ρ v)

/-- The law of the vertices. -/
def ranV [MeasurableSpace M] {K : ℕ} (ν : Measure M) (x : Fin K → M) (δ : ℝ) :
    Measure (Fin K → M) := Measure.pi fun j => ν[|Metric.ball (x j) δ]

namespace Net

variable {K : ℕ} {hK : 0 < K} {d δ ε : ℝ} {x : Fin K → M}
  {l κ : Fin K → OpenPartialHomeomorph M R3} {ρ ρ' : Fin K → ℝ} (N : Net I hK d δ ε x l κ ρ ρ')

include N

lemma εd (j : Fin K) : ε ≤ d := by
  have h1 : 0 ≤ dist (x (wrap K hK (j + 1))) (x j) := dist_nonneg
  linarith [N.adj j]

end Net

end

end MathlibExt.KhesinClosed
