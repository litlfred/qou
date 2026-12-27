import QOU.Transcendental.MathlibExt.KhesinClosed.FlatTurn.ExistsLift

/-!
# The turn of the flat angle along a path: `isVar_of_lift`

One step towards `flatTurn_le`; see `FlatTurn.lean`.

Archimedean step: T1 isVar_of_lift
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

omit hk hη ha hd [T2Space M] [ChartedSpace H M] in
lemma isVar_of_lift {θ : ℝ → ℝ} (h1 : ContinuousOn θ (Icc 0 1))
    (h2 : ∀ s ∈ Icc (0 : ℝ) 1, circleMap k 1 η (a s) = Circle.exp (θ s)) :
    IsVar (fun s => cflat (circleMap k 1 η (a s))) 0 1 (flat (θ 1) - flat (θ 0)) :=
  ⟨fun s => flat (θ s), (continuous_iff_continuousAt.2 fun x =>
    (hasDerivAt_flat x).continuousAt).comp_continuousOn h1,
      fun s hs => by beta_reduce; rw [h2 s hs, cflat_exp], rfl⟩

end

end

end MathlibExt.KhesinClosed
