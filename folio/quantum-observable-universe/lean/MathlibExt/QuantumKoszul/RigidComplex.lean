import Mathlib.CategoryTheory.Abelian.Injective.Dimension
import Mathlib.CategoryTheory.Abelian.Projective.Dimension
import Mathlib.RingTheory.SimpleModule.InjectiveProjective
import MathlibExt.QuantumKoszul.TwistedRegular
import MathlibExt.RigidDual.ExtVanishing

/-!
# Rigid dualizing complexes concentrated in one degree

`IsRigidDualizing R A W d` says that the complex with the bimodule `W` in degree `-d` and zero elsewhere is a rigid
dualizing complex of the `R`-algebra `A`: finite injective dimension on both sides, a rigidifying isomorphism, and the
dualizing property. The complex `RHom (A, W[d] ⊗ W[d])` has the group `Extⁱ (A, W ⊗ W)` in degree `i - 2 d`, so it is
`W[d]` when these groups vanish for `i ≠ d` and `Extᵈ` is `W`. The groups are the right ones when `R` is semisimple, for
example a field, since then `W ⊗ W` is also the derived tensor product.

* `canon_isRigidDualizing`: the bimodule `Canon σ`, when it is rigid and `A` has finite global dimension.
* `omega_isRigidDualizing`: the dual of a finite algebra, with `d = 0`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian MathlibExt.RigidDual

noncomputable section

namespace MathlibExt.QuantumKoszul

universe u w w₁ w₂

/-- **Rigid dualizing complex, concentrated in degree `-d`.** -/
structure IsRigidDualizing (R A W : Type u) [CommRing R] [Ring A] [Algebra R A] [AddCommGroup W] [Module R W]
    [Module A W] [Module Aᵐᵒᵖ W] [IsScalarTower R A W] [IsScalarTower R Aᵐᵒᵖ W] [SMulCommClass A Aᵐᵒᵖ W] (d : ℕ)
    [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] [HasExt.{w₁} (ModuleCat.{u} A)] [HasExt.{w₂} (ModuleCat.{u} Aᵐᵒᵖ)] :
    Prop where
  /-- Finite injective dimension as a left module. -/
  injective_left : ∃ n, HasInjectiveDimensionLT (ModuleCat.of A W) n
  /-- Finite injective dimension as a right module. -/
  injective_right : ∃ n, HasInjectiveDimensionLT (ModuleCat.of Aᵐᵒᵖ W) n
  /-- `RHom (A, W[d] ⊗ W[d])` has no cohomology outside degree `-d`. -/
  rigid_vanish : ∀ i, i ≠ d → ∀ x : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A))
    (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R W A)) i, x = 0
  /-- The rigidifying isomorphism, linear for the inner bimodule structure. -/
  rigid : ∃ Ψ : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R W A)) d ≃+ W,
    ∀ (z : _) (x y : A), Ψ (z.comp (Ext.mk₀ (ModuleCat.ofHom (innerMap W x y))) (add_zero d)) = x • op y • Ψ z
  /-- `Extⁱ (W, W) = 0` over `A` for `i > 0`. -/
  dual_left_vanish : ∀ (i : ℕ) (x : Ext (ModuleCat.of A W) (ModuleCat.of A W) (i + 1)), x = 0
  /-- Right multiplication is a bijection from `A` to the endomorphisms of the left module `W`. -/
  dual_left : ∀ f : W →ₗ[A] W, ∃! y : A, ∀ m, f m = op y • m
  /-- `Extⁱ (W, W) = 0` over `Aᵐᵒᵖ` for `i > 0`. -/
  dual_right_vanish : ∀ (i : ℕ) (x : Ext (ModuleCat.of Aᵐᵒᵖ W) (ModuleCat.of Aᵐᵒᵖ W) (i + 1)), x = 0
  /-- Left multiplication is a bijection from `A` to the endomorphisms of the right module `W`. -/
  dual_right : ∀ f : W →ₗ[Aᵐᵒᵖ] W, ∃! x : A, ∀ m, f m = x • m

