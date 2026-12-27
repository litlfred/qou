import QOU.MathlibExt.FunctionFieldGenus.KummerFormula
import QOU.MathlibExt.FunctionFieldGenus.CoordinateChange
import Mathlib.FieldTheory.KummerExtension
import Mathlib.FieldTheory.SeparableClosure

/-!
# The Kummer model `t⁵ x² (x - 1) = -(x + 1)`

`K` is a field with a primitive fifth root of unity in which `2 ≠ 0`. `IsBringModel K x t` says
that `F` is generated over `K` by `x`, transcendental over `K`, and `t` with
`t⁵ x² (x - 1) = -(x + 1)`.

* `IsBringModel.exists_functionField`: then `F` is finite separable over `K(x)`, `genus K F = 4`
  and `constDeg K F = 1`.
* `IsBringModel.exists_equiv`: any two such fields are isomorphic over `K`, matching `x` and `t`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Polynomial

namespace RiemannRoch

/-- A transcendental element `x` makes `F` an extension of `K(x)`. -/
theorem exists_coordinate {K F : Type*} [Field K] [Field F] [Algebra K F] {x : F}
    (hx : Transcendental K x) :
    ∃ (_ : Algebra K[X] F) (_ : Algebra (RatFunc K) F) (_ : IsScalarTower K[X] (RatFunc K) F)
      (_ : IsScalarTower K K[X] F) (_ : IsScalarTower K (RatFunc K) F),
      algebraMap K[X] F X = x := by
  letI i1 : Algebra K[X] F := (aeval x).toAlgebra
  haveI : FaithfulSMul K[X] F := (faithfulSMul_iff_algebraMap_injective _ _).2
    (transcendental_iff_injective.1 hx)
  letI i2 : Algebra (RatFunc K) F := RatFunc.liftAlgebra K F
  haveI i3 : IsScalarTower K[X] (RatFunc K) F := RatFunc.isScalarTower_liftAlgebra K F
  haveI i4 : IsScalarTower K K[X] F := IsScalarTower.of_algebraMap_eq fun c =>
    ((aeval x).commutes c).symm
  haveI i5 : IsScalarTower K (RatFunc K) F := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply K K[X] F, IsScalarTower.algebraMap_apply K[X] (RatFunc K) F,
      ← IsScalarTower.algebraMap_apply K K[X] (RatFunc K)]
  exact ⟨i1, i2, i3, i4, i5, aeval_X _⟩

/-- `F = K(x, t)` with `x` transcendental and `t⁵ x² (x - 1) = -(x + 1)`. -/
structure IsBringModel (K : Type*) {F : Type*} [Field K] [Field F] [Algebra K F] (x t : F) :
    Prop where
  trans : Transcendental K x
  rel : t ^ 5 * (x ^ 2 * (x - 1)) = -(x + 1)
  gen : IntermediateField.adjoin K {x, t} = ⊤

section data

variable (K : Type*) [Field K]

/-- The branch points at finite distance: `-1`, `0`, `1`. -/
noncomputable def bringPoly : Fin 3 → K[X] := ![X + C 1, X, X - C 1]

/-- Their exponents. -/
def bringExp : Fin 3 → ℤ := ![1, -2, -1]

theorem bringPoly_irreducible (j) : Irreducible (bringPoly K j) := by
  fin_cases j
  · exact irreducible_of_degree_eq_one (degree_X_add_C 1)
  · exact irreducible_X
  · exact irreducible_X_sub_C 1

theorem bringPoly_monic (j) : (bringPoly K j).Monic := by
  fin_cases j
  · exact monic_X_add_C 1
  · exact monic_X
  · exact monic_X_sub_C 1

theorem bringPoly_natDegree (j) : (bringPoly K j).natDegree = 1 := by
  fin_cases j
  · exact natDegree_X_add_C 1
  · exact natDegree_X
  · exact natDegree_X_sub_C 1

