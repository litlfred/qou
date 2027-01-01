import QOU.Transcendental.MathlibExt.KhesinClosed.JoinCrossings
import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign

/-!
# The boundary of a small cell and a disc: `MCross.unique`

One step towards `windingNo_cell`; see `CellCrossings.lean`.

Archimedean step: T2 MCross.unique
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The value of `μ` on three vectors, written in the model space. -/
def triple (μ : ThreeForm I M) (x : M) (a b c : KhesinCorrected.E3) : ℝ :=
  (μ x : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) ![a, b, c]

/-- The sign of the crossing of the disc `G` at `w` with the curve `e` at the time `t`. -/
noncomputable def edgeSign (μ : ThreeForm I M) (G : ℂ → M) (e : ℝ → M) (w : ℂ) (t : ℝ) :
    SignType :=
  SignType.sign (triple μ (G w) (mfderiv 𝓘(ℝ, ℂ) I G w (1 : ℂ))
    (mfderiv 𝓘(ℝ, ℂ) I G w Complex.I) (vel (I := I) e t))

/-- The curve `e : [0, L] → M` crosses the disc `G` exactly in `X`, transversally. -/
structure MCross (μ : ThreeForm I M) (G : ℂ → M) (e : ℝ → M) (L : ℝ) (X : Finset (ℂ × ℝ)) :
    Prop where
  mem : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t ∈ Icc 0 L, G w = e t ↔ (w, t) ∈ X
  inner : ∀ p ∈ X, p.1 ∈ Metric.ball (0 : ℂ) 1 ∧ p.2 ∈ Ioo 0 L
  diff : ∀ p ∈ X, MDifferentiableAt 𝓘(ℝ, ℝ) I e p.2
  sign : ∀ p ∈ X, edgeSign μ G e p.1 p.2 ≠ 0

/-- The number of the crossings `X`, with signs. -/
noncomputable def mSum (μ : ThreeForm I M) (G : ℂ → M) (e : ℝ → M) (X : Finset (ℂ × ℝ)) : ℤ :=
  ∑ p ∈ X, (edgeSign μ G e p.1 p.2 : ℤ)

/-- The set of crossings is determined by the curve and the disc. -/
lemma MCross.unique {μ : ThreeForm I M} {G : ℂ → M} {e : ℝ → M} {L : ℝ} {X X' : Finset (ℂ × ℝ)}
    (h : MCross μ G e L X) (h' : MCross μ G e L X') : X = X' := by
  have key : ∀ {X X' : Finset (ℂ × ℝ)}, MCross μ G e L X → MCross μ G e L X' → X ⊆ X' :=
    fun {X X'} h h' p hp => by
      have h1 := Metric.ball_subset_closedBall (h.inner p hp).1
      have h2 := Ioo_subset_Icc_self (h.inner p hp).2
      exact (h'.mem p.1 h1 p.2 h2).1 ((h.mem p.1 h1 p.2 h2).2 hp)
  exact (key h h').antisymm (key h' h)

end MathlibExt.KhesinClosed
