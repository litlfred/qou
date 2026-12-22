import MathlibExt.GroupCohomologyResolution
import QOU.Transcendental.MathlibExt.SmoothForms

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

/-- An action of a group on an open set `U` by smooth maps.  The maps are given on all of `E`,
and only their values on `U` matter. -/
structure SmoothAction (Γ : Type) [Group Γ] (U : Opens E) where
  /-- The map given by a group element. -/
  act : Γ → E → E
  contDiffOn (g : Γ) : ContDiffOn ℝ ∞ (act g) U
  mapsTo (g : Γ) : MapsTo (act g) U U
  one_act (x : E) : x ∈ U → act 1 x = x
  mul_act (g h : Γ) (x : E) : x ∈ U → act (g * h) x = act g (act h x)

variable {U : Opens E} (A : SmoothAction Γ U) {F : Type} [NormedAddCommGroup F]
  [NormedSpace ℝ F] (σ : Γ →* (F →L[ℝ] F))

namespace SmoothAction

/-- The action of `Γ` on smooth forms with values in a representation: `g` sends `η` to
`σ(g) ∘ (g⁻¹)^* η`. -/
noncomputable def formsρ (n : ℕ) : Representation ℝ Γ (smoothForms F U n) where
  toFun g := postcomp (σ g) ∘ₗ pull (A.act g⁻¹) (A.contDiffOn _) (A.mapsTo _)
  map_one' := LinearMap.ext fun η => by
    refine (congrArg (postcomp (σ 1)) (pull_of_eqOn_id (A.contDiffOn 1⁻¹) (A.mapsTo 1⁻¹)
      (fun x hx => by rw [inv_one, A.one_act x hx]) η)).trans ?_
    refine ext fun x hx => ?_
    rw [postcomp_apply _ _ hx, map_one]
    rfl
  map_mul' g h := LinearMap.ext fun η => by
    refine (congrArg (postcomp (σ (g * h))) (pull_pull (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹)
      (A.contDiffOn h⁻¹) (A.mapsTo h⁻¹) (A.contDiffOn (g * h)⁻¹) (A.mapsTo (g * h)⁻¹)
      (fun x hx => by rw [mul_inv_rev, A.mul_act _ _ x hx]) η).symm).trans ?_
    refine Eq.trans ?_ (congrArg (postcomp (σ g))
      (pull_postcomp (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹) (σ h) _).symm)
    refine ext fun x hx => ?_
    rw [postcomp_apply _ _ hx, postcomp_apply _ _ hx, postcomp_apply _ _ hx, map_mul]
    rfl

/-- The representation of `Γ` on smooth forms of degree `n`. -/
noncomputable abbrev formsRep (n : ℕ) : Rep ℝ Γ :=
  Rep.of (A.formsρ σ n)

theorem formsρ_apply {n : ℕ} (g : Γ) (η : smoothForms F U n) {x : E} (hx : x ∈ U) :
    (A.formsρ σ n g η).1 x = (σ g).compContinuousAlternatingMap
      ((η.1 (A.act g⁻¹ x)).compContinuousLinearMap (fderiv ℝ (A.act g⁻¹) x)) := by
  refine (postcomp_apply _ _ hx).trans ?_
  rw [pull_apply _ _ _ hx]

end SmoothAction

/-- A cutoff function for an action: a smooth function whose translates are locally finite and
have sum `1`. -/
structure Cutoff where
  /-- The cutoff function. -/
  χ : E → ℝ
  contDiffOn : ContDiffOn ℝ ∞ χ U
  locallyFinite (x : E) : x ∈ U →
    ∃ V ∈ 𝓝 x, {g : Γ | ∃ y ∈ V, y ∈ U ∧ χ (A.act g⁻¹ y) ≠ 0}.Finite
  sum_eq_one (x : E) : x ∈ U → ∑ᶠ g : Γ, χ (A.act g⁻¹ x) = 1

namespace Cutoff

variable {A} (c : Cutoff A) {n : ℕ}

/-- The average of a family of forms with respect to a cutoff function. -/
noncomputable def average (a : Γ → smoothForms F U n) (x : E) : E [⋀^Fin n]→L[ℝ] F :=
  ∑ᶠ g : Γ, c.χ (A.act g⁻¹ x) • (a g).1 x

theorem finite_support {x : E} (hx : x ∈ U) : {g : Γ | c.χ (A.act g⁻¹ x) ≠ 0}.Finite := by
  obtain ⟨V, hV, h⟩ := c.locallyFinite x hx
  exact h.subset fun g hg => ⟨x, mem_of_mem_nhds hV, hx, hg⟩

theorem finite_support_smul (a : Γ → smoothForms F U n) {x : E} (hx : x ∈ U) :
    (Function.support fun g : Γ => c.χ (A.act g⁻¹ x) • (a g).1 x).Finite :=
  (c.finite_support hx).subset fun g hg h => hg (show c.χ (A.act g⁻¹ x) • (a g).1 x = 0 by
    rw [h, zero_smul])

theorem contDiffOn_average (a : Γ → smoothForms F U n) : ContDiffOn ℝ ∞ (c.average a) U := by
  intro x hx
  obtain ⟨V, hV, h⟩ := c.locallyFinite x hx
  have hsum : ContDiffAt ℝ ∞
      (fun y => ∑ g ∈ h.toFinset, c.χ (A.act g⁻¹ y) • (a g).1 y) x :=
    ContDiffAt.sum fun g _ => ContDiffAt.smul
      ((c.contDiffOn.comp (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹)).contDiffAt (U.isOpen.mem_nhds hx))
      (contDiffAt (a g) hx)
  refine (hsum.congr_of_eventuallyEq ?_).contDiffWithinAt
  filter_upwards [hV, U.isOpen.mem_nhds hx] with y hy hyU
  refine finsum_eq_sum_of_support_subset _ fun g hg => ?_
  rw [Finite.coe_toFinset]
  exact ⟨y, hy, hyU, fun h => hg (show c.χ (A.act g⁻¹ y) • (a g).1 y = 0 by
    rw [h, zero_smul])⟩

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
