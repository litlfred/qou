import QOU.Transcendental.MathlibExt.KhesinClosed.FlatTurn.FlatTurnEq

/-!
# The turn of the flat angle along a path: `isVar_flatTurn`

One step towards `flatTurn_le`; see `FlatTurn.lean`.

Archimedean step: T1 isVar_flatTurn
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M]

section

variable {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) {η : ℝ → R3}
  (hη : ClosedCurve 1 η) {a a' : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
  (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (η t))
include hk hη ha hd

omit [ChartedSpace H M] in
lemma isVar_flatTurn : IsVar (fun s => cflat (circleMap k 1 η (a s))) 0 1 (flatTurn k η a) := by
  obtain ⟨θ, h1, h2⟩ := exists_lift hk hη ha hd
  rw [flatTurn_eq h1 h2]; exact isVar_of_lift h1 h2

end

end

end MathlibExt.KhesinClosed
