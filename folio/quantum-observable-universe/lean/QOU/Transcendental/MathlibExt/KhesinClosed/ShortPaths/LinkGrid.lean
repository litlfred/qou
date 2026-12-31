import QOU.Transcendental.MathlibExt.KhesinClosed.Traces.AeApartProd
import QOU.Transcendental.MathlibExt.KhesinClosed.Families.AeAffine
import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.PiecewiseC1Const
import QOU.Transcendental.MathlibExt.KhesinClosed.Link

/-!
# Two families of loops are linked along all orbit points

Two families of loops through different points miss each other for almost every pair of start
points (`ae_apart_fam`). The flow preserves the measure, so for almost every pair the loops from
`g_i x` and `g_j y` miss each other for all whole `i` and `j`, and so have a linking number
(`ae_link_grid`).

Archimedean step: T2 a curve misses almost every loop of a family
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  [CompactSpace M] {ν : Measure M} [IsFiniteMeasure ν] {P Q : Type*}

/-- **Two families of loops through different points miss each other almost surely.** -/
lemma ae_apart_fam {m m' : M} {a : P → M → ℝ → M} (ha : Fam I ν m a) {b : Q → M → ℝ → M}
    (hb : Fam I ν m' b) (hm : m ≠ m') (p : P) (q : Q) :
    ∀ᵐ w ∂(ν.prod ν), Apart (a p w.1) (b q w.2) := by
  refine (ae_apart_prod (fun t ht => ha.meas p t ht) (fun t ht => hb.meas q t ht)
    (fun x => continuousOn_of_piecewise (ha.smooth p x))
    (fun y => continuousOn_of_piecewise (hb.smooth q y))).2 ?_
  filter_upwards [hb.misses q (fun _ => m) (piecewiseC1_const m) fun _ _ => hm] with y hy
  have hy' : ∀ t ∈ Icc (0 : ℝ) 1, b q y t ≠ m := fun t ht e => hy t ht 0 ⟨le_rfl, zero_le_one⟩ e
  exact ha.misses p (b q y) (hb.smooth q y) hy'

/-- **Along a measure-preserving flow, the loops are linked at all whole times.** -/
theorem ae_link_grid [IsManifold I ∞ M] [SimplyConnectedSpace M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M} (hμ : IsVolumeForm μ)
    {m m' : M} {a : P → M → ℝ → M} (ha : Fam I ν m a) (hal : ∀ p x, a p x 1 = a p x 0)
    {b : Q → M → ℝ → M} (hb : Fam I ν m' b) (hbl : ∀ q y, b q y 1 = b q y 0) (hm : m ≠ m')
    {g : ℝ → M → M} (pr : ∀ t, MeasurePreserving (g t) ν ν) (p : P) (q : Q) :
    ∀ᵐ w ∂(ν.prod ν), ∀ i j : ℕ, ∃ n, Link μ (a p (g i w.1)) (b q (g j w.2)) n := by
  have h0 := ae_apart_fam ha hb hm p q
  have h1 : ∀ᵐ w ∂(ν.prod ν), ∀ i j : ℕ, Apart (a p (g i w.1)) (b q (g j w.2)) :=
    ae_all_iff.2 fun i => ae_all_iff.2 fun j =>
      ((pr i).prod (pr j)).quasiMeasurePreserving.ae h0
  filter_upwards [h1] with w hw i j
  exact exists_link hI hμ ⟨ha.smooth p _, hal p _⟩ ⟨hb.smooth q _, hbl q _⟩ (hw i j)

end

end MathlibExt.KhesinClosed
