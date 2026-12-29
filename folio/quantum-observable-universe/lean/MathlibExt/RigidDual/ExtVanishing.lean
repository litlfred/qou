import MathlibExt.RigidDual.Enveloping
import MathlibExt.RigidDual.Frobenius
import Mathlib.Algebra.Homology.DerivedCategory.Ext.EnoughProjectives
import Mathlib.Algebra.Category.ModuleCat.Projective
import Mathlib.Algebra.Homology.ShortComplex.ModuleCat

/-!
# The higher Ext groups into the dual vanish

* `ext_omega_eq_zero`: `Extⁱ (M, Omega) = 0` over `A`, for `i > 0` and every left `A`-module `M` that is
  projective over `R`. Over a field `R` this is every `M`.
* `ext_env_eq_zero`: `Extⁱ (A, Omega ⊗ Omega) = 0` over `A ⊗ Aᵐᵒᵖ`, for `i > 0`, where `Omega ⊗ Omega` has the
  outer action. Together with `homOuter` and `exists_omegaRigid` this computes the derived `Hom` in the
  definition of a rigid dualizing complex: it is `Omega`, in degree `0`.

The proof is dimension shifting: `Hom (-, Omega)` over `A` is `Hom (-, R)` over `R` (`homOmega`), so it is exact
on the short exact sequences of `A`-modules that split over `R`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian

noncomputable section

namespace MathlibExt.RigidDual

universe u w

variable {R A : Type u} [CommRing R] [Ring A] [Algebra R A]

/-- A homomorphism to the dual extends from a submodule with a projective quotient over `R`. -/
theorem omega_extends_of_split {K F : Type*} [AddCommGroup K] [Module R K] [Module A K] [IsScalarTower R A K]
    [AddCommGroup F] [Module R F] [Module A F] [IsScalarTower R A F] (i : K →ₗ[A] F) (p : F →ₗ[R] K)
    (hp : ∀ x, p (i x) = x) (g : K →ₗ[A] Omega R A) : ∃ h : F →ₗ[A] Omega R A, h ∘ₗ i = g := by
  refine ⟨(homOmega R A F).symm (homOmega R A K g ∘ₗ p), LinearMap.ext fun x => Omega.ext fun b => ?_⟩
  rw [LinearMap.comp_apply, homOmega_symm_apply, LinearMap.comp_apply, ← map_smul, hp, homOmega_apply, map_smul,
    Omega.left_apply, one_mul]

/-- Finitely supported functions to a projective module are a projective module. -/
theorem finsupp_projective {P : Type*} [AddCommGroup P] [Module R P] [Module.Projective R P] (ι : Type*) :
    Module.Projective R (ι →₀ P) := by
  obtain ⟨s, hs⟩ := Module.projective_def'.1 ‹Module.Projective R P›
  exact Module.Projective.of_split (M := ι →₀ P →₀ R) (Finsupp.mapRange.linearMap s)
    (Finsupp.mapRange.linearMap (Finsupp.linearCombination R id)) (by
      rw [← Finsupp.mapRange.linearMap_comp, hs, Finsupp.mapRange.linearMap_id])

variable [HasExt.{w} (ModuleCat.{u} A)]

/-- **The higher Ext groups into the dual vanish** on every module that is projective over `R`. -/
theorem ext_omega_eq_zero [Module.Projective R A] (i : ℕ) : ∀ (M : Type u) [AddCommGroup M] [Module R M]
    [Module A M] [IsScalarTower R A M] [Module.Projective R M]
    (x : Ext (ModuleCat.of A M) (ModuleCat.of A (Omega R A)) (i + 1)), x = 0 := by
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    intro M _ _ _ _ _ x
    let π : (M →₀ A) →ₗ[A] M := Finsupp.linearCombination A id
    have hπ : Function.Surjective π := Finsupp.linearCombination_id_surjective A M
    let S : ShortComplex (ModuleCat.{u} A) := ShortComplex.mk
      (X₁ := ModuleCat.of A (LinearMap.ker π)) (X₂ := ModuleCat.of A (M →₀ A)) (X₃ := ModuleCat.of A M)
      (ModuleCat.ofHom (LinearMap.ker π).subtype) (ModuleCat.ofHom π) (ModuleCat.hom_ext (LinearMap.ext fun y => y.2))
    have hS : S.ShortExact :=
      { exact := (ShortComplex.moduleCat_exact_iff S).2 fun y hy => ⟨⟨y, hy⟩, rfl⟩
        mono_f := (ModuleCat.mono_iff_injective _).2 Subtype.val_injective
        epi_g := (ModuleCat.epi_iff_surjective _).2 hπ }
    haveI : Projective S.X₂ := ModuleCat.projective_of_free (Finsupp.basisSingleOne (R := A) (ι := M))
    obtain ⟨s, hs⟩ := Module.projective_lifting_property (π.restrictScalars R) LinearMap.id hπ
    have hs' : ∀ m, π (s m) = m := fun m => LinearMap.congr_fun hs m
    let p : (M →₀ A) →ₗ[R] LinearMap.ker π :=
      { toFun := fun y => ⟨y - s (π y), by rw [LinearMap.mem_ker, map_sub, hs', sub_self]⟩
        map_add' := fun y z => Subtype.ext (by
          change (y + z) - s (π (y + z)) = (y - s (π y)) + (z - s (π z))
          rw [map_add, map_add]; abel)
        map_smul' := fun r y => Subtype.ext (by
          change r • y - s (π.restrictScalars R (r • y)) = r • (y - s (π y))
          rw [map_smul, map_smul, smul_sub]; rfl) }
    have hp : ∀ x, p ((LinearMap.ker π).subtype x) = x := fun x => Subtype.ext (by
      change (x : M →₀ A) - s (π x) = x
      rw [LinearMap.mem_ker.1 x.2, map_zero, sub_zero])
    obtain ⟨x₁, rfl⟩ := Ext.contravariant_sequence_exact₃ hS _ x (Ext.eq_zero_of_projective _) (n₀ := i) (add_comm 1 i)
    obtain _ | i := i
    · obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 x₁
      obtain ⟨h, hh⟩ := omega_extends_of_split (LinearMap.ker π).subtype p hp φ.hom
      have : φ = S.f ≫ ModuleCat.ofHom h := ModuleCat.hom_ext hh.symm
      rw [this, ← Ext.mk₀_comp_mk₀]
      exact hS.extClass_comp_assoc _
    · haveI : Module.Projective R (M →₀ A) := finsupp_projective M
      haveI : Module.Projective R (LinearMap.ker π) := Module.Projective.of_split
        ((LinearMap.ker π).subtype.restrictScalars R) p (LinearMap.ext hp)
      rw [ih i (Nat.lt_succ_self i) (LinearMap.ker π) x₁, Ext.comp_zero]