/-- If all modules have projective dimension less than `n`, they have injective dimension less than `n`. -/
theorem injectiveDimension_of_projectiveDimension {S : Type u} [Ring S] {n : ℕ}
    (h : ∀ Y : ModuleCat.{u} S, HasProjectiveDimensionLT Y n) (W : ModuleCat.{u} S) : HasInjectiveDimensionLT W n := by
  letI := HasExt.standard (ModuleCat.{u} S)
  exact HasInjectiveDimensionLT.mk (X := W) (n := n) fun i hi Y e => by
    haveI := h Y
    exact e.eq_zero_of_hasProjectiveDimensionLT n hi

section Canon

variable {R A : Type u} [CommRing R] [Ring A] [Algebra R A] {σ : A ≃ₐ[R] A}

/-- `Canon σ` is free of rank one as a right module. -/
def canonRight : Aᵐᵒᵖ ≃ₗ[Aᵐᵒᵖ] Canon σ where
  toFun x := show Canon σ from σ.symm x.unop
  invFun x := op (σ (show A from x))
  left_inv x := congrArg op (σ.apply_symm_apply x.unop)
  right_inv x := σ.symm_apply_apply (show A from x)
  map_add' x y := map_add σ.symm x.unop y.unop
  map_smul' x y := map_mul σ.symm y.unop x.unop

theorem canon_dual_left (f : Canon σ →ₗ[A] Canon σ) : ∃! y : A, ∀ m, f m = op y • m := by
  refine ⟨σ (show A from f (show Canon σ from (1 : A))), fun m => ?_, fun y hy => ?_⟩
  · have h := f.map_smul (show A from m) (show Canon σ from (1 : A))
    have e : (show A from m) • (show Canon σ from (1 : A)) = m := mul_one (show A from m)
    rw [e] at h
    refine h.trans ?_
    exact (congrArg ((show A from m) * ·) (σ.symm_apply_apply (show A from f (show Canon σ from (1 : A))))).symm
  · have h : (show A from f (show Canon σ from (1 : A))) = 1 * σ.symm y := hy _
    rw [h, one_mul, AlgEquiv.apply_symm_apply]

theorem canon_dual_right (f : Canon σ →ₗ[Aᵐᵒᵖ] Canon σ) : ∃! x : A, ∀ m, f m = x • m := by
  refine ⟨show A from f (show Canon σ from (1 : A)), fun m => ?_, fun x hx => ?_⟩
  · have h := f.map_smul (op (σ (show A from m))) (show Canon σ from (1 : A))
    have e : op (σ (show A from m)) • (show Canon σ from (1 : A)) = m :=
      (one_mul _).trans (σ.symm_apply_apply (show A from m))
    rw [e] at h
    refine h.trans ?_
    exact congrArg ((show A from f (show Canon σ from (1 : A))) * ·) (σ.symm_apply_apply (show A from m))
  · exact ((hx (show Canon σ from (1 : A))).trans (mul_one x)).symm

/-- **`Canon σ` in degree `-d` is a rigid dualizing complex**, if it is rigid and all modules have projective dimension
less than `n`. -/
theorem canon_isRigidDualizing {d n : ℕ} [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))]
    [HasExt.{w₁} (ModuleCat.{u} A)] [HasExt.{w₂} (ModuleCat.{u} Aᵐᵒᵖ)]
    (hl : ∀ Y : ModuleCat.{u} A, HasProjectiveDimensionLT Y n)
    (hr : ∀ Y : ModuleCat.{u} Aᵐᵒᵖ, HasProjectiveDimensionLT Y n)
    (h : (∀ i, i ≠ d → ∀ x : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A))
      (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R (Canon σ) A)) i, x = 0) ∧
      ∃ Ψ : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R (Canon σ) A)) d ≃+
        Canon σ, ∀ (z : _) (x y : A),
          Ψ (z.comp (Ext.mk₀ (ModuleCat.ofHom (innerMap (Canon σ) x y))) (add_zero d)) = x • op y • Ψ z) :
    IsRigidDualizing R A (Canon σ) d where
  injective_left := ⟨n, injectiveDimension_of_projectiveDimension hl _⟩
  injective_right := ⟨n, injectiveDimension_of_projectiveDimension hr _⟩
  rigid_vanish := h.1
  rigid := h.2
  dual_left_vanish i x := by
    haveI : Module.Projective A (Canon σ) := inferInstanceAs (Module.Projective A A)
    haveI : Projective (ModuleCat.of A (Canon σ)) := (IsProjective.iff_projective _).1 inferInstance
    exact x.eq_zero_of_projective
  dual_left := canon_dual_left
  dual_right_vanish i x := by
    haveI : Module.Projective Aᵐᵒᵖ (Canon σ) := Module.Projective.of_equiv canonRight
    haveI : Projective (ModuleCat.of Aᵐᵒᵖ (Canon σ)) := (IsProjective.iff_projective _).1 inferInstance
    exact x.eq_zero_of_projective
  dual_right := canon_dual_right

