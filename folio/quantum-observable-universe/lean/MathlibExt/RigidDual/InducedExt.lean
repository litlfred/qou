import Mathlib.CategoryTheory.Abelian.Injective.Dimension
import Mathlib.RingTheory.Flat.Basic
import MathlibExt.QuantumKoszul.ExtGroups
import MathlibExt.RigidDual.ExtVanishing

set_option backward.isDefEq.respectTransparency false

/-!
# Ext groups of an induced module

`L` is a flat algebra over a commutative ring `R` and `W` is a left `L`-module. For an `R`-module `M`, the group
`Extⁱ (L ⊗ M, W)` over `L` vanishes if and only if `Extⁱ (M, W)` over `R` does, for `i > 0` (`ext_induced_eq_zero_iff`).
So a finite injective dimension over `L` gives one over `R` (`injectiveDimension_ground`).

The proof is dimension shifting along a free cover of `M`: a homomorphism `L ⊗ K → W` over `L` is a homomorphism `K → W`
over `R`.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory Abelian MathlibExt.QuantumKoszul

noncomputable section

namespace MathlibExt.RigidDual

universe u w w'

section Sequence

variable {S : Type u} [Ring S]

/-- An exact sequence of an injective and a surjective map is a short exact sequence of modules. -/
theorem shortExact_of_exact {K F M : Type u} [AddCommGroup K] [Module S K] [AddCommGroup F] [Module S F]
    [AddCommGroup M] [Module S M] (i : K →ₗ[S] F) (π : F →ₗ[S] M) (h : Function.Exact i π)
    (hi : Function.Injective i) (hπ : Function.Surjective π) : (seq i π h.apply_apply_eq_zero).ShortExact :=
  seq_shortExact i π _ hi hπ fun y => (h y).1

theorem projective_seq_X₂ {K F M : Type u} [AddCommGroup K] [Module S K] [AddCommGroup F] [Module S F]
    [AddCommGroup M] [Module S M] (i : K →ₗ[S] F) (π : F →ₗ[S] M) (h : ∀ x, π (i x) = 0) [Module.Projective S F] :
    Projective (seq i π h).X₂ :=
  (IsProjective.iff_projective F).1 inferInstance

/-- The kernel of a surjective map gives a short exact sequence. -/
theorem shortExact_ker {F M : Type u} [AddCommGroup F] [Module S F] [AddCommGroup M] [Module S M] (π : F →ₗ[S] M)
    (hπ : Function.Surjective π) : (seq (LinearMap.ker π).subtype π fun x => x.2).ShortExact :=
  seq_shortExact _ π _ (LinearMap.ker π).injective_subtype hπ fun y hy => ⟨⟨y, hy⟩, rfl⟩

variable [HasExt.{w} (ModuleCat.{u} S)]

/-- `Extⁱ⁺¹` of the quotient vanishes if `Extⁱ` of the submodule and `Extⁱ⁺¹` of the middle term do. -/
theorem ext_quotient_eq_zero {T : ShortComplex (ModuleCat.{u} S)} (hT : T.ShortExact) {W : ModuleCat.{u} S} {i : ℕ}
    (h₁ : ∀ x : Ext T.X₁ W i, x = 0) (h₂ : ∀ x : Ext T.X₂ W (i + 1), x = 0) (x : Ext T.X₃ W (i + 1)) : x = 0 := by
  obtain ⟨y, rfl⟩ := Ext.contravariant_sequence_exact₃ hT _ x (h₂ _) (n₀ := i) (add_comm 1 i)
  rw [h₁ y, Ext.comp_zero]

/-- `Extⁱ` of the submodule vanishes if `Extⁱ` of the middle term and `Extⁱ⁺¹` of the quotient do. -/
theorem ext_sub_eq_zero {T : ShortComplex (ModuleCat.{u} S)} (hT : T.ShortExact) {W : ModuleCat.{u} S} {i : ℕ}
    (h₂ : ∀ x : Ext T.X₂ W i, x = 0) (h₃ : ∀ x : Ext T.X₃ W (i + 1), x = 0) (x : Ext T.X₁ W i) : x = 0 := by
  obtain ⟨y, rfl⟩ := Ext.contravariant_sequence_exact₁ hT _ x (add_comm 1 i) (h₃ _)
  rw [h₂ y, Ext.comp_zero]