omit [HasExt.{w} (ModuleCat.{u} A)] in
variable (R A) in
/-- **The higher Ext groups of `A` into `Omega ⊗ Omega` vanish** over the enveloping algebra, for the outer
action. -/
theorem ext_env_eq_zero [HasExt.{w} (ModuleCat.{u} (A ⊗[R] Aᵐᵒᵖ))] [Module.Finite R A] [Module.Projective R A]
    (i : ℕ) (x : Ext (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Env R A A))
      (ModuleCat.of (A ⊗[R] Aᵐᵒᵖ) (Outer R (Omega R A) A)) (i + 1)) : x = 0 := by
  obtain ⟨e, -⟩ := exists_outerOmega R A
  haveI : Module.Projective R Aᵐᵒᵖ := Module.Projective.of_equiv (opLinearEquiv R (M := A))
  haveI : Module.Projective R (Env R A A) := inferInstanceAs (Module.Projective R A)
  let u := ModuleCat.ofHom e.toLinearMap
  let v := ModuleCat.ofHom e.symm.toLinearMap
  have huv : u ≫ v = 𝟙 _ := ModuleCat.hom_ext (LinearMap.ext e.symm_apply_apply)
  have h : x.comp (Ext.mk₀ u) (add_zero _) = 0 := ext_omega_eq_zero (R := R) i (Env R A A) _
  have h2 := congrArg (fun y => y.comp (Ext.mk₀ v) (add_zero _)) h
  simp only [Ext.zero_comp] at h2
  rwa [Ext.comp_assoc_of_third_deg_zero, Ext.mk₀_comp_mk₀, huv, Ext.comp_mk₀_id] at h2

/-- **The higher Ext groups into a Frobenius algebra vanish** on every module that is projective over `R`. -/
theorem IsFrobenius.ext_eq_zero [Module.Finite R A] [Module.Projective R A] {lam : A →ₗ[R] R}
    (h : IsFrobenius lam) (i : ℕ) (M : Type u) [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M]
    [Module.Projective R M] (x : Ext (ModuleCat.of A M) (ModuleCat.of A A) (i + 1)) : x = 0 := by
  obtain ⟨ν, hν, -⟩ := h.existsUnique_nakayama
  obtain ⟨e, -, he⟩ := h.exists_twisted_iso hν
  let e' : A ≃ₗ[A] Omega R A :=
    { e with
      map_smul' := fun x a => by
        have := he x a 1
        rw [map_one, mul_one, op_one, one_smul] at this
        exact this }
  let u := ModuleCat.ofHom e'.toLinearMap
  let v := ModuleCat.ofHom e'.symm.toLinearMap
  have huv : u ≫ v = 𝟙 _ := ModuleCat.hom_ext (LinearMap.ext e'.symm_apply_apply)
  have h : x.comp (Ext.mk₀ u) (add_zero _) = 0 := ext_omega_eq_zero (R := R) i M _
  have h2 := congrArg (fun y => y.comp (Ext.mk₀ v) (add_zero _)) h
  simp only [Ext.zero_comp] at h2
  rwa [Ext.comp_assoc_of_third_deg_zero, Ext.mk₀_comp_mk₀, huv, Ext.comp_mk₀_id] at h2

end MathlibExt.RigidDual