variable {K} in
theorem bringPoly_injective (h2 : (2 : K) ≠ 0) : Function.Injective (bringPoly K) := by
  have h : Function.Injective fun j => (bringPoly K j).coeff 0 := by
    have e : (fun j => (bringPoly K j).coeff 0) = ![(1 : K), 0, -1] := by
      funext j; fin_cases j <;> simp [bringPoly]
    rw [e]
    have h3 : (1 : K) ≠ -1 := fun h => h2 (by linear_combination h)
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  exact fun i j hij => h (congrArg (fun p => p.coeff 0) hij)

/-- `-(x + 1) x⁻² (x - 1)⁻¹`. -/
noncomputable def bringFun : RatFunc K := kummerFun (-1) (bringPoly K) bringExp

theorem bringFun_mul : bringFun K * (RatFunc.X ^ 2 * (RatFunc.X - 1)) = -(RatFunc.X + 1) := by
  have h1 : (RatFunc.X : RatFunc K) ≠ 0 := RatFunc.X_ne_zero
  have h2 : (RatFunc.X - 1 : RatFunc K) ≠ 0 := by
    have := algebraMap_ne_zero' (bringPoly_irreducible K) 2
    simpa [bringPoly] using this
  simp only [bringFun, kummerFun, Fin.prod_univ_three, bringPoly, bringExp, Matrix.cons_val_zero,
    Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, map_add, map_sub,
    RatFunc.algebraMap_X, map_one, map_neg, zpow_one]
  rw [zpow_neg, zpow_neg, zpow_one, zpow_ofNat]
  linear_combination (-(RatFunc.X + 1) * ((RatFunc.X - 1) * (RatFunc.X - 1)⁻¹)) *
      mul_inv_cancel₀ (pow_ne_zero 2 h1) - (RatFunc.X + 1) * mul_inv_cancel₀ h2

