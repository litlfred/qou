import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.IsLoopUnitOrbit

/-!
# The linking number of a loop with a closed orbit: `mem_trc`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 mem_trc
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- The points of the curves of the closed orbit of `y`. -/
def trc (g : ℝ → M → M) (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (A B z : R3) (T : ℝ)
    (N : ℕ) (y : M) : Set M := ⋃ i, crv g k ρ A B z T N i y '' Icc 0 1

omit [ChartedSpace H M] in
lemma mem_trc {g : ℝ → M → M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {A B z : R3} {T : ℝ}
    {N : ℕ} (i : Fin (N + 1) ⊕ Fin 3) (y : M) : ∀ s ∈ Icc (0 : ℝ) 1,
      crv g k ρ A B z T N i y s ∈ trc g k ρ A B z T N y := fun s hs =>
  mem_iUnion.2 ⟨i, s, hs, rfl⟩

end

end MathlibExt.KhesinClosed
