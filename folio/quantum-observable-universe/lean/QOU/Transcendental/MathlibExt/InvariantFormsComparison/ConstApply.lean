import QOU.Transcendental.MathlibExt.SmoothFormsAcyclic

/-!
# Group cohomology as the cohomology of invariant forms, step 1 of 8: `const_apply`

The overview is in `QOU.Transcendental.MathlibExt.InvariantFormsComparison`.

Archimedean step: T3 `SmoothForms.const_apply`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace CategoryTheory CategoryTheory.Limits
open scoped Topology ContDiff

section

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] {U : Opens E}

/-- The constant forms of degree zero. -/
noncomputable def const (U : Opens E) : F →ₗ[ℝ] smoothForms F U 0 where
  toFun v := ofFun (fun _ => ContinuousAlternatingMap.constOfIsEmpty ℝ E (Fin 0) v)
    contDiffOn_const
  map_add' v w := by
    refine ext fun x hx => ?_
    rw [Submodule.coe_add, Pi.add_apply, ofFun_apply contDiffOn_const hx,
      ofFun_apply contDiffOn_const hx, ofFun_apply contDiffOn_const hx]
    rfl
  map_smul' c v := by
    refine ext fun x hx => ?_
    rw [Submodule.coe_smul, Pi.smul_apply, ofFun_apply contDiffOn_const hx,
      ofFun_apply contDiffOn_const hx]
    rfl

theorem const_apply (v : F) {x : E} (hx : x ∈ U) :
    (const U v).1 x = ContinuousAlternatingMap.constOfIsEmpty ℝ E (Fin 0) v :=
  ofFun_apply contDiffOn_const hx

end

end MathlibExt.SmoothForms