/-- With a projective middle term, `Ext¹` of the quotient vanishes if and only if homomorphisms extend. -/
theorem ext_one_eq_zero_iff {K F M W : Type u} [AddCommGroup K] [Module S K] [AddCommGroup F] [Module S F]
    [AddCommGroup M] [Module S M] [AddCommGroup W] [Module S W] {i : K →ₗ[S] F} {π : F →ₗ[S] M}
    (h : Function.Exact i π) (hi : Function.Injective i) (hπ : Function.Surjective π) [Module.Projective S F] :
    (∀ x : Ext (ModuleCat.of S M) (ModuleCat.of S W) 1, x = 0) ↔ ∀ g : K →ₗ[S] W, ∃ f : F →ₗ[S] W, f ∘ₗ i = g := by
  have hT := shortExact_of_exact i π h hi hπ
  haveI : Projective (seq i π h.apply_apply_eq_zero).X₂ := (IsProjective.iff_projective F).1 inferInstance
  constructor
  · intro H g
    obtain ⟨y, hy⟩ := Ext.contravariant_sequence_exact₁ hT (ModuleCat.of S W) (Ext.mk₀ (ModuleCat.ofHom g))
      (add_zero 1) (H _)
    obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 y
    rw [Ext.mk₀_comp_mk₀] at hy
    exact ⟨φ.hom, congrArg ModuleCat.Hom.hom ((Ext.mk₀_bijective _ _).1 hy)⟩
  · intro H x
    obtain ⟨y, rfl⟩ := Ext.contravariant_sequence_exact₃ hT _ x (Ext.eq_zero_of_projective _) (n₀ := 0) (add_comm 1 0)
    obtain ⟨φ, rfl⟩ := (Ext.mk₀_bijective _ _).2 y
    obtain ⟨f, hf⟩ := H φ.hom
    have : φ = (seq i π h.apply_apply_eq_zero).f ≫ ModuleCat.ofHom f := ModuleCat.hom_ext hf.symm
    rw [this]
    refine (congrArg (fun z => hT.extClass.comp z (add_zero 1)) (Ext.mk₀_comp_mk₀ _ _).symm).trans ?_
    exact hT.extClass_comp_assoc _

end Sequence

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L]

/-- `L ⊗ f` as a homomorphism over `L`. -/
def induce {K F : Type*} [AddCommGroup K] [Module R K] [AddCommGroup F] [Module R F] (f : K →ₗ[R] F) :
    L ⊗[R] K →ₗ[L] L ⊗[R] F := TensorProduct.AlgebraTensorModule.map LinearMap.id f

theorem induce_eq {K F : Type*} [AddCommGroup K] [Module R K] [AddCommGroup F] [Module R F] (f : K →ₗ[R] F)
    (v : L ⊗[R] K) : induce (L := L) f v = f.lTensor L v := rfl

theorem induce_exact {K F M : Type*} [AddCommGroup K] [Module R K] [AddCommGroup F] [Module R F] [AddCommGroup M]
    [Module R M] {i : K →ₗ[R] F} {π : F →ₗ[R] M} (h : Function.Exact i π) (hπ : Function.Surjective π) :
    Function.Exact (induce (L := L) i) (induce (L := L) π) := lTensor_exact L h hπ

theorem induce_injective [Module.Flat R L] {K F : Type*} [AddCommGroup K] [Module R K] [AddCommGroup F] [Module R F]
    {i : K →ₗ[R] F} (h : Function.Injective i) : Function.Injective (induce (L := L) i) :=
  Module.Flat.lTensor_preserves_injective_linearMap i h

theorem induce_surjective {F M : Type*} [AddCommGroup F] [Module R F] [AddCommGroup M] [Module R M]
    {π : F →ₗ[R] M} (h : Function.Surjective π) : Function.Surjective (induce (L := L) π) :=
  LinearMap.lTensor_surjective L h

