import MathlibExt.RigidDual.FiniteDimension
import MathlibExt.RigidDual.InducedExt

/-!
# When the dual of a finite projective algebra is a rigid dualizing complex

`L` is an algebra over a commutative ring `R`, finite and projective as a module, and `Omega R L` is its dual.

* `ext_omega_eq_zero_of_ground`: `Extⁱ (M, Omega)` over `L` vanishes if it does over `R`, for `i > 0` and any `M`.
* `omega_isRigidDualizing_iff`: the dual is a rigid dualizing complex, in degree `0`, if and only if it has finite
  injective dimension as an `R`-module.
* `injectiveDimension_omega`: this holds if `R` has finite injective dimension over itself.
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian MathlibExt.QuantumKoszul

noncomputable section

namespace MathlibExt.RigidDual

universe u w w' w₁ w₂

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L]

/-- A homomorphism over `L` to the dual extends if it extends as a homomorphism over `R`: the extension is
`x ↦ (b ↦ h (b x) (1))`. -/
theorem omega_extends_of_ground {K F : Type*} [AddCommGroup K] [Module R K] [Module L K] [IsScalarTower R L K]
    [AddCommGroup F] [Module R F] [Module L F] [IsScalarTower R L F] (i : K →ₗ[L] F) (g : K →ₗ[L] Omega R L)
    (h : F →ₗ[R] Omega R L) (hg : ∀ x, h (i x) = g x) : ∃ f : F →ₗ[L] Omega R L, f ∘ₗ i = g := by
  refine ⟨(homOmega R L F).symm ((show Omega R L →ₗ[R] R from LinearMap.applyₗ (1 : L)) ∘ₗ h),
    LinearMap.ext fun x => Omega.ext fun b => ?_⟩
  rw [LinearMap.comp_apply, homOmega_symm_apply]
  change h (b • i x) 1 = g x b
  rw [← map_smul, hg, map_smul, Omega.left_apply, one_mul]

section Step

