import QOU.Transcendental.BringsSurface.CurveTriangulation.SignReflection

/-!
# The symmetries of a point commute

Archimedean step: T3 `IsModel.commute_of_fix`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- Two permutations that fix a point with `P ≠ Q` commute. -/
theorem IsModel.commute_of_fix (h : IsModel E) (S : Symmetries E) {g k : Perm (Fin 5)} {x : X} (hPQ : formP (E x) ≠ formQ (E x))
    (hg : S.act g x = x) (hk : S.act k x = x) : g * k = k * g := by
  obtain ⟨l, -, h1⟩ := (h.act_laws S).2.2.2 _ _ hg
  obtain ⟨m, -, h2⟩ := (h.act_laws S).2.2.2 _ _ hk
  refine Equiv.ext fun i => (h.isB x).injective hPQ ?_
  have a := congrFun h1 (k i)
  have b := congrFun h2 i
  have c := congrFun h2 (g i)
  have d := congrFun h1 i
  simp only [Function.comp_apply, Pi.smul_apply, smul_eq_mul, Perm.mul_apply] at a b c d ⊢
  rw [a, b, c, d]; ring

end QOU.Brings.CurveChambers
