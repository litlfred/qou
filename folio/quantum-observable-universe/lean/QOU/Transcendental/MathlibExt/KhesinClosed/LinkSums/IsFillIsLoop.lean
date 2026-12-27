import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSums.ExistsCrossFun

/-!
# The linking number is additive: `IsFill.isLoop`

One step towards `link_fill_left`; see `LinkSums.lean`.

Archimedean step: T2 IsFill.isLoop
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]

section

variable (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {μ : ThreeForm I M}
  (hμ : IsVolumeForm μ)
include hI hμ

/-- The curves that are needed to add up over the cells of a filling. -/
noncomputable def cellCurves {ι : Type} (b : ℝ → M) (e : ι → Fin 4 → ℝ → M) :
    Unit ⊕ ι × (Fin 4 ⊕ Fin 5) → ℝ → M
  | Sum.inl _ => b
  | Sum.inr (q, Sum.inl i) => e q i
  | Sum.inr (q, Sum.inr i) => ![jn (e q 0) (e q 1), rev 1 (e q 2), rev 1 (e q 3),
      jn (rev 1 (e q 2)) (rev 1 (e q 3)), bdry (e q 0) (e q 1) (e q 2) (e q 3)] i

omit [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [SimplyConnectedSpace M] hI hμ in
/-- The boundary of the cell `q`. -/
noncomputable def cellBdry {ι : Type} (e : ι → Fin 4 → ℝ → M) (q : ι) : ℝ → M :=
  bdry (e q 0) (e q 1) (e q 2) (e q 3)

omit hI hμ [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M] in
lemma IsFill.isLoop {b : ℝ → M} {ε : ℝ} {K : ℕ} {t : ℕ → ℝ} {ι : Type} [Fintype ι]
    {e : ι → Fin 4 → ℝ → M} (h : IsFill I b ε K t e) (q : ι) : IsLoop I (cellBdry e q) :=
  isLoop_bdry (h.ends q) (h.smooth q 0) (h.smooth q 1) (h.smooth q 2) (h.smooth q 3)

end

end MathlibExt.KhesinClosed
