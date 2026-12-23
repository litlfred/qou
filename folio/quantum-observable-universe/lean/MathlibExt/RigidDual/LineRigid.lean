import MathlibExt.QuantumKoszul.RigidComplex
import MathlibExt.RigidDual.GroundRing
import MathlibExt.RigidDual.LineCover

/-!
# The dual over a line is a rigid dualizing complex over the ground ring

`L` is an algebra over `R[t]`, finite and projective as a module, where `R` is a semisimple commutative ring, for
example a field. The dual `Omega R[t] L` over `R[t]`, placed in degree `-1`, is a rigid dualizing complex of the
`R`-algebra `L` (`line_isRigidDualizing`). The shift comes from the line: `R[t]` has dimension one over `R`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite Polynomial CategoryTheory Abelian MathlibExt.QuantumKoszul

noncomputable section

namespace MathlibExt.RigidDual

universe u w w₁ w₂

attribute [local instance] groundModule ground_tower_left ground_tower_right

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R[X] L]

/-- The injective dimension of the dual over a line. -/
theorem line_injectiveDimension [IsSemisimpleRing R] [Module.Projective R[X] L] :
    HasInjectiveDimensionLT (ModuleCat.of L (Omega R[X] L)) 2 := by
  letI := HasExt.standard (ModuleCat.{u} L)
  refine HasInjectiveDimensionLT.mk (X := ModuleCat.of L (Omega R[X] L)) (n := 2) fun i hi Y e => ?_
  obtain ⟨i, rfl⟩ : ∃ j, i = j + 2 := ⟨i - 2, by omega⟩
  letI : Module R[X] Y := Module.compHom Y (algebraMap R[X] L)
  letI : Module R Y := Module.compHom Y (algebraMap R R[X])
  haveI : IsScalarTower R[X] L Y := ⟨fun r b m => by
    rw [Algebra.smul_def, mul_smul]; rfl⟩
  haveI : IsScalarTower R R[X] Y := ⟨fun r b m => by
    rw [Algebra.smul_def, mul_smul]; rfl⟩
  haveI : Module.Projective R Y := Module.projective_of_isSemisimpleRing R Y
  exact ext_omega_eq_zero_line (R := R) Y i e

variable [Algebra R L] [IsScalarTower R R[X] L]

