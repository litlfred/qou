import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.MSumBdry

/-!
# Crossing numbers and winding numbers add up over edges

`jn e e'`: first `e`, then `e'`, in unit time. The signed number of crossings with a disc, and the
winding number, are additive for `jn`, change sign for the reversed curve, vanish for constant
curves, and add up over the pieces of a subdivision. `bdry e₁ e₂ e₃ e₄` is the boundary of a cell.

Archimedean step: T1 windingNo_bdry of the angle along a path
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section cells

variable {e₁ e₂ e₃ e₄ : ℝ → M}

/-- The winding number along the boundary of a cell. -/
theorem windingNo_bdry [T2Space M] {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) {a : ℝ}
    {η : ℝ → R3} (hη : GaussLinking.ClosedCurve a η) (hc : CellEnds e₁ e₂ e₃ e₄)
    (h : ∀ e ∈ ({e₁, e₂, e₃, e₄} : Set (ℝ → M)), ContinuousOn e (Icc 0 1) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc 0 a, e s ≠ k.symm (η t)) :
    windingNo k a η (bdry e₁ e₂ e₃ e₄) 1 = windingNo k a η e₁ 1 + windingNo k a η e₂ 1 -
      windingNo k a η e₃ 1 - windingNo k a η e₄ 1 := by
  obtain ⟨j1, j2⟩ := bdry_joints hc
  obtain ⟨c₁, d₁⟩ := h e₁ (by simp)
  obtain ⟨c₂, d₂⟩ := h e₂ (by simp)
  obtain ⟨c₃, d₃⟩ := h e₃ (by simp)
  obtain ⟨c₄, d₄⟩ := h e₄ (by simp)
  have cj : ∀ {e e' : ℝ → M}, ContinuousOn e (Icc 0 1) → ContinuousOn e' (Icc 0 1) → e 1 = e' 0 →
      ContinuousOn (jn e e') (Icc 0 1) := fun {e e'} he he' hee => by
    have h1 : Icc (0 : ℝ) 1 = Icc 0 (1 / 2) ∪ Icc (1 / 2) 1 :=
      (Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)).symm
    rw [h1]
    refine ContinuousOn.union_of_isClosed ?_ ?_ isClosed_Icc isClosed_Icc
    · exact (he.comp (f := fun s => 2 * s) (by fun_prop) fun s hs =>
        ⟨by linarith [hs.1], by linarith [hs.2]⟩).congr fun s hs => jn_left _ _ hs.2
    · exact (he'.comp (f := fun s => 2 * s - 1) (by fun_prop) fun s hs =>
        ⟨by linarith [hs.1], by linarith [hs.2]⟩).congr fun s hs => jn_right hee hs.1
  let A : Set M := {x | ∀ t ∈ Icc 0 a, x ≠ k.symm (η t)}
  rw [bdry, windingNo_jn hk hη j2 (cj c₁ c₂ hc.h₁)
      (cj (continuousOn_rev c₃) (continuousOn_rev c₄) j1) (jn_mem (A := A) d₁ d₂)
      (jn_mem (A := A) (rev_mem (A := A) d₃) (rev_mem (A := A) d₄)),
    windingNo_jn hk hη hc.h₁ c₁ c₂ d₁ d₂,
    windingNo_jn hk hη j1 (continuousOn_rev c₃) (continuousOn_rev c₄) (rev_mem (A := A) d₃)
      (rev_mem (A := A) d₄), windingNo_rev hk hη c₃ d₃, windingNo_rev hk hη c₄ d₄]
  ring

end cells

end MathlibExt.KhesinClosed