/-- The homomorphism `y ⊗ m ↦ y f (m)`. -/
def fromInduced {K W : Type*} [AddCommGroup K] [Module R K] [AddCommGroup W] [Module R W] [Module L W]
    [IsScalarTower R L W] (f : K →ₗ[R] W) : L ⊗[R] K →ₗ[L] W :=
  TensorProduct.AlgebraTensorModule.lift
    { toFun := fun y => (Algebra.lsmul R R W y) ∘ₗ f
      map_add' := fun y z => by ext m; simp
      map_smul' := fun y z => by ext m; simp }

theorem fromInduced_tmul {K W : Type*} [AddCommGroup K] [Module R K] [AddCommGroup W] [Module R W] [Module L W]
    [IsScalarTower R L W] (f : K →ₗ[R] W) (y : L) (m : K) : fromInduced f (y ⊗ₜ[R] m) = y • f m := rfl

/-- Homomorphisms extend from `K` to `F` over `R` if and only if they extend from `L ⊗ K` to `L ⊗ F` over `L`. -/
theorem extend_induced_iff {K F W : Type*} [AddCommGroup K] [Module R K] [AddCommGroup F] [Module R F]
    [AddCommGroup W] [Module R W] [Module L W] [IsScalarTower R L W] (i : K →ₗ[R] F) :
    (∀ g : L ⊗[R] K →ₗ[L] W, ∃ f : L ⊗[R] F →ₗ[L] W, f ∘ₗ induce i = g) ↔
      ∀ g : K →ₗ[R] W, ∃ f : F →ₗ[R] W, f ∘ₗ i = g := by
  constructor
  · intro H g
    obtain ⟨f, hf⟩ := H (fromInduced g)
    refine ⟨f.restrictScalars R ∘ₗ TensorProduct.mk R L F 1, LinearMap.ext fun m => ?_⟩
    have := LinearMap.congr_fun hf ((1 : L) ⊗ₜ m)
    rw [fromInduced_tmul, one_smul] at this
    exact this
  · intro H g
    obtain ⟨f, hf⟩ := H (g.restrictScalars R ∘ₗ TensorProduct.mk R L K 1)
    refine ⟨fromInduced f, TensorProduct.AlgebraTensorModule.ext fun y m => ?_⟩
    have h : f (i m) = g ((1 : L) ⊗ₜ m) := LinearMap.congr_fun hf m
    change y • f (i m) = g (y ⊗ₜ m)
    rw [h, ← map_smul, smul_tmul', smul_eq_mul, mul_one]

/-- The induction step of `ext_induced_eq_zero_iff`, for any short exact sequence with a projective middle term. -/
theorem ext_induced_step [Module.Flat R L] [HasExt.{w} (ModuleCat.{u} L)] [HasExt.{w'} (ModuleCat.{u} R)]
    (W : Type u) [AddCommGroup W] [Module R W] [Module L W] (n : ℕ)
    {K F M : Type u} [AddCommGroup K] [Module R K] [AddCommGroup F] [Module R F] [AddCommGroup M] [Module R M]
    [Module.Projective R F] (i : K →ₗ[R] F) (π : F →ₗ[R] M) (h : Function.Exact i π) (hi : Function.Injective i)
    (hπ : Function.Surjective π)
    (ih : (∀ x : Ext (ModuleCat.of L (L ⊗[R] K)) (ModuleCat.of L W) (n + 1), x = 0) ↔
      ∀ x : Ext (ModuleCat.of R K) (ModuleCat.of R W) (n + 1), x = 0) :
    (∀ x : Ext (ModuleCat.of L (L ⊗[R] M)) (ModuleCat.of L W) (n + 1 + 1), x = 0) ↔
      ∀ x : Ext (ModuleCat.of R M) (ModuleCat.of R W) (n + 1 + 1), x = 0 := by
  have e := induce_exact (L := L) h hπ
  have s := shortExact_of_exact i π h hi hπ
  have t := shortExact_of_exact (induce (L := L) i) (induce (L := L) π) e (induce_injective hi) (induce_surjective hπ)
  haveI := projective_seq_X₂ i π h.apply_apply_eq_zero
  haveI := projective_seq_X₂ (induce (L := L) i) (induce (L := L) π) e.apply_apply_eq_zero
  constructor
  · intro H
    exact ext_quotient_eq_zero s (ih.1 (ext_sub_eq_zero t (fun x => x.eq_zero_of_projective) H))
      fun x => x.eq_zero_of_projective
  · intro H
    exact ext_quotient_eq_zero t (ih.2 (ext_sub_eq_zero s (fun x => x.eq_zero_of_projective) H))
      fun x => x.eq_zero_of_projective

/-- **`Extⁱ (L ⊗ M, W)` over `L` vanishes if and only if `Extⁱ (M, W)` over `R` does**, for `i > 0`. -/
theorem ext_induced_eq_zero_iff [Module.Flat R L] [HasExt.{w} (ModuleCat.{u} L)] [HasExt.{w'} (ModuleCat.{u} R)]
    (W : Type u) [AddCommGroup W] [Module R W] [Module L W] [IsScalarTower R L W] (i : ℕ) :
    ∀ (M : Type u) [AddCommGroup M] [Module R M],
      (∀ x : Ext (ModuleCat.of L (L ⊗[R] M)) (ModuleCat.of L W) (i + 1), x = 0) ↔
        ∀ x : Ext (ModuleCat.of R M) (ModuleCat.of R W) (i + 1), x = 0 := by
  induction i with
  | zero =>
    intro M _ _
    let π : (M →₀ R) →ₗ[R] M := Finsupp.linearCombination R id
    have hπ : Function.Surjective π := Finsupp.linearCombination_id_surjective R M
    have hi : Function.Injective (LinearMap.ker π).subtype := Subtype.val_injective
    have h : Function.Exact (LinearMap.ker π).subtype π := LinearMap.exact_subtype_ker_map π
    exact (ext_one_eq_zero_iff (induce_exact (L := L) h hπ) (induce_injective hi) (induce_surjective hπ)).trans
      ((extend_induced_iff (L := L) (K := LinearMap.ker π) (F := M →₀ R) (W := W) (LinearMap.ker π).subtype).trans (ext_one_eq_zero_iff (K := LinearMap.ker π) (F := M →₀ R) (M := M) (i := (LinearMap.ker π).subtype) (π := π) h hi hπ).symm)
  | succ i ih =>
    intro M _ _
    let π : (M →₀ R) →ₗ[R] M := Finsupp.linearCombination R id
    have hπ : Function.Surjective π := Finsupp.linearCombination_id_surjective R M
    have hi : Function.Injective (LinearMap.ker π).subtype := Subtype.val_injective
    have h : Function.Exact (LinearMap.ker π).subtype π := LinearMap.exact_subtype_ker_map π
    exact ext_induced_step W i (K := LinearMap.ker π) (F := M →₀ R) (LinearMap.ker π).subtype π h hi hπ (ih (LinearMap.ker π))

/-- **A finite injective dimension over `L` gives one over `R`.** -/
theorem injectiveDimension_ground [Module.Flat R L] (W : Type u) [AddCommGroup W] [Module R W] [Module L W]
    [IsScalarTower R L W] (h : ∃ n, HasInjectiveDimensionLT (ModuleCat.of L W) n) :
    ∃ n, HasInjectiveDimensionLT (ModuleCat.of R W) n := by
  obtain ⟨n, hn⟩ := h
  letI := HasExt.standard (ModuleCat.{u} L)
  letI := HasExt.standard (ModuleCat.{u} R)
  refine ⟨n + 1, HasInjectiveDimensionLT.mk (X := ModuleCat.of R W) (n := n + 1) fun i hi Y e => ?_⟩
  obtain ⟨i, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  exact (ext_induced_eq_zero_iff (L := L) W i Y).1 (fun x => x.eq_zero_of_hasInjectiveDimensionLT n (by omega)) e

/-- The vanishing of the `Ext` groups over `R` for a module of finite injective dimension. -/
theorem ext_ground_eq_zero {W : ModuleCat.{u} R} (h : ∃ n, HasInjectiveDimensionLT W n) [HasExt.{w'} (ModuleCat.{u} R)] :
    ∃ n, ∀ (M : ModuleCat.{u} R) (i : ℕ) (x : Ext M W (i + n + 1)), x = 0 := by
  obtain ⟨n, hn⟩ := h
  exact ⟨n, fun M i x => x.eq_zero_of_hasInjectiveDimensionLT n (by omega)⟩

end MathlibExt.RigidDual
