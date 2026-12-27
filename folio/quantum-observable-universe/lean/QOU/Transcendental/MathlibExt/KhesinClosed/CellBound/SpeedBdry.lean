import QOU.Transcendental.MathlibExt.KhesinClosed.CellBound.SpeedJnPrime

/-!
# The linking number with a small cell: `speed_bdry`

One step towards `link_cell_le`; see `CellBound.lean`.

Archimedean step: T1 speed_bdry
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  {μ : ThreeForm I M}

omit [ChartedSpace H M] in
lemma speed_bdry {k : OpenPartialHomeomorph M R3} {E : ℝ} {e : Fin 4 → ℝ → M}
    (h : ∀ i, ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → nrm (deriv (fun t => k (e i t)) t) ≤ E) :
    ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 →
      nrm (deriv (fun t => k (bdry (e 0) (e 1) (e 2) (e 3) t)) t) ≤ 4 * E := by
  have h1 := speed_jn' (speed_jn' (h 0) (h 1)) (speed_jn' (speed_rev' (h 2)) (speed_rev' (h 3)))
  have e1 : (fun t => k (bdry (e 0) (e 1) (e 2) (e 3) t)) =
      jn (jn (fun t => k (e 0 t)) fun t => k (e 1 t))
        (jn (rev 1 fun t => k (e 2 t)) (rev 1 fun t => k (e 3 t))) := by
    funext t
    simp only [bdry, jn, rev]
    split_ifs <;> rfl
  rw [e1]
  filter_upwards [h1] with t h2 ht
  exact (h2 ht).trans_eq (by ring)

end

end MathlibExt.KhesinClosed
