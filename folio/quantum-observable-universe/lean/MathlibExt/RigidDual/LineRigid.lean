import MathlibExt.RigidDual.FiniteDimension
import MathlibExt.RigidDual.GroundRing
import MathlibExt.RigidDual.LineCover

/-!
# The dual over a line is a rigid dualizing complex over the ground ring

`L` is an algebra over `R[t]`, finite and projective as a module, where `R` is a commutative ring of finite global
dimension, for example a field or the integers. The dual `Omega R[t] L` over `R[t]`, placed in degree `-1`, is a rigid
dualizing complex of the `R`-algebra `L` (`line_isRigidDualizing`). The shift comes from the line.
-/

set_option autoImplicit false

open TensorProduct MulOpposite Polynomial CategoryTheory Abelian MathlibExt.QuantumKoszul

noncomputable section

namespace MathlibExt.RigidDual

universe u w w₁ w₂

attribute [local instance] groundModule ground_tower_left ground_tower_right

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R[X] L]

variable [Algebra R L] [IsScalarTower R R[X] L]

/-- A module that is projective over `R[t]` is projective over `R`. -/
theorem projective_ground [Module.Projective R[X] L] : Module.Projective R L := by
  obtain ⟨s, hs⟩ := Module.projective_def'.1 (inferInstanceAs (Module.Projective R[X] L))
  haveI : Module.Projective R (L →₀ R[X]) := finsupp_projective L
  exact Module.Projective.of_split (s.restrictScalars R)
    ((Finsupp.linearCombination R[X] (id : L → L)).restrictScalars R) (LinearMap.ext fun x => LinearMap.congr_fun hs x)

/-- The dual over a line has finite injective dimension over a ring of finite global dimension. -/
theorem line_injectiveDimension [Module.Projective R[X] L]
    (hR : ∃ n, ∀ Y : ModuleCat.{u} R, HasProjectiveDimensionLT Y n) :
    ∃ n, HasInjectiveDimensionLT (ModuleCat.of L (Omega R[X] L)) n := by
  haveI : Module.Projective R L := projective_ground
  letI := HasExt.standard (ModuleCat.{u} L)
  refine injectiveDimension_of_groundDimension (R := R) _ 1 (fun M _ _ _ _ _ i x => ?_) hR
  letI : Module R[X] M := Module.compHom M (algebraMap R[X] L)
  haveI : IsScalarTower R[X] L M := ⟨fun r b m => by
    rw [Algebra.smul_def, mul_smul]; rfl⟩
  haveI : IsScalarTower R R[X] M := ⟨fun r p m => by
    change algebraMap R[X] L (r • p) • m = r • algebraMap R[X] L p • m
    rw [← smul_assoc]
    congr 1
    rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one, smul_assoc]⟩
  exact ext_omega_eq_zero_line (R := R) M i x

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

/-- **The dual over a line, in degree `-1`, is a rigid dualizing complex over the ground ring**, if it has finite
injective dimension on both sides. -/
theorem line_isRigidDualizing_of_injectiveDimension [Module.Finite R[X] L] [Module.Projective R[X] L]
    [HasExt.{w} (ModuleCat.{u} (L ⊗[R] Lᵐᵒᵖ))] [HasExt.{w₁} (ModuleCat.{u} L)] [HasExt.{w₂} (ModuleCat.{u} Lᵐᵒᵖ)]
    (hl : ∃ n, HasInjectiveDimensionLT (ModuleCat.of L (Omega R[X] L)) n)
    (hr : ∃ n, HasInjectiveDimensionLT (ModuleCat.of Lᵐᵒᵖ (Omega R[X] L)) n) :
    IsRigidDualizing R L (Omega R[X] L) 1 := by
  haveI : Module.Projective R[X] Lᵐᵒᵖ := Module.Projective.of_equiv (opLinearEquiv R[X] (M := L))
  obtain ⟨h0, h2, θ, hθ⟩ := exists_groundRigid_inner (L := L) (isDiagonal_line R)
  exact
  { injective_left := hl
    injective_right := hr
    rigid_vanish := fun i hi x => by
      obtain _ | _ | i := i
      · obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 x
        rw [show φ = 0 from ModuleCat.hom_ext (h0 φ.hom), Ext.mk₀_zero]
      · exact absurd rfl hi
      · exact h2 i x
    rigid := ⟨θ.symm, fun z x y => by
      rw [AddEquiv.symm_apply_eq, hθ, AddEquiv.apply_symm_apply]⟩
    dual_left_vanish := omega_dual_left_vanish
    dual_left := omega_isDualizing.balanced
    dual_right_vanish := omega_dual_right_vanish
    dual_right := omega_dual_right }

/-- The same over a ring of finite global dimension, where the injective dimension is always finite. -/
theorem line_isRigidDualizing (hR : ∃ n, ∀ Y : ModuleCat.{u} R, HasProjectiveDimensionLT Y n) [Module.Finite R[X] L]
    [Module.Projective R[X] L] [HasExt.{w} (ModuleCat.{u} (L ⊗[R] Lᵐᵒᵖ))] [HasExt.{w₁} (ModuleCat.{u} L)]
    [HasExt.{w₂} (ModuleCat.{u} Lᵐᵒᵖ)] : IsRigidDualizing R L (Omega R[X] L) 1 :=
  haveI : Module.Projective R[X] Lᵐᵒᵖ := Module.Projective.of_equiv (opLinearEquiv R[X] (M := L))
  line_isRigidDualizing_of_injectiveDimension (line_injectiveDimension hR)
    (injectiveDimension_of_iso (omegaOp R[X] L).toModuleIso (line_injectiveDimension (L := Lᵐᵒᵖ) hR))

end MathlibExt.RigidDual