variable [HasExt.{w} (ModuleCat.{u} L)] [HasExt.{w'} (ModuleCat.{u} R)] {K F M : Type u}
  [AddCommGroup K] [Module R K] [Module L K] [IsScalarTower R L K]
  [AddCommGroup F] [Module R F] [Module L F] [IsScalarTower R L F]
  [AddCommGroup M] [Module R M] [Module L M] [IsScalarTower R L M]
  [Module.Projective R F] [Module.Projective L F]

/-- The first step: `Ext¹ (M, Omega)` over `L` vanishes if it vanishes over `R`. -/
theorem ext_omega_one (i : K →ₗ[L] F) (π : F →ₗ[L] M) (h : Function.Exact i π) (hi : Function.Injective i)
    (hπ : Function.Surjective π) (H : ∀ x : Ext (ModuleCat.of R M) (ModuleCat.of R (Omega R L)) 1, x = 0) :
    ∀ x : Ext (ModuleCat.of L M) (ModuleCat.of L (Omega R L)) 1, x = 0 := by
  refine (ext_one_eq_zero_iff (i := i) h hi hπ).2 fun g => ?_
  obtain ⟨f, hf⟩ := (ext_one_eq_zero_iff (i := i.restrictScalars R) (π := π.restrictScalars R) h hi hπ).1 H
    (g.restrictScalars R)
  exact omega_extends_of_ground i g f (LinearMap.congr_fun hf)

/-- The later steps: from the submodule `K` in degree `n + 1` to the quotient `M` in degree `n + 2`. -/
theorem ext_omega_step (n : ℕ) (i : K →ₗ[L] F) (π : F →ₗ[L] M) (h : Function.Exact i π)
    (hi : Function.Injective i) (hπ : Function.Surjective π)
    (ih : (∀ x : Ext (ModuleCat.of R K) (ModuleCat.of R (Omega R L)) (n + 1), x = 0) →
      ∀ x : Ext (ModuleCat.of L K) (ModuleCat.of L (Omega R L)) (n + 1), x = 0)
    (H : ∀ x : Ext (ModuleCat.of R M) (ModuleCat.of R (Omega R L)) (n + 1 + 1), x = 0) :
    ∀ x : Ext (ModuleCat.of L M) (ModuleCat.of L (Omega R L)) (n + 1 + 1), x = 0 := by
  have t := shortExact_of_exact i π h hi hπ
  have s := shortExact_of_exact (i.restrictScalars R) (π.restrictScalars R) h hi hπ
  haveI := projective_seq_X₂ i π h.apply_apply_eq_zero
  haveI := projective_seq_X₂ (i.restrictScalars R) (π.restrictScalars R) h.apply_apply_eq_zero
  exact ext_quotient_eq_zero t (ih (ext_sub_eq_zero s (fun x => x.eq_zero_of_projective) H))
    fun x => x.eq_zero_of_projective

end Step

/-- **`Extⁱ (M, Omega)` over `L` vanishes if it vanishes over `R`**, for `i > 0`. -/
theorem ext_omega_eq_zero_of_ground [Module.Projective R L] [HasExt.{w} (ModuleCat.{u} L)]
    [HasExt.{w'} (ModuleCat.{u} R)] (i : ℕ) : ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module L M]
      [IsScalarTower R L M], (∀ x : Ext (ModuleCat.of R M) (ModuleCat.of R (Omega R L)) (i + 1), x = 0) →
        ∀ x : Ext (ModuleCat.of L M) (ModuleCat.of L (Omega R L)) (i + 1), x = 0 := by
  induction i with
  | zero =>
    intro M _ _ _ _ H
    haveI : Module.Projective R (M →₀ L) := finsupp_projective M
    exact ext_omega_one (K := LinearMap.ker (Finsupp.linearCombination L (id : M → M))) (F := M →₀ L)
      (LinearMap.ker _).subtype (Finsupp.linearCombination L id) (LinearMap.exact_subtype_ker_map _)
      (LinearMap.ker _).subtype_injective (Finsupp.linearCombination_id_surjective L M) H
  | succ i ih =>
    intro M _ _ _ _ H
    haveI : Module.Projective R (M →₀ L) := finsupp_projective M
    exact ext_omega_step i (K := LinearMap.ker (Finsupp.linearCombination L (id : M → M))) (F := M →₀ L)
      (LinearMap.ker _).subtype (Finsupp.linearCombination L id) (LinearMap.exact_subtype_ker_map _)
      (LinearMap.ker _).subtype_injective (Finsupp.linearCombination_id_surjective L M) (ih _) H

/-- **The dual has finite injective dimension over `L` if and only if it does over `R`.** -/
theorem injectiveDimension_omega_iff [Module.Projective R L] :
    (∃ n, HasInjectiveDimensionLT (ModuleCat.of L (Omega R L)) n) ↔
      ∃ n, HasInjectiveDimensionLT (ModuleCat.of R (Omega R L)) n := by
  refine ⟨injectiveDimension_ground (Omega R L), fun h => ?_⟩
  obtain ⟨n, hn⟩ := h
  letI := HasExt.standard (ModuleCat.{u} L)
  letI := HasExt.standard (ModuleCat.{u} R)
  refine ⟨n + 1, HasInjectiveDimensionLT.mk (X := ModuleCat.of L (Omega R L)) (n := n + 1) fun i hi Y e => ?_⟩
  obtain ⟨i, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  letI : Module R Y := Module.compHom Y (algebraMap R L)
  haveI : IsScalarTower R L Y := ⟨fun r b m => by rw [Algebra.smul_def, mul_smul]; rfl⟩
  exact ext_omega_eq_zero_of_ground i Y (fun x => x.eq_zero_of_hasInjectiveDimensionLT n (by omega)) e

/-- The dual has finite injective dimension over `R` if `R` does. -/
theorem injectiveDimension_omega [Module.Finite R L] [Module.Projective R L]
    (h : ∃ n, HasInjectiveDimensionLT (ModuleCat.of R R) n) :
    ∃ n, HasInjectiveDimensionLT (ModuleCat.of R (Omega R L)) n := by
  obtain ⟨n, hn⟩ := h
  haveI : Module.Projective R (Omega R L) := inferInstanceAs (Module.Projective R (Module.Dual R L))
  haveI : Module.Finite R (Omega R L) := inferInstanceAs (Module.Finite R (Module.Dual R L))
  letI := HasExt.standard (ModuleCat.{u} R)
  obtain ⟨k, π, hπ⟩ := Module.Finite.exists_fin' R (Omega R L)
  obtain ⟨s, hs⟩ := Module.projective_lifting_property π LinearMap.id hπ
  refine ⟨n, HasInjectiveDimensionLT.mk (X := ModuleCat.of R (Omega R L)) (n := n) fun i hi Y e => ?_⟩
  have hid : 𝟙 (ModuleCat.of R (Omega R L)) =
      ∑ j : Fin k, ModuleCat.ofHom (LinearMap.proj (R := R) (φ := fun _ => R) j ∘ₗ s) ≫
        ModuleCat.ofHom (π ∘ₗ LinearMap.single R (fun _ => R) j) := by
    refine ModuleCat.hom_ext (LinearMap.ext fun f => ?_)
    rw [ModuleCat.hom_sum, LinearMap.sum_apply]
    change f = ∑ j, π (Pi.single j (s f j))
    rw [← map_sum, Finset.univ_sum_single]
    exact (LinearMap.congr_fun hs f).symm
  rw [← Ext.comp_mk₀_id e, hid, Ext.mk₀_sum, Ext.comp_sum]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [← Ext.mk₀_comp_mk₀, ← Ext.comp_assoc_of_third_deg_zero,
    (e.comp (Ext.mk₀ _) (add_zero i)).eq_zero_of_hasInjectiveDimensionLT n hi, Ext.zero_comp]

variable [Module.Finite R L] [Module.Projective R L] [HasExt.{w} (ModuleCat.{u} (L ⊗[R] Lᵐᵒᵖ))]
  [HasExt.{w₁} (ModuleCat.{u} L)] [HasExt.{w₂} (ModuleCat.{u} Lᵐᵒᵖ)]

/-- **The dual of a finite projective algebra is a rigid dualizing complex if and only if it has finite injective
dimension over the ground ring.** -/
theorem omega_isRigidDualizing_iff :
    IsRigidDualizing R L (Omega R L) 0 ↔ ∃ n, HasInjectiveDimensionLT (ModuleCat.of R (Omega R L)) n := by
  refine ⟨fun h => injectiveDimension_omega_iff.1 h.injective_left, fun h => ?_⟩
  haveI : Module.Projective R Lᵐᵒᵖ := Module.Projective.of_equiv (opLinearEquiv R (M := L))
  obtain ⟨r, -⟩ := exists_omegaRigid (R := R) (A := L)
  let e : Omega R Lᵐᵒᵖ ≃ₗ[R] Omega R L :=
    { omegaOp R L with map_smul' := fun _ _ => rfl }
  exact
  { injective_left := injectiveDimension_omega_iff.2 h
    injective_right := injectiveDimension_of_iso (omegaOp R L).toModuleIso
      (injectiveDimension_omega_iff.2 (injectiveDimension_of_iso e.symm.toModuleIso h))
    rigid_vanish := fun i hi => by
      obtain ⟨i, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      exact ext_env_eq_zero R L i
    rigid := rigid_zero r
    dual_left_vanish := omega_dual_left_vanish
    dual_left := omega_isDualizing.balanced
    dual_right_vanish := omega_dual_right_vanish
    dual_right := omega_dual_right }

end MathlibExt.RigidDual
