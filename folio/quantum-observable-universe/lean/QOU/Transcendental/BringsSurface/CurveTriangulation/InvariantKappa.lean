import QOU.Transcendental.BringsSurface.CurveTriangulation.InvariantAct

/-!
# Conjugation reverses the orientation

Archimedean step: T3 `Symmetries.invariant_kappa`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

omit [TopologicalSpace X] in
/-- Conjugation keeps the shape and reverses the orientation. -/
theorem Symmetries.invariant_kappa (S : Symmetries E) (x : X) :
    shape (E (S.kappa x)) = shape (E x) ∧ orient (E (S.kappa x)) = -orient (E x) := by
  obtain ⟨c, hc, h1⟩ := S.kappa_spec x
  rw [h1, (invariant_smul _ hc).1, (invariant_smul _ hc).2, (invariant_conj _).1, (invariant_conj _).2]
  exact ⟨rfl, rfl⟩

end QOU.Brings.CurveChambers
