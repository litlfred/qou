import MathlibExt.HomotopyDescent
import QOU.Transcendental.MathlibExt.SmoothFormsAcyclic
import QOU.Transcendental.MathlibExt.StraightSimplex

/-!
# An explicit primitive of a form with zero class, step 1 of 7: `totalD_constTotal`

The overview is in `QOU.Transcendental.MathlibExt.PrimitiveDescent`.

Archimedean step: T3 `SmoothForms.totalD_constTotal`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable (F U) in
/-- Families of smooth forms, one in each degree. -/
abbrev TotalForms : Type := ∀ n, smoothForms F U n

/-- The exterior derivative on families of forms. -/
noncomputable def totalD : TotalForms F U →ₗ[ℝ] TotalForms F U :=
  LinearMap.pi fun
    | 0 => 0
    | n + 1 => d ∘ₗ LinearMap.proj n

/-- The cone operator on families of forms. -/
noncomputable def totalCone (hU : Convex ℝ (U : Set E)) (p : U) :
    TotalForms F U →ₗ[ℝ] TotalForms F U :=
  LinearMap.pi fun n => coneOp hU p ∘ₗ LinearMap.proj (n + 1)

/-- The constant form of degree zero. -/
noncomputable def constForm : F →ₗ[ℝ] smoothForms F U 0 where
  toFun y := ofFun (fun _ => ContinuousAlternatingMap.constOfIsEmpty ℝ E (Fin 0) y) contDiffOn_const
  map_add' y z := ext fun x hx => by
    rw [Submodule.coe_add, Pi.add_apply, ofFun_apply _ hx, ofFun_apply _ hx, ofFun_apply _ hx]
    rfl
  map_smul' c y := ext fun x hx => by
    rw [Submodule.coe_smul, Pi.smul_apply, ofFun_apply _ hx, ofFun_apply _ hx]
    rfl

variable (U) in
/-- The constant family in degree zero. -/
noncomputable def constTotal : F →ₗ[ℝ] TotalForms F U :=
  LinearMap.single ℝ (fun n => smoothForms F U n) 0 ∘ₗ constForm

/-- The constant family in degree zero with the value of a family at `p`. -/
noncomputable def totalEval (p : U) : TotalForms F U →ₗ[ℝ] TotalForms F U :=
  constTotal U ∘ₗ eval p ∘ₗ LinearMap.proj 0

omit [CompleteSpace F] in
theorem totalD_constTotal (y : F) : totalD (constTotal U y) = 0 := by
  funext n
  match n with
  | 0 => rfl
  | 1 =>
    refine ext fun z hz => (d_apply _ hz).trans ?_
    refine (ofFun_eventuallyEq contDiffOn_const hz).extDeriv_eq.trans ?_
    refine (extDeriv_constOfIsEmpty (fun _ => y) z).trans ?_
    ext v
    simp
  | n + 2 => exact map_zero d

end MathlibExt.SmoothForms
