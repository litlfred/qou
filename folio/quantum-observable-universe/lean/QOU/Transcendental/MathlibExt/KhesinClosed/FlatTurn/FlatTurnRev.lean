import QOU.Transcendental.MathlibExt.KhesinClosed.FlatTurn.FlatTurnLoop

/-!
# The turn of the flat angle along a path: `flatTurn_rev`

One step towards `flatTurn_le`; see `FlatTurn.lean`.

Archimedean step: T1 flatTurn_rev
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
lemma flatTurn_rev : flatTurn k η (rev 1 a) = - flatTurn k η a := by
  refine IsVar.turn_eq zero_le_one ?_
  exact (isVar_flatTurn hk hη ha hd).comp_neg (σ := fun s => 1 - s) (by fun_prop)
    (fun u hu => ⟨by linarith [hu.2], by linarith [hu.1]⟩) (by norm_num) (by norm_num)

end

end

end MathlibExt.KhesinClosed
