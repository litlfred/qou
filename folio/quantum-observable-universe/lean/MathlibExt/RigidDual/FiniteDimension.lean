import MathlibExt.QuantumKoszul.RigidComplex

set_option backward.isDefEq.respectTransparency false

/-!
# Injective dimension of the dual over a ring of finite global dimension

`L` is an algebra over a commutative ring `R`, projective as a module, and `W` is a left `L`-module such that
`Extⁱ (M, W) = 0` for `i ≥ c`, for every `M` that is projective over `R`. If `M` has projective dimension at most `m` over
`R`, then `Extⁱ (M, W) = 0` for `i ≥ c + m` (`ext_eq_zero_of_projectiveDimension`). So `W` has finite injective dimension
when `R` has finite global dimension (`injectiveDimension_of_groundDimension`).

`omega_isRigidDualizing_of_dimension`: over such a ring `R`, the dual of an algebra that is finite and projective is a rigid
dualizing complex in degree `0`.
-/

set_option autoImplicit false

open TensorProduct MulOpposite CategoryTheory Abelian MathlibExt.QuantumKoszul

noncomputable section

namespace MathlibExt.RigidDual

universe u w w₁ w₂

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L]

theorem ext_eq_zero_of_projectiveDimension [HasExt.{w} (ModuleCat.{u} L)] [Module.Projective R L]
    (W : ModuleCat.{u} L) (c : ℕ)
    (hW : ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module L M] [IsScalarTower R L M] [Module.Projective R M] (i : ℕ)
      (x : Ext (ModuleCat.of L M) W (i + (c + 1))), x = 0) (m : ℕ) :
    ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module L M] [IsScalarTower R L M],
      HasProjectiveDimensionLT (ModuleCat.of R M) (m + 1) → ∀ (i : ℕ) (x : Ext (ModuleCat.of L M) W (i + m + (c + 1))),
        x = 0 := by
  induction m with
  | zero =>
    intro M _ _ _ _ hM i x
    haveI : Projective (ModuleCat.of R M) := projective_iff_hasProjectiveDimensionLT_one.2 hM
    haveI : Module.Projective R M := (IsProjective.iff_projective M).2 this
    exact hW M i x
  | succ m ih =>
    intro M _ _ _ _ hM i x
    let π : (M →₀ L) →ₗ[L] M := Finsupp.linearCombination L id
    have hπ : Function.Surjective π := Finsupp.linearCombination_id_surjective L M
    let S : ShortComplex (ModuleCat.{u} L) := ShortComplex.mk (X₁ := ModuleCat.of L (LinearMap.ker π))
      (X₂ := ModuleCat.of L (M →₀ L)) (X₃ := ModuleCat.of L M) (ModuleCat.ofHom (LinearMap.ker π).subtype)
      (ModuleCat.ofHom π) (ModuleCat.hom_ext (LinearMap.ext fun y : LinearMap.ker π => y.2))
    have hS : S.ShortExact :=
      { exact := (ShortComplex.moduleCat_exact_iff S).2 fun y hy => ⟨⟨y, hy⟩, rfl⟩
        mono_f := (ModuleCat.mono_iff_injective _).2 Subtype.val_injective
        epi_g := (ModuleCat.epi_iff_surjective _).2 hπ }
    let S' : ShortComplex (ModuleCat.{u} R) :=
      ShortComplex.mk (X₁ := ModuleCat.of R (LinearMap.ker π)) (X₂ := ModuleCat.of R (M →₀ L)) (X₃ := ModuleCat.of R M)
        (ModuleCat.ofHom ((LinearMap.ker π).subtype.restrictScalars R))
        (ModuleCat.ofHom (π.restrictScalars R)) (ModuleCat.hom_ext (LinearMap.ext fun y : LinearMap.ker π => y.2))
    have hS' : S'.ShortExact :=
      { exact := (ShortComplex.moduleCat_exact_iff S').2 fun y hy => ⟨⟨y, hy⟩, rfl⟩
        mono_f := (ModuleCat.mono_iff_injective _).2 Subtype.val_injective
        epi_g := (ModuleCat.epi_iff_surjective _).2 hπ }
    haveI : Projective S.X₂ := ModuleCat.projective_of_free (Finsupp.basisSingleOne (R := L) (ι := M))
    haveI : Module.Projective R (M →₀ L) := finsupp_projective M
    haveI : Projective S'.X₂ := (IsProjective.iff_projective (M →₀ L)).1 inferInstance
    have hK : HasProjectiveDimensionLT S'.X₁ (m + 1) :=
      hS'.hasProjectiveDimensionLT_X₁ (m + 1) (hasProjectiveDimensionLT_of_ge _ 1 _ (by omega)) hM
    obtain ⟨x₁, rfl⟩ := Ext.contravariant_sequence_exact₃ hS _ x (Ext.eq_zero_of_projective _) (n₀ := i + m + (c + 1))
      (by omega)
    rw [ih (LinearMap.ker π) hK i x₁, Ext.comp_zero]

/-- Over a ring of finite global dimension the injective dimension is finite. -/
theorem injectiveDimension_of_groundDimension [Module.Projective R L] (W : ModuleCat.{u} L) (c : ℕ)
    (hW : letI := HasExt.standard (ModuleCat.{u} L)
      ∀ (M : Type u) [AddCommGroup M] [Module R M] [Module L M] [IsScalarTower R L M] [Module.Projective R M] (i : ℕ)
        (x : Ext (ModuleCat.of L M) W (i + (c + 1))), x = 0)
    (hR : ∃ n, ∀ Y : ModuleCat.{u} R, HasProjectiveDimensionLT Y n) : ∃ n, HasInjectiveDimensionLT W n := by
  obtain ⟨n, hn⟩ := hR
  letI := HasExt.standard (ModuleCat.{u} L)
  refine ⟨n + (c + 1), HasInjectiveDimensionLT.mk (X := W) (n := n + (c + 1)) fun i hi Y e => ?_⟩
  obtain ⟨i, rfl⟩ : ∃ j, i = j + n + (c + 1) := ⟨i - (n + (c + 1)), by omega⟩
  letI : Module R Y := Module.compHom Y (algebraMap R L)
  haveI : IsScalarTower R L Y := ⟨fun r b m => by
    rw [Algebra.smul_def, mul_smul]; rfl⟩
  haveI := hn (ModuleCat.of R Y)
  exact ext_eq_zero_of_projectiveDimension (R := R) W c hW n Y (hasProjectiveDimensionLT_of_ge _ n _ (by omega)) i e

/-- Finite injective dimension passes to an isomorphic module. -/
theorem injectiveDimension_of_iso {S : Type u} [Ring S] {W W' : ModuleCat.{u} S} (e : W ≅ W')
    (h : ∃ n, HasInjectiveDimensionLT W n) : ∃ n, HasInjectiveDimensionLT W' n := by
  obtain ⟨n, hn⟩ := h
  exact ⟨n, hasInjectiveDimensionLT_of_iso e n⟩

section Right

variable [Module.Finite R L] [Module.Projective R L]

/-- Left multiplication is a bijection from `L` to the endomorphisms of the right module `Omega R L`. -/
theorem omega_dual_right (f : Omega R L →ₗ[Lᵐᵒᵖ] Omega R L) : ∃! x : L, ∀ m, f m = x • m := by
  haveI : Module.Finite R Lᵐᵒᵖ := Module.Finite.equiv (opLinearEquiv R (M := L))
  haveI : Module.Projective R Lᵐᵒᵖ := Module.Projective.of_equiv (opLinearEquiv R (M := L))
  obtain ⟨c, hc, hu⟩ := (omega_isDualizing (R := R) (A := Lᵐᵒᵖ)).balanced
    ((omegaOp R L).symm.toLinearMap ∘ₗ f ∘ₗ (omegaOp R L).toLinearMap)
  refine ⟨c.unop, fun m => ?_, fun x hx => ?_⟩
  · exact congrArg (omegaOp R L) (hc ((omegaOp R L).symm m))
  · exact congrArg unop (hu (op x) fun m => congrArg (omegaOp R L).symm (hx (omegaOp R L m)))

/-- The dual has no higher self-extensions as a left module. -/
theorem omega_dual_left_vanish [HasExt.{w} (ModuleCat.{u} L)] (i : ℕ)
    (x : Ext (ModuleCat.of L (Omega R L)) (ModuleCat.of L (Omega R L)) (i + 1)) : x = 0 := by
  haveI : Module.Projective R (Omega R L) := inferInstanceAs (Module.Projective R (Module.Dual R L))
  exact ext_omega_eq_zero (R := R) i (Omega R L) x

/-- The dual has no higher self-extensions as a right module. -/
theorem omega_dual_right_vanish [HasExt.{w} (ModuleCat.{u} Lᵐᵒᵖ)] (i : ℕ)
    (x : Ext (ModuleCat.of Lᵐᵒᵖ (Omega R L)) (ModuleCat.of Lᵐᵒᵖ (Omega R L)) (i + 1)) : x = 0 := by
  haveI : Module.Projective R Lᵐᵒᵖ := Module.Projective.of_equiv (opLinearEquiv R (M := L))
  haveI : Module.Projective R (Omega R L) := inferInstanceAs (Module.Projective R (Module.Dual R L))
  let v := ModuleCat.ofHom (omegaOp R L).symm.toLinearMap
  let u := ModuleCat.ofHom (omegaOp R L).toLinearMap
  have h : x.comp (Ext.mk₀ v) (add_zero _) = 0 := ext_omega_eq_zero (R := R) i (Omega R L) _
  have h2 := congrArg (fun y => y.comp (Ext.mk₀ u) (add_zero _)) h
  have hvu : v ≫ u = 𝟙 _ := ModuleCat.hom_ext (LinearMap.ext (omegaOp R L).apply_symm_apply)
  simp only [Ext.zero_comp] at h2
  rwa [Ext.comp_assoc_of_third_deg_zero, Ext.mk₀_comp_mk₀, hvu, Ext.comp_mk₀_id] at h2

/-- **The dual of a finite projective algebra over a commutative ring of finite global dimension is a rigid dualizing
complex**, in degree `0`. -/
theorem omega_isRigidDualizing_of_dimension (hR : ∃ n, ∀ Y : ModuleCat.{u} R, HasProjectiveDimensionLT Y n)
    [HasExt.{w} (ModuleCat.{u} (L ⊗[R] Lᵐᵒᵖ))] [HasExt.{w₁} (ModuleCat.{u} L)] [HasExt.{w₂} (ModuleCat.{u} Lᵐᵒᵖ)] :
    IsRigidDualizing R L (Omega R L) 0 := by
  haveI : Module.Projective R Lᵐᵒᵖ := Module.Projective.of_equiv (opLinearEquiv R (M := L))
  obtain ⟨r, -⟩ := exists_omegaRigid (R := R) (A := L)
  letI i₁ := HasExt.standard (ModuleCat.{u} L)
  letI i₂ := HasExt.standard (ModuleCat.{u} Lᵐᵒᵖ)
  exact
  { injective_left := injectiveDimension_of_groundDimension (R := R) _ 0
      (fun M _ _ _ _ _ i x => ext_omega_eq_zero (R := R) i M x) hR
    injective_right := injectiveDimension_of_iso (omegaOp R L).toModuleIso
      (injectiveDimension_of_groundDimension (R := R) (ModuleCat.of Lᵐᵒᵖ (Omega R Lᵐᵒᵖ)) 0
        (fun M _ _ _ _ _ i x => ext_omega_eq_zero (R := R) i M x) hR)
    rigid_vanish := fun i hi => by
      obtain ⟨i, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      exact ext_env_eq_zero R L i
    rigid := rigid_zero r
    dual_left_vanish := omega_dual_left_vanish
    dual_left := omega_isDualizing.balanced
    dual_right_vanish := omega_dual_right_vanish
    dual_right := omega_dual_right }

end Right

end MathlibExt.RigidDual
