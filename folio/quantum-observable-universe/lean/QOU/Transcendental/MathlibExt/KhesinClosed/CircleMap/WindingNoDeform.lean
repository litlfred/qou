import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMap.ExistsIntWindingNo

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `windingNo_deform`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 windingNo_deform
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

include hk h hL in
/-- The winding number does not change when the loop `b` is deformed off the curve. -/
theorem windingNo_deform {H : ℝ → ℝ → M}
    (hH : ContinuousOn (fun p : ℝ × ℝ => H p.1 p.2) (Icc 0 1 ×ˢ Icc 0 L))
    (hc : ∀ τ ∈ Icc (0 : ℝ) 1, H τ L = H τ 0)
    (hd : ∀ τ ∈ Icc (0 : ℝ) 1, ∀ s ∈ Icc 0 L, ∀ t ∈ Icc 0 a, H τ s ≠ k.symm (η t)) :
    windingNo k a η (H 0) L = windingNo k a η (H 1) L := by
  have h1 : ContinuousOn (fun p : ℝ × ℝ => circleMap k a η (H p.1 p.2)) (Icc 0 1 ×ˢ Icc 0 L) :=
    (continuousOn_circleMap_single hk h).comp hH fun p hp => hd p.1 hp.1 p.2 hp.2
  have h2 : ∀ τ ∈ Icc (0 : ℝ) 1, IsVar (fun s => circleMap k a η (H τ s)) 0 L
      (turn (fun s => circleMap k a η (H τ s)) 0 L) := fun τ hτ =>
    isVar_turn hL (h1.comp (f := fun s => (τ, s)) (by fun_prop) fun s hs => ⟨hτ, hs⟩)
  exact congrArg (· / (2 * π)) (IsVar.deform hL
    (H := fun τ s => circleMap k a η (H τ s)) h1 (fun τ hτ => by beta_reduce; rw [hc τ hτ])
    (h2 0 ⟨le_rfl, zero_le_one⟩) (h2 1 ⟨zero_le_one, le_rfl⟩))

end

end MathlibExt.KhesinClosed
