import QOU.Transcendental.MathlibExt.KhesinClosed.FlatTurn.CflatExp

/-!
# The turn of the flat angle along a path: `exists_lift`

One step towards `flatTurn_le`; see `FlatTurn.lean`.

Archimedean step: T1 exists_lift
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M]

/-- The turn of the flat angle along the path `a`. -/
def flatTurn (k : OpenPartialHomeomorph M R3) (η : ℝ → R3) (a : ℝ → M) : ℝ :=
  turn (fun s => cflat (circleMap k 1 η (a s))) 0 1

section

variable {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) {η : ℝ → R3}
  (hη : ClosedCurve 1 η) {a a' : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
  (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (η t))

include hk hη ha hd

omit [ChartedSpace H M] in
/-- The angle along a path. -/
lemma exists_lift : ∃ θ : ℝ → ℝ, ContinuousOn θ (Icc 0 1) ∧
    ∀ s ∈ Icc (0 : ℝ) 1, circleMap k 1 η (a s) = Circle.exp (θ s) := by
  obtain ⟨θ, h1, h2, -⟩ := isVar_windingNo hk hη ha hd
  exact ⟨θ, h1, h2⟩

end

end

end MathlibExt.KhesinClosed
