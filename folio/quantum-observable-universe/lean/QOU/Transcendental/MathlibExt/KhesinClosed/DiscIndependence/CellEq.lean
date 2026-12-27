import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces
import QOU.Transcendental.MathlibExt.KhesinClosed.GridFilling
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected

/-!
# The number of crossings does not depend on the disc: `cell_eq`

One step towards `linking`; see `DiscIndependence.lean`.

Archimedean step: T2 cell_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section cell

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M] [IsManifold I ∞ M]

/-- The boundary of a small cell crosses two discs with the same boundary equally often. -/
theorem cell_eq {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {μ : ThreeForm I M} (hμ : IsVolumeForm μ) {G G' : ℂ → M} (hG : IsDisc I G)
    (hG' : IsDisc I G') (hGG : ∀ s, G (ring 0 1 s) = G' (ring 0 1 s)) {e₁ e₂ e₃ e₄ : ℝ → M}
    (hc : CellEnds e₁ e₂ e₃ e₄)
    (hr : ∀ e ∈ ({e₁, e₂, e₃, e₄} : Set (ℝ → M)), MReg I 1 e ∧
      ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source) {X₁ X₂ X₃ X₄ X₁' X₂' X₃' X₄' : Finset (ℂ × ℝ)}
    (h₁ : MCross μ G e₁ 1 X₁) (h₂ : MCross μ G e₂ 1 X₂) (h₃ : MCross μ G e₃ 1 X₃)
    (h₄ : MCross μ G e₄ 1 X₄) (h₁' : MCross μ G' e₁ 1 X₁') (h₂' : MCross μ G' e₂ 1 X₂')
    (h₃' : MCross μ G' e₃ 1 X₃') (h₄' : MCross μ G' e₄ 1 X₄') :
    (mSum μ G e₁ X₁ - mSum μ G' e₁ X₁') + (mSum μ G e₂ X₂ - mSum μ G' e₂ X₂') =
      (mSum μ G e₃ X₃ - mSum μ G' e₃ X₃') + (mSum μ G e₄ X₄ - mSum μ G' e₄ X₄') := by
  obtain ⟨σ, hσ0, hσ⟩ := exists_chart_sign hk hμ
  have hr' : ∀ e ∈ ({e₁, e₂, e₃, e₄} : Set (ℝ → M)), Reg 1 (fun t => k (e t)) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ k.source := fun e he =>
    ⟨(hr e he).1 k hk (hr e he).2, (hr e he).2⟩
  have a1 := windingNo_cell hk hσ0 hσ hG.cont hG.smooth hc hr' h₁ h₂ h₃ h₄
  have a2 := windingNo_cell hk hσ0 hσ hG'.cont hG'.smooth hc hr' h₁' h₂' h₃' h₄'
  have a3 : (fun s => G (ring 0 1 s)) = fun s => G' (ring 0 1 s) := funext hGG
  rw [a3, a2] at a1
  have a4 := Int.cast_injective (α := ℝ) a1
  have a5 : (σ : ℤ) ≠ 0 := by revert hσ0; cases σ <;> decide
  have a6 := mul_left_cancel₀ a5 a4
  linarith

end cell

end MathlibExt.KhesinClosed