/-- Rigidity over the ground ring, in terms of the inner action `innerMap`. -/
theorem exists_groundRigid_inner {R P L : Type u} [CommRing R] [CommRing P] [Algebra R P] [Ring L] [Algebra P L]
    [Algebra R L] [IsScalarTower R P L] [Module.Finite P L] [Module.Projective P L]
    [HasExt.{w} (ModuleCat.{u} (L ⊗[R] Lᵐᵒᵖ))] {δ : P ⊗[R] P} (hδ : IsDiagonal R P δ) :
    (∀ φ : Env R L L →ₗ[L ⊗[R] Lᵐᵒᵖ] Outer R (Omega P L) L, φ = 0) ∧
    (∀ (i : ℕ) (x : Ext (ModuleCat.of (L ⊗[R] Lᵐᵒᵖ) (Env R L L))
      (ModuleCat.of (L ⊗[R] Lᵐᵒᵖ) (Outer R (Omega P L) L)) (i + 2)), x = 0) ∧
    ∃ θ : Omega P L ≃+ Ext (ModuleCat.of (L ⊗[R] Lᵐᵒᵖ) (Env R L L))
        (ModuleCat.of (L ⊗[R] Lᵐᵒᵖ) (Outer R (Omega P L) L)) 1,
      ∀ (x y : L) f, θ (x • op y • f) =
        (θ f).comp (Ext.mk₀ (ModuleCat.ofHom (innerMap (Omega P L) x y))) (add_zero 1) := by
  obtain ⟨h0, h2, θ, hθ⟩ := exists_groundRigid (L := L) hδ
  refine ⟨h0, h2, θ, fun x y f => ?_⟩
  obtain ⟨ρ, hρ, hρ'⟩ := hθ x y
  rw [hρ']
  congr 3
  refine LinearMap.ext fun z => ?_
  change Omega P L ⊗[R] Omega P L at z
  induction z with
  | zero => exact (map_zero ρ).trans (map_zero (innerMap _ x y)).symm
  | add z z' h h' => exact (map_add ρ _ _).trans ((congrArg₂ (· + ·) h h').trans (map_add (innerMap _ x y) _ _).symm)
  | tmul f g => exact hρ f g

/-- **The dual over a line, in degree `-1`, is a rigid dualizing complex over the ground ring.** -/
theorem line_isRigidDualizing [IsSemisimpleRing R] [Module.Finite R[X] L] [Module.Projective R[X] L]
    [HasExt.{w} (ModuleCat.{u} (L ⊗[R] Lᵐᵒᵖ))] [HasExt.{w₁} (ModuleCat.{u} L)] [HasExt.{w₂} (ModuleCat.{u} Lᵐᵒᵖ)] :
    IsRigidDualizing R L (Omega R[X] L) 1 := by
  haveI : Module.Finite R[X] Lᵐᵒᵖ := Module.Finite.equiv (opLinearEquiv R[X] (M := L))
  haveI : Module.Projective R[X] Lᵐᵒᵖ := Module.Projective.of_equiv (opLinearEquiv R[X] (M := L))
  haveI : Module.Finite R[X] (Omega R[X] L) := inferInstanceAs (Module.Finite R[X] (Module.Dual R[X] L))
  haveI : Module.Projective R[X] (Omega R[X] L) := inferInstanceAs (Module.Projective R[X] (Module.Dual R[X] L))
  have iso : ModuleCat.of Lᵐᵒᵖ (Omega R[X] Lᵐᵒᵖ) ≅ ModuleCat.of Lᵐᵒᵖ (Omega R[X] L) := (omegaOp R[X] L).toModuleIso
  have hl : HasInjectiveDimensionLT (ModuleCat.of L (Omega R[X] L)) 2 := line_injectiveDimension
  haveI : HasInjectiveDimensionLT (ModuleCat.of Lᵐᵒᵖ (Omega R[X] Lᵐᵒᵖ)) 2 := line_injectiveDimension
  have hr : HasInjectiveDimensionLT (ModuleCat.of Lᵐᵒᵖ (Omega R[X] L)) 2 := hasInjectiveDimensionLT_of_iso iso 2
  obtain ⟨h0, h2, θ, hθ⟩ := exists_groundRigid_inner (L := L) (isDiagonal_line R)
  exact
  { injective_left := ⟨2, hl⟩
    injective_right := ⟨2, hr⟩
    rigid_vanish := fun i hi x => by
      obtain _ | _ | i := i
      · obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 x
        rw [show φ = 0 from ModuleCat.hom_ext (h0 φ.hom), Ext.mk₀_zero]
      · exact absurd rfl hi
      · exact h2 i x
    rigid := ⟨θ.symm, fun z x y => by
      rw [AddEquiv.symm_apply_eq, hθ, AddEquiv.apply_symm_apply]⟩
    dual_left_vanish := fun i x => ext_omega_eq_zero (R := R[X]) i (Omega R[X] L) x
    dual_left := omega_isDualizing.balanced
    dual_right_vanish := fun i x => by
      let v := ModuleCat.ofHom (omegaOp R[X] L).symm.toLinearMap
      let u := ModuleCat.ofHom (omegaOp R[X] L).toLinearMap
      have h : x.comp (Ext.mk₀ v) (add_zero _) = 0 := ext_omega_eq_zero (R := R[X]) i (Omega R[X] L) _
      have h2 := congrArg (fun y => y.comp (Ext.mk₀ u) (add_zero _)) h
      have hvu : v ≫ u = 𝟙 _ := ModuleCat.hom_ext (LinearMap.ext (omegaOp R[X] L).apply_symm_apply)
      simp only [Ext.zero_comp] at h2
      rwa [Ext.comp_assoc_of_third_deg_zero, Ext.mk₀_comp_mk₀, hvu, Ext.comp_mk₀_id] at h2
    dual_right := fun f => by
      obtain ⟨c, hc, hu⟩ := (omega_isDualizing (R := R[X]) (A := Lᵐᵒᵖ)).balanced
        ((omegaOp R[X] L).symm.toLinearMap ∘ₗ f ∘ₗ (omegaOp R[X] L).toLinearMap)
      refine ⟨c.unop, fun m => ?_, fun x hx => ?_⟩
      · exact congrArg (omegaOp R[X] L) (hc ((omegaOp R[X] L).symm m))
      · exact congrArg unop (hu (op x) fun m => congrArg (omegaOp R[X] L).symm (hx (omegaOp R[X] L m))) }

end MathlibExt.RigidDual
