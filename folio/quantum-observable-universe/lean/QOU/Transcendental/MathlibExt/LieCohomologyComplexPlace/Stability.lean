import MathlibExt.LieCohomology.Stability
import QOU.Transcendental.MathlibExt.LieCohomologyComplexPlace

/-!
# Stability of the cohomology of `𝔤𝔩_N(ℂ)` relative to `U(N)`

For an isometry `j : V → V'` of finite-dimensional complex inner product spaces and `n ≤ dim V`,
the restriction `Hⁿ(𝔤𝔩(V'), U(V'); M) → Hⁿ(𝔤𝔩(V), U(V); M)` is an isomorphism
(`relMap_complex_bijective`), so the cohomology in degree `n` does not depend on `N ≥ n`.

Archimedean step: T3 relMap_complex_bijective (the adjoint of an isometry is a left inverse).
Everything else is `LieCohomology.SemilinearInvolution.relCohomologyEndEquiv_relMap`.
-/

set_option autoImplicit false

namespace LieCohomology

universe v w

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {V V' : Type v} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [FiniteDimensional ℂ V]
variable [NormedAddCommGroup V'] [InnerProductSpace ℂ V'] [FiniteDimensional ℂ V']
variable [Module ℝ V] [IsScalarTower ℝ ℂ V] [Module ℝ V'] [IsScalarTower ℝ ℂ V']
variable (M : Type w) [AddCommGroup M] [Module ℝ M] [Module ℂ M] [IsScalarTower ℝ ℂ M]
variable [LieRingModule (Module.End ℂ V) M] [LieModule ℝ (Module.End ℂ V) M]
variable [LieModule.IsTrivial (Module.End ℂ V) M]
variable [LieRingModule (Module.End ℂ V') M] [LieModule ℝ (Module.End ℂ V') M]
variable [LieModule.IsTrivial (Module.End ℂ V') M] (j : V →ₗᵢ[ℂ] V')

/-- The inclusion `(𝔤𝔩(V), U(V)) → (𝔤𝔩(V'), U(V'))` of an isometry `V → V'`: the map
`X ↦ j X j^*` on endomorphisms and `g ↦ j g j^* + (1 - j j^*)` on unitary maps. -/
noncomputable def complexInclusion :
    RelHom (skewAdjointEnd V') (unitarySymmetries V' M) (skewAdjointEnd V)
      (unitarySymmetries V M) :=
  have hrj : LinearMap.adjoint j.toLinearMap ∘ₗ j.toLinearMap = LinearMap.id :=
    LinearMap.ext fun x => ext_inner_left ℂ fun y => by
      rw [LinearMap.comp_apply, LinearMap.adjoint_inner_right]; exact j.inner_map_map y x
  have hstar : ∀ g : Module.End ℂ V,
      star (extendEnd j.toLinearMap (LinearMap.adjoint j.toLinearMap) g) =
        extendEnd j.toLinearMap (LinearMap.adjoint j.toLinearMap) (star g) := fun g => by
    refine LinearMap.ext fun x => ext_inner_left ℂ fun y => ?_
    refine (LinearMap.adjoint_inner_right _ y x).trans ?_
    simp only [extendEnd_apply, inner_add_left, inner_add_right, inner_sub_left, inner_sub_right,
      ← LinearMap.adjoint_inner_right j.toLinearMap, ← LinearMap.adjoint_inner_left j.toLinearMap,
      LinearMap.star_eq_adjoint, LinearMap.adjoint_inner_right g]
  { φ := { (endInclusion hrj).toLinearMap.restrictScalars ℝ with
      map_lie' := fun {X Y} => (endInclusion hrj).map_lie X Y }
    ψ := LinearMap.id
    compat := fun x m => by rw [trivial_lie_zero, trivial_lie_zero, map_zero]
    map_mem := fun X hX => by
      rw [mem_skewAdjointEnd] at hX ⊢
      change LinearMap.adjoint (j.toLinearMap ∘ₗ X ∘ₗ LinearMap.adjoint j.toLinearMap) =
        -(j.toLinearMap ∘ₗ X ∘ₗ LinearMap.adjoint j.toLinearMap)
      rw [LinearMap.adjoint_comp, LinearMap.adjoint_comp, LinearMap.adjoint_adjoint, hX,
        LinearMap.comp_neg, LinearMap.neg_comp, LinearMap.comp_assoc]
    symm := fun g => ⟨⟨extendEnd j.toLinearMap (LinearMap.adjoint j.toLinearMap) g,
      Unitary.mem_iff.mpr
        ⟨by rw [hstar, extendEnd_mul hrj, (Unitary.mem_iff.mp g.2).1, extendEnd_one],
          by rw [hstar, extendEnd_mul hrj, (Unitary.mem_iff.mp g.2).2, extendEnd_one]⟩⟩,
      fun X => (endInclusion_conj hrj _ _ X).trans
        (congrArg (· * endInclusion hrj X * extendEnd j.toLinearMap _ (g : Module.End ℂ V))
          (hstar g).symm), fun _ => rfl⟩ }

/-- **Stability at a complex place**: for `n ≤ dim V` the restriction
`Hⁿ(𝔤𝔩(V'), U(V'); M) → Hⁿ(𝔤𝔩(V), U(V); M)` is an isomorphism. -/
theorem relMap_complex_bijective (n : ℕ) (hn : n ≤ Module.finrank ℂ V) :
    Function.Bijective (relMap (complexInclusion M j) n) := by
  have hrj : LinearMap.adjoint j.toLinearMap ∘ₗ j.toLinearMap = LinearMap.id :=
    LinearMap.ext fun x => ext_inner_left ℂ fun y => by
      rw [LinearMap.comp_apply, LinearMap.adjoint_inner_right]; exact j.inner_map_map y x
  have hn' := hn.trans (LinearMap.finrank_le_finrank_of_injective (f := j.toLinearMap) j.injective)
  refine bijective_of_values (relCohomologyComplexEquiv V M n hn).toEquiv
    (relCohomologyComplexEquiv V' M n hn').toEquiv _ id Function.bijective_id fun x q => ?_
  refine SemilinearInvolution.relCohomologyEndEquiv_relMap isQuadratic_complex (negAdjoint V)
    (negAdjoint V') (unitarySymmetries V M) (unitarySymmetries V' M) (Module.finBasis ℂ V)
    (Module.finBasis ℂ V') (Fin.castLEEmb hn) (Fin.castLEEmb hn')
    (fun g X => by
      change star (g : Module.End ℂ V) * (-star X) * g = -star (star (g : Module.End ℂ V) * X * g)
      simp only [star_mul, star_star, mul_neg, neg_mul, mul_assoc])
    (fun g => ⟨⟨star (g : Module.End ℂ V), g, (Unitary.mem_iff.mp g.2).1,
      (Unitary.mem_iff.mp g.2).2⟩, fun _ => rfl⟩) (fun _ _ => rfl)
    (fun g X => by
      change star (g : Module.End ℂ V') * (-star X) * g = -star (star (g : Module.End ℂ V') * X * g)
      simp only [star_mul, star_star, mul_neg, neg_mul, mul_assoc])
    (fun g => ⟨⟨star (g : Module.End ℂ V'), g, (Unitary.mem_iff.mp g.2).1,
      (Unitary.mem_iff.mp g.2).2⟩, fun _ => rfl⟩) (fun _ _ => rfl)
    (complexInclusion M j) hrj (fun _ => rfl) (fun X => ?_) LinearMap.id (fun _ => rfl) x q
  change j.toLinearMap ∘ₗ (-LinearMap.adjoint X) ∘ₗ LinearMap.adjoint j.toLinearMap =
    -LinearMap.adjoint (j.toLinearMap ∘ₗ X ∘ₗ LinearMap.adjoint j.toLinearMap)
  rw [LinearMap.adjoint_comp, LinearMap.adjoint_comp, LinearMap.adjoint_adjoint,
    LinearMap.neg_comp, LinearMap.comp_neg, LinearMap.comp_assoc]

end LieCohomology