theorem intDegree_bringFun : (bringFun K).intDegree = -2 := by
  have hc : ((-1 : K)) ≠ 0 := neg_ne_zero.2 one_ne_zero
  rw [bringFun, kummerFun, RatFunc.intDegree_mul (by simpa using hc)
    (Finset.prod_ne_zero_iff.2 fun j _ => zpow_ne_zero _
      (algebraMap_ne_zero' (bringPoly_irreducible K) j)), RatFunc.intDegree_C,
    intDegree_prod_zpow (bringPoly_irreducible K)]
  simp [bringPoly_natDegree, bringExp, Fin.sum_univ_three]

theorem irreducible_bring : Irreducible (X ^ 5 - C (bringFun K)) := by
  have := X_pow_sub_C_irreducible_of_prime (K := RatFunc K) (p := 5) Nat.prime_five
    (a := bringFun K) fun b hb => by
      have hb0 : b ≠ 0 := by
        rintro rfl
        have := intDegree_bringFun K
        rw [← hb] at this
        simp [RatFunc.intDegree_zero] at this
      have h1 := intDegree_bringFun K
      rw [← hb, ← zpow_natCast, intDegree_zpow hb0] at h1
      push_cast at h1
      omega
  exact this

end data

section model

variable {K : Type*} [Field K] {F : Type*} [Field F] [Algebra K F]
  [Algebra K[X] F] [Algebra (RatFunc K) F] [IsScalarTower K[X] (RatFunc K) F]
  [IsScalarTower K K[X] F] [IsScalarTower K (RatFunc K) F]
  {t : F} (h : IsBringModel K (algebraMap K[X] F X) t)
include h

theorem model_pow : t ^ 5 = algebraMap (RatFunc K) F (bringFun K) := by
  have h0 := congrArg (algebraMap (RatFunc K) F) (bringFun_mul K)
  have hX : algebraMap (RatFunc K) F RatFunc.X = algebraMap K[X] F X := by
    rw [← RatFunc.algebraMap_X, ← IsScalarTower.algebraMap_apply]
  simp only [map_mul, map_pow, map_sub, map_neg, map_add, map_one, hX] at h0
  have h1 : algebraMap K[X] F X ^ 2 * (algebraMap K[X] F X - 1) ≠ 0 := by
    have h2 : (RatFunc.X ^ 2 * (RatFunc.X - 1) : RatFunc K) ≠ 0 := by
      refine mul_ne_zero (pow_ne_zero _ RatFunc.X_ne_zero) ?_
      have := algebraMap_ne_zero' (bringPoly_irreducible K) 2
      simpa [bringPoly] using this
    have h3 := (_root_.map_ne_zero (algebraMap (RatFunc K) F)).2 h2
    simpa only [map_mul, map_pow, map_sub, map_one, hX] using h3
  exact mul_right_cancel₀ h1 (h.rel.trans h0.symm)

theorem model_minpoly : minpoly (RatFunc K) t = X ^ 5 - C (bringFun K) :=
  (minpoly.eq_of_irreducible_of_monic (irreducible_bring K) (by simp [model_pow h])
    (monic_X_pow_sub_C _ (by norm_num))).symm

theorem model_isIntegral : IsIntegral (RatFunc K) t :=
  ⟨X ^ 5 - C (bringFun K), monic_X_pow_sub_C _ (by norm_num), by simp [model_pow h]⟩

theorem model_adjoin : IntermediateField.adjoin (RatFunc K) {t} = ⊤ := by
  have h1 : IntermediateField.adjoin K {algebraMap K[X] F X, t} ≤
      (IntermediateField.adjoin (RatFunc K) {t}).restrictScalars K := by
    rw [IntermediateField.adjoin_le_iff]
    rintro y (rfl | rfl)
    · rw [IsScalarTower.algebraMap_apply K[X] (RatFunc K) F]
      exact (IntermediateField.adjoin (RatFunc K) {t}).algebraMap_mem _
    · exact IntermediateField.mem_adjoin_simple_self (RatFunc K) y
  rw [h.gen] at h1
  rw [eq_top_iff]
  exact fun y _ => h1 IntermediateField.mem_top

theorem model_powerBasis : ∃ pb : PowerBasis (RatFunc K) F, pb.gen = t ∧ pb.dim = 5 := by
  let e : IntermediateField.adjoin (RatFunc K) {t} ≃ₐ[RatFunc K] F :=
    (IntermediateField.equivOfEq (model_adjoin h)).trans IntermediateField.topEquiv
  refine ⟨(IntermediateField.adjoin.powerBasis (model_isIntegral h)).map e, rfl, ?_⟩
  change (minpoly (RatFunc K) t).natDegree = 5
  rw [model_minpoly h, natDegree_X_pow_sub_C]

theorem model_finiteDimensional : FiniteDimensional (RatFunc K) F := by
  obtain ⟨pb, -, -⟩ := model_powerBasis h
  exact pb.finite

theorem model_isSeparable (h5 : (5 : K) ≠ 0) : Algebra.IsSeparable (RatFunc K) F := by
  have h5' : ((5 : ℕ) : RatFunc K) ≠ 0 := by
    have : ((5 : ℕ) : RatFunc K) = algebraMap K (RatFunc K) (5 : ℕ) :=
      (map_natCast (algebraMap K (RatFunc K)) 5).symm
    rw [this]; exact (_root_.map_ne_zero _).2 (by exact_mod_cast h5)
  have h1 : IsSeparable (RatFunc K) t := by
    rw [IsSeparable, model_minpoly h]
    refine separable_X_pow_sub_C _ h5' fun h0 => ?_
    have := intDegree_bringFun K
    rw [h0, RatFunc.intDegree_zero] at this
    omega
  have h2 := (IntermediateField.isSeparable_adjoin_simple_iff_isSeparable _ _).2 h1
  rw [model_adjoin h] at h2
  exact Algebra.IsSeparable.of_algHom (RatFunc K) _
    (IntermediateField.topEquiv (F := RatFunc K) (E := F)).symm.toAlgHom

theorem model_genus [FiniteDimensional (RatFunc K) F] [Algebra.IsSeparable (RatFunc K) F]
    {ζ : K} (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : K) ≠ 0) (h5 : (5 : K) ≠ 0) :
    genus K F = 4 ∧ constDeg K F = 1 := by
  obtain ⟨pb, hgen, hdim⟩ := model_powerBasis h
  have hf : pb.gen ^ 5 = algebraMap (RatFunc K) F (kummerFun (-1) (bringPoly K) bringExp) := by
    rw [hgen]; exact model_pow h
  have h5' : ((5 : ℕ) : K) ≠ 0 := by exact_mod_cast h5
  constructor
  · rw [genus_kummer hζ h5' (neg_ne_zero.2 one_ne_zero) (bringPoly_irreducible K)
      (bringPoly_monic K) (bringPoly_injective h2) pb hdim hf]
    simp only [bringPoly_natDegree]
    decide
  · rw [constDeg_kummer hζ h5' (neg_ne_zero.2 one_ne_zero) (bringPoly_irreducible K)
      (bringPoly_monic K) (bringPoly_injective h2) pb hdim hf]
    simp only [bringPoly_natDegree]
    decide

end model

section main

variable {K : Type*} [Field K]

/-- **The Kummer model is a function field of genus 4** with field of constants `K`. -/
theorem IsBringModel.exists_functionField {F : Type*} [Field F] [Algebra K F] {x t : F}
    (h : IsBringModel K x t) {ζ : K} (hζ : IsPrimitiveRoot ζ 5) (h2 : (2 : K) ≠ 0)
    (h5 : (5 : K) ≠ 0) :
    ∃ (_ : Algebra K[X] F) (_ : Algebra (RatFunc K) F) (_ : IsScalarTower K[X] (RatFunc K) F)
      (_ : IsScalarTower K K[X] F) (_ : IsScalarTower K (RatFunc K) F)
      (_ : FiniteDimensional (RatFunc K) F) (_ : Algebra.IsSeparable (RatFunc K) F),
      algebraMap K[X] F X = x ∧ genus K F = 4 ∧ constDeg K F = 1 := by
  obtain ⟨i1, i2, i3, i4, i5, rfl⟩ := exists_coordinate h.trans
  haveI i6 := model_finiteDimensional h
  haveI i7 := model_isSeparable h h5
  exact ⟨i1, i2, i3, i4, i5, i6, i7, rfl, model_genus h hζ h2 h5⟩

/-- **The Kummer model is unique**: it is `K(x)[T] / (T⁵ + (x + 1) / (x² (x - 1)))`. -/
theorem IsBringModel.exists_equiv {F₁ F₂ : Type*} [Field F₁] [Algebra K F₁] [Field F₂]
    [Algebra K F₂] {x₁ t₁ : F₁} {x₂ t₂ : F₂} (h₁ : IsBringModel K x₁ t₁)
    (h₂ : IsBringModel K x₂ t₂) : ∃ ψ : F₁ ≃ₐ[K] F₂, ψ x₁ = x₂ ∧ ψ t₁ = t₂ := by
  obtain ⟨_, _, _, _, _, rfl⟩ := exists_coordinate h₁.trans
  obtain ⟨_, _, _, _, _, rfl⟩ := exists_coordinate h₂.trans
  obtain ⟨pb₁, hg₁, -⟩ := model_powerBasis h₁
  obtain ⟨pb₂, hg₂, -⟩ := model_powerBasis h₂
  let ψ := pb₁.equivOfMinpoly pb₂ (by rw [hg₁, hg₂, model_minpoly h₁, model_minpoly h₂])
  refine ⟨ψ.restrictScalars K, ?_, ?_⟩
  · change ψ (algebraMap K[X] F₁ X) = _
    rw [IsScalarTower.algebraMap_apply K[X] (RatFunc K) F₁, AlgEquiv.commutes,
      ← IsScalarTower.algebraMap_apply]
  · change ψ t₁ = t₂
    rw [← hg₁, ← hg₂]
    exact pb₁.equivOfMinpoly_gen _ _

end main

end RiemannRoch
