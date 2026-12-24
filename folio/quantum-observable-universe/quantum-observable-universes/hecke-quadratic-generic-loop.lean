import QOU.MassTheory.BridgeALoopValue

/-!
# The crossing satisfies the Hecke quadratic exactly when the loop value is generic

LaTeX label: `thm:hecke-quadratic-generic-loop`
-/

set_option autoImplicit false

open Module QOU.MassTheory QOU.MassTheory.BridgeAHeckePremise

namespace QOU.QuantumObservableUniverses

universe u v w

/-- **The Hecke quadratic and the loop value.** Let `Q` be a two-strand chiral quantum observable universe over a domain
`R`, whose fibre is free, with loop value `δ`.

1. The crossing of the fundamental object satisfies a quadratic relation with roots `p` and `-s⁻¹`, for some `p` with
   `p⁴ ≠ 1`, if and only if `δ² ≠ 4`.
2. If `δ² ≠ 4`, the crossing is `a + b (ε ≫ η)` with `a b = 1`. -/
theorem hecke_quadratic_iff_generic_loop {R : Type w} [CommRing R] [IsDomain R] (Q : QuantumObservableUniverse.{u, v, w} R)
    (hχ : Q.TwoStrandChiral) {n : ℕ} (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    ((∃ p, p ^ 4 ≠ 1 ∧ Q.HeckeCrossing p) ↔ Q.loopScalar ^ 2 ≠ 4) ∧
    (Q.loopScalar ^ 2 ≠ 4 → ∃ x y : R, x * y = 1 ∧ CrossingInSpan Q x y) :=
  ⟨BridgeALoopValue.heckeCrossing_iff_loopScalar Q hχ b, BridgeALoopValue.crossingInSpan_of_loopScalar Q hχ b⟩

end QOU.QuantumObservableUniverses
