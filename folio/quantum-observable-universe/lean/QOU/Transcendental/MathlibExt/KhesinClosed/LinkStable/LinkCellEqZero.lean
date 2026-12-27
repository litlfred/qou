import QOU.Transcendental.MathlibExt.KhesinClosed.TwoFamilies

/-!
# The linking number is locally constant: `link_cell_eq_zero`

One step towards `link_stable`; see `LinkStable.lean`.

Archimedean step: T1 link_cell_eq_zero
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

end MathlibExt.KhesinClosed
