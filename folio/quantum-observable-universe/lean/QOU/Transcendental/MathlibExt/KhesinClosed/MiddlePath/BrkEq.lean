import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePoint

/-!
# Paths through a middle point: `brk_eq`

One step towards `link_err`; see `MiddlePath.lean`.

Archimedean step: T1 brk_eq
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

/-- Paths from all points into the unit ball of the chart `k`. -/
structure Legs (I : ModelWithCorners ℝ KhesinCorrected.E3 H) {M : Type*} [MetricSpace M]
    [ChartedSpace H M] [MeasurableSpace M] (ν : Measure M) (k : OpenPartialHomeomorph M R3)
    (ρ : M → ℝ → M) : Prop where
  zero : ∀ x, ρ x 0 = x
  src : ∀ x, ρ x 1 ∈ k.source ∧ nrm (k (ρ x 1)) ≤ 1
  cut : ∀ x t, ρ x t = ρ x (cut t)
  spread : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ t ∈ Icc (0 : ℝ) 1, ∀ A, MeasurableSet A →
    ν {x | ρ x t ∈ A} ≤ C * ν A
  fam : ∀ m, Fam I ν m fun (_ : Unit) x => ρ x

section defs

variable {M : Type*} [TopologicalSpace M]

/-- The end of the leg, in the chart. -/
def tip (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (x : M) : R3 := k (ρ x 1)

/-- The leg, and then the segment to the point `z` of the chart. -/
def cone (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (z : R3) (x : M) : ℝ → M :=
  jn (ρ x) (cseg k (tip k ρ x) z)

/-- The broken chord between the ends of two legs. -/
def brk (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (A B : R3) (x' x : M) : ℝ → M :=
  jn (cseg k (tip k ρ x') (mid A B (tip k ρ x))) (cseg k (mid A B (tip k ρ x)) (tip k ρ x))

/-- The path from `x'` to `x`. -/
def midPath (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (A B : R3) (x' x : M) : ℝ → M :=
  jn (ρ x') (jn (brk k ρ A B x' x) (rev 1 (ρ x)))

/-- The quadrilateral of the chart, by its edges. -/
def quad (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (A B z : R3) (x' x : M) :
    Fin 4 → ℝ → M :=
  ![cseg k (tip k ρ x') (mid A B (tip k ρ x)), cseg k (mid A B (tip k ρ x)) (tip k ρ x),
    cseg k z (tip k ρ x), cseg k (tip k ρ x') z]

lemma brk_eq (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M) (A B : R3) (x' x : M) (t : ℝ) :
    brk k ρ A B x' x t = k.symm (chord (tip k ρ x') (mid A B (tip k ρ x)) (tip k ρ x) t) := by
  simp only [brk, chord, jn, cseg, sg]
  split_ifs <;> rfl

end defs

end

end MathlibExt.KhesinClosed
