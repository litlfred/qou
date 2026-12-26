import QOU.Transcendental.MathlibExt.SmoothFormsAcyclic.ContDiffOnAverage

/-!
# Smooth forms with a group action are acyclic

Let a group `Γ` act on an open subset `U` of a real normed space by smooth maps, and on a normed
space `F` by continuous linear maps `σ(g)`.  Then `Γ` acts on the `F`-valued smooth forms on `U`,
where `g` sends `η` to `σ(g) ∘ (g⁻¹)^* η`.

A *cutoff function* for the action on `U` is a smooth function `χ` on `U` whose translates are
locally finite and have sum `1`.  Given a cutoff function, a family `(a_γ)` of forms has the
average `∑_γ χ(γ⁻¹ x) a_γ(x)`, a smooth form again.  The average of a constant family is its
value, and averaging commutes with `Γ`.  So the forms of each degree have no group cohomology in
positive degrees.

* `SmoothForms.SmoothAction`: smooth actions of a group on an open set.
* `SmoothForms.SmoothAction.formsRep`: the representation on forms.
* `SmoothForms.Cutoff`: cutoff functions.
* `SmoothForms.Cutoff.isZero_groupCohomology`: the forms are acyclic.

Archimedean step: T3 `SmoothForms.Cutoff.isZero_groupCohomology`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

open CategoryTheory CategoryTheory.Limits

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {U : Opens E} (A : SmoothAction Γ U) {F : Type} [NormedAddCommGroup F]
  [NormedSpace ℝ F] (σ : Γ →* (F →L[ℝ] F))

namespace Cutoff

variable {A} (c : Cutoff A) {n : ℕ}

variable (n) in
/-- A cutoff function defines an averaging operator on the smooth forms of each degree. -/
noncomputable def averaging : (A.formsRep σ n).Averaging where
  avg :=
    { toFun a := ofFun (c.average a) (c.contDiffOn_average a)
      map_add' a b := by
        refine ext fun x hx => ?_
        rw [Submodule.coe_add, Pi.add_apply]
        refine (ofFun_apply (c.contDiffOn_average (a + b)) hx).trans ?_
        rw [ofFun_apply (c.contDiffOn_average a) hx, ofFun_apply (c.contDiffOn_average b) hx]
        refine Eq.trans (finsum_congr fun g => ?_) (finsum_add_distrib
          (c.finite_support_smul a hx) (c.finite_support_smul b hx))
        exact smul_add _ _ _
      map_smul' r a := by
        refine ext fun x hx => ?_
        rw [Submodule.coe_smul, Pi.smul_apply]
        refine (ofFun_apply (c.contDiffOn_average (r • a)) hx).trans ?_
        rw [ofFun_apply (c.contDiffOn_average a) hx]
        refine Eq.trans (finsum_congr fun g => ?_) (smul_finsum r _).symm
        exact smul_comm (c.χ (A.act g⁻¹ x)) r ((a g).1 x) }
  avg_const a := ext fun x hx => by
    refine (ofFun_apply (c.contDiffOn_average fun _ => a) hx).trans ?_
    refine (finsum_smul _ _).symm.trans ?_
    rw [c.sum_eq_one x hx, one_smul]
  avg_smul g a := ext fun x hx => by
    refine (A.formsρ_apply σ g (ofFun (c.average a) (c.contDiffOn_average a)) hx).trans ?_
    refine Eq.trans ?_ (ofFun_apply
      (c.contDiffOn_average fun γ => A.formsρ σ n g (a (g⁻¹ * γ))) hx).symm
    rw [ofFun_apply (c.contDiffOn_average a) (A.mapsTo g⁻¹ hx)]
    let M : (E [⋀^Fin n]→L[ℝ] F) →ₗ[ℝ] E [⋀^Fin n]→L[ℝ] F :=
      (ContinuousLinearMap.compContinuousAlternatingMapₗ ℝ E F F (σ g)) ∘ₗ
        ContinuousAlternatingMap.compContinuousLinearMapₗ (fderiv ℝ (A.act g⁻¹) x)
    refine (M.toAddMonoidHom.map_finsum
      (c.finite_support_smul a (A.mapsTo g⁻¹ hx))).trans ?_
    refine Eq.trans (finsum_congr fun γ => ?_) (finsum_comp_equiv (Equiv.mulLeft g))
    refine (map_smul M (c.χ (A.act γ⁻¹ (A.act g⁻¹ x))) _).trans ?_
    change _ =
      c.χ (A.act (g * γ)⁻¹ x) • (A.formsρ σ n g (a (g⁻¹ * (g * γ)))).1 x
    rw [inv_mul_cancel_left, A.formsρ_apply σ g (a γ) hx, mul_inv_rev, A.mul_act _ _ x hx]
    rfl

include c in
/-- Smooth forms of a given degree have no group cohomology in positive degrees, if the action
has a cutoff function. -/
theorem isZero_groupCohomology (i : ℕ) :
    IsZero (groupCohomology (A.formsRep σ n) (i + 1)) :=
  groupCohomology.isZero_of_averaging (c.averaging σ n) i

end Cutoff

end MathlibExt.SmoothForms
