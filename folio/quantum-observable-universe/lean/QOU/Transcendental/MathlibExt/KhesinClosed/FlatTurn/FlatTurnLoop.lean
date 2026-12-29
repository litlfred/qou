import QOU.Transcendental.MathlibExt.KhesinClosed.FlatTurn.IsVarFlatTurn

/-!
# The turn of the flat angle along a path: `flatTurn_loop`

One step towards `flatTurn_le`; see `FlatTurn.lean`.

Archimedean step: T1 flatTurn_loop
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
lemma flatTurn_loop (hc : a 1 = a 0) : flatTurn k η a = 2 * Real.pi * windingNo k 1 η a 1 := by
  obtain ⟨θ, h1, h2, h3⟩ := isVar_windingNo hk hη ha hd
  obtain ⟨n, hn⟩ := exists_int_windingNo hk hη zero_le_one ha hc hd
  have h5 : θ 1 = θ 0 + n * (2 * Real.pi) := by rw [← hn]; linarith
  rw [flatTurn_eq h1 h2, h5, flat_period, hn]; ring

end

end

end MathlibExt.KhesinClosed
