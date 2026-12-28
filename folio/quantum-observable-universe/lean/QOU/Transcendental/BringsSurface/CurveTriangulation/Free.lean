import QOU.Transcendental.BringsSurface.CurveTriangulation.FormsZero
import QOU.BringsSurface.CurveTriangulation.TriangleSides

/-!
# The symmetries act freely off the corners

Archimedean step: T3 `IsModel.free`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- A permutation that fixes a point off the corners is trivial. -/
theorem IsModel.free (h : IsModel E) (S : Symmetries E) {g : Perm (Fin 5)} {x : X} (hs : shape (E x) ∈ (TriC ℝ))
    (hg : S.act g x = x) : g = 1 := by
  obtain ⟨l, hl, he⟩ := (h.act_laws S).2.2.2 _ _ hg
  obtain ⟨z1, z2, z3⟩ := forms_zero (h.isB x) (h.ne x)
  have hsum := hs.1.2
  rw [Fin.sum_univ_three] at hsum
  have l0 := hs.2 0
  have l1 := hs.2 1
  have l2 := hs.2 2
  have hP : formP (E x) ≠ 0 := fun h0 => by have := z1.1 h0; linarith
  have hQ : formQ (E x) ≠ 0 := fun h0 => by have := z2.1 h0; linarith
  have hPQ : formP (E x) ≠ formQ (E x) := fun h0 => by have := z3.1 h0; linarith
  have h1 := comp_eq_of_both (h.isB x) he (fun k => hP (formP_eq_zero.2 k)) (fun k => hQ (formQ_eq_zero.2 k))
  exact Equiv.ext fun i => (h.isB x).injective hPQ (congrFun h1 i)

end QOU.Brings.CurveChambers