end Canon

section Dual

variable {R A W : Type u} [CommRing R] [Ring A] [Algebra R A] [AddCommGroup W] [Module R W] [Module A W]
  [Module Aᵐᵒᵖ W] [IsScalarTower R A W] [IsScalarTower R Aᵐᵒᵖ W] [SMulCommClass A Aᵐᵒᵖ W]

/-- A rigidifying isomorphism onto the outer centre of `W ⊗ W` is one onto `Ext⁰ (A, W ⊗ W)`. -/
theorem rigid_zero [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] (r : Rigid R A W) :
    ∃ Ψ : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A)) (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R W A)) 0 ≃+ W,
      ∀ (z : _) (x y : A), Ψ (z.comp (Ext.mk₀ (ModuleCat.ofHom (innerMap W x y))) (add_zero 0)) = x • op y • Ψ z := by
  let ev₁ : (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A) ⟶ ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R W A)) ≃+
      outerCentre R A W := ModuleCat.homAddEquiv.trans (homOuter R A W)
  let ρ' : W ≃+ outerCentre R A W := AddEquiv.ofBijective
    ({ toFun := fun f => ⟨r.ρ f, r.range ▸ ⟨f, rfl⟩⟩
       map_zero' := Subtype.ext (map_zero _)
       map_add' := fun f g => Subtype.ext (map_add _ f g) } : W →+ outerCentre R A W)
    ⟨fun f g h => r.injective (congrArg Subtype.val h), fun z => by
      obtain ⟨f, hf⟩ : z.1 ∈ LinearMap.range r.ρ := r.range.symm ▸ z.2
      exact ⟨f, Subtype.ext hf⟩⟩
  refine ⟨(Ext.addEquiv₀.trans ev₁).trans ρ'.symm, fun z x y => ?_⟩
  obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 z
  have h0 : ∀ ψ : (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A) ⟶ ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R W A)),
      ((Ext.addEquiv₀.trans ev₁).trans ρ'.symm) (Ext.mk₀ ψ) = ρ'.symm (ev₁ ψ) := fun ψ =>
    congrArg (fun t => ρ'.symm (ev₁ t)) (Ext.addEquiv₀.apply_symm_apply ψ)
  rw [Ext.mk₀_comp_mk₀, h0, h0, AddEquiv.symm_apply_eq]
  obtain ⟨w, hw⟩ := ρ'.surjective (ev₁ φ)
  rw [← hw, AddEquiv.symm_apply_apply]
  refine Subtype.ext ?_
  change innerMap W x y (φ.hom (show Env R A A from (1 : A))) = r.ρ (x • op y • w)
  have h1 : r.ρ w = φ.hom (show Env R A A from (1 : A)) := congrArg Subtype.val hw
  rw [r.left, r.right, h1]
  change TensorProduct.map (ract R W y) (lact R W x) _ = ((lact R W x).lTensor W ∘ₗ (ract R W y).rTensor W) _
  rw [LinearMap.lTensor_comp_rTensor]

variable (R A) in
/-- The dual of `A` as a left module over `Aᵐᵒᵖ`, seen as the dual of `Aᵐᵒᵖ`. -/
def omegaOp : Omega R Aᵐᵒᵖ ≃ₗ[Aᵐᵒᵖ] Omega R A where
  toFun f := show A →ₗ[R] R from (show Aᵐᵒᵖ →ₗ[R] R from f) ∘ₗ (opLinearEquiv R (M := A)).toLinearMap
  invFun f := show Aᵐᵒᵖ →ₗ[R] R from (show A →ₗ[R] R from f) ∘ₗ (opLinearEquiv R (M := A)).symm.toLinearMap
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- **The dual of a finite algebra over a semisimple commutative ring is a rigid dualizing complex**, in degree
`0`. -/
theorem omega_isRigidDualizing [IsSemisimpleRing R] [Module.Finite R A] [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))]
    [HasExt.{w₁} (ModuleCat.{u} A)] [HasExt.{w₂} (ModuleCat.{u} Aᵐᵒᵖ)] : IsRigidDualizing R A (Omega R A) 0 := by
  haveI pr : ∀ (M : Type u) [AddCommGroup M] [Module R M], Module.Projective R M := fun M _ _ =>
    Module.projective_of_isSemisimpleRing R M
  haveI : Module.Projective R A := pr A
  haveI : Module.Projective R Aᵐᵒᵖ := pr Aᵐᵒᵖ
  haveI : Module.Finite R Aᵐᵒᵖ := Module.Finite.equiv (opLinearEquiv R (M := A))
  have key : ∀ (B : Type u) [Ring B] [Algebra R B] [Module.Finite R B],
      HasInjectiveDimensionLT (ModuleCat.of B (Omega R B)) 1 := fun B _ _ _ => by
    letI := HasExt.standard (ModuleCat.{u} B)
    haveI : Module.Projective R B := pr B
    refine HasInjectiveDimensionLT.mk (X := ModuleCat.of B (Omega R B)) (n := 1) fun i hi Y e => ?_
    obtain ⟨i, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
    letI : Module R Y := Module.compHom Y (algebraMap R B)
    haveI : IsScalarTower R B Y := ⟨fun r b m => by
      rw [Algebra.smul_def, mul_smul]; rfl⟩
    haveI : Module.Projective R Y := pr Y
    exact ext_omega_eq_zero (R := R) i Y e
  have iso : ModuleCat.of Aᵐᵒᵖ (Omega R Aᵐᵒᵖ) ≅ ModuleCat.of Aᵐᵒᵖ (Omega R A) := (omegaOp R A).toModuleIso
  have hl := key A
  haveI := key Aᵐᵒᵖ
  have hr : HasInjectiveDimensionLT (ModuleCat.of Aᵐᵒᵖ (Omega R A)) 1 := hasInjectiveDimensionLT_of_iso iso 1
  obtain ⟨r, -⟩ := exists_omegaRigid (R := R) (A := A)
  exact
  { injective_left := ⟨1, hl⟩
    injective_right := ⟨1, hr⟩
    rigid_vanish := fun i hi => by
      obtain ⟨i, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      exact ext_env_eq_zero R A i
    rigid := rigid_zero r
    dual_left_vanish := fun i x => x.eq_zero_of_hasInjectiveDimensionLT 1 (by omega)
    dual_left := omega_isDualizing.balanced
    dual_right_vanish := fun i x => x.eq_zero_of_hasInjectiveDimensionLT 1 (by omega)
    dual_right := fun f => by
      obtain ⟨c, hc, hu⟩ := (omega_isDualizing (R := R) (A := Aᵐᵒᵖ)).balanced
        ((omegaOp R A).symm.toLinearMap ∘ₗ f ∘ₗ (omegaOp R A).toLinearMap)
      refine ⟨c.unop, fun m => ?_, fun x hx => ?_⟩
      · exact congrArg (omegaOp R A) (hc ((omegaOp R A).symm m))
      · exact congrArg unop (hu (op x) fun m => congrArg (omegaOp R A).symm (hx (omegaOp R A m))) }

end Dual

end MathlibExt.QuantumKoszul
