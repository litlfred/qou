import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.WindingNoDeform

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `windingNo_seg`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 windingNo_seg
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M E3} {a : ℝ} {η η' : ℝ → E3}

section

variable [T2Space M] (hk : k.target = univ) (h : ClosedCurve a η) (h' : ClosedCurve a η')
  {b : ℝ → M} {L : ℝ} (hL : 0 ≤ L)

include hk h h' hL in
/-- The winding number does not change when `η` moves straight to `η'` in the chart, off `b`. -/
theorem windingNo_seg (hb : ContinuousOn b (Icc 0 L)) (hbc : b L = b 0)
    (hd : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, b s ≠ k.symm (seg η η' τ t)) :
    windingNo k a η b L = windingNo k a η' b L := by
  have h1 : ContinuousOn (fun p : ℝ × ℝ => circleMap k a (seg η η' p.1) (b p.2))
      (Icc 0 1 ×ˢ Icc 0 L) :=
    (continuousOn_circleMap hk h h').comp (f := fun p : ℝ × ℝ => (p.1, b p.2))
      (continuousOn_fst.prodMk (hb.comp continuousOn_snd fun p hp => hp.2))
      fun p hp => ⟨hp.1, hd p.1 hp.1 p.2 hp.2⟩
  have h2 : ∀ τ ∈ Icc (0 : ℝ) 1, IsVar (fun s => circleMap k a (seg η η' τ) (b s)) 0 L
      (turn (fun s => circleMap k a (seg η η' τ) (b s)) 0 L) := fun τ hτ =>
    isVar_turn hL (h1.comp (f := fun s => (τ, s)) (by fun_prop) fun s hs => ⟨hτ, hs⟩)
  have h3 := congrArg (· / (2 * π)) (IsVar.deform hL
    (H := fun τ s => circleMap k a (seg η η' τ) (b s)) h1
    (fun τ _ => by beta_reduce; rw [hbc]) (h2 0 ⟨le_rfl, zero_le_one⟩) (h2 1 ⟨zero_le_one, le_rfl⟩))
  simpa only [seg_zero, seg_one, windingNo] using h3

end

end MathlibExt.KhesinClosed
