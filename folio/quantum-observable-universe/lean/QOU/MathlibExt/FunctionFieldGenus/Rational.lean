import QOU.MathlibExt.BringGenus.Coordinate
import Mathlib.FieldTheory.Galois.Basic

/-!
# Function fields of genus 0, and enlarging the field of constants

* `genus_subconstants`, `constDeg_subconstants`: if `k ⊆ K ⊆ F` with `K / k` algebraic, then
  `genus k F = [K : k] * genus K F` and `dim_k L(0) = [K : k] * dim_K L(0)`.
* `genus_rational`: `K(s)` has genus 0 and constants `K`, for every coordinate.
* `genus_of_rational`: hence `genus k F = 0` and `dim_k L(0) = [K : k]` for `F = K(s)`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial

namespace RiemannRoch

/-- If `K` is an algebraic extension of `k` inside the function field `F / k`, then `F` is a
function field over `K`, with the same `x`. -/
theorem exists_subconstants (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F]
    [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F]
    [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F]
    (K : Type*) [Field K] [Algebra k K] [Algebra.IsAlgebraic k K] [Algebra K F]
    [IsScalarTower k K F] :
    ∃ (_ : Algebra K[X] F) (_ : Algebra (RatFunc K) F) (_ : IsScalarTower K[X] (RatFunc K) F)
      (_ : IsScalarTower K K[X] F) (_ : IsScalarTower K (RatFunc K) F)
      (_ : FiniteDimensional (RatFunc K) F) (_ : Algebra.IsSeparable (RatFunc K) F),
      algebraMap K[X] F X = algebraMap k[X] F X ∧
      (IsGalois (RatFunc k) F → IsGalois (RatFunc K) F) := by
  letI i1 : Algebra K[X] F := (aeval (algebraMap k[X] F X)).toAlgebra
  have htr : Transcendental K (algebraMap k[X] F X) := by
    letI := Algebra.id F
    exact ConstExt.transcendental_x k F K F
  haveI : FaithfulSMul K[X] F := (faithfulSMul_iff_algebraMap_injective _ _).2
    (transcendental_iff_injective.1 htr)
  letI i2 : Algebra (RatFunc K) F := RatFunc.liftAlgebra K F
  haveI i3 : IsScalarTower K[X] (RatFunc K) F := RatFunc.isScalarTower_liftAlgebra K F
  haveI i4 : IsScalarTower K K[X] F := IsScalarTower.of_algebraMap_eq fun c =>
    ((aeval (algebraMap k[X] F X)).commutes c).symm
  haveI i5 : IsScalarTower K (RatFunc K) F := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply K K[X] F, IsScalarTower.algebraMap_apply K[X] (RatFunc K) F,
      ← IsScalarTower.algebraMap_apply K K[X] (RatFunc K)]
  have hX : algebraMap K[X] F X = algebraMap k[X] F X := aeval_X _
  letI i8 : Algebra (RatFunc k) (RatFunc K) := (ConstExt.mapConst k K).toAlgebra
  letI : SMul (RatFunc k) (RatFunc K) := i8.toSMul
  haveI : IsScalarTower (RatFunc k) (RatFunc K) F :=
    IsScalarTower.of_algebraMap_eq fun c => (algebraMap_mapConst' hX c).symm
  haveI i6 : FiniteDimensional (RatFunc K) F :=
    Module.Finite.of_restrictScalars_finite (RatFunc k) (RatFunc K) F
  haveI i7 : Algebra.IsSeparable (RatFunc K) F :=
    Algebra.isSeparable_tower_top_of_isSeparable (RatFunc k) (RatFunc K) F
  exact ⟨i1, i2, i3, i4, i5, i6, i7, hX, fun h =>
    haveI := h; IsGalois.tower_top_of_isGalois (RatFunc k) (RatFunc K) F⟩

section subconstants

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable {K : Type*} [Field K] [Algebra k K] [Algebra.IsAlgebraic k K]
  [Algebra K F] [IsScalarTower k K F]
  [Algebra K[X] F] [Algebra (RatFunc K) F] [IsScalarTower K[X] (RatFunc K) F]
  [IsScalarTower K K[X] F] [IsScalarTower K (RatFunc K) F]
  [FiniteDimensional (RatFunc K) F] [Algebra.IsSeparable (RatFunc K) F]
variable (hX : algebraMap K[X] F X = algebraMap k[X] F X)
include hX

theorem U₁_subconstants : (U₁ K F (0 : Divisor (chart₁ K F) (chart₂ K F))).restrictScalars k =
    U₁ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) := by
  ext f
  rw [Submodule.restrictScalars_mem, mem_U₁_zero, mem_U₁_zero]
  exact ⟨fun ⟨y, hy⟩ => ⟨(chartCongr₁ hX).symm y, hy⟩, fun ⟨y, hy⟩ => ⟨chartCongr₁ hX y, hy⟩⟩

theorem U₂_subconstants : (U₂ K F (0 : Divisor (chart₁ K F) (chart₂ K F))).restrictScalars k =
    U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) := by
  ext f
  rw [Submodule.restrictScalars_mem, mem_U₂_zero, mem_U₂_zero]
  exact ⟨fun ⟨y, hy⟩ => ⟨(chartCongr₂ hX).symm y, hy⟩, fun ⟨y, hy⟩ => ⟨chartCongr₂ hX y, hy⟩⟩

/-- **The genus over a smaller field of constants.** -/
theorem genus_subconstants : genus k F = Module.finrank k K * genus K F := by
  have e : Submodule.restrictScalars k (U₁ K F (0 : Divisor (chart₁ K F) (chart₂ K F)) ⊔
      U₂ K F (0 : Divisor (chart₁ K F) (chart₂ K F))) =
      U₁ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ⊔ U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) := by
    have h1 := SetLike.ext_iff.1 (U₁_subconstants (k := k) hX)
    have h2 := SetLike.ext_iff.1 (U₂_subconstants (k := k) hX)
    ext f
    simp only [Submodule.restrictScalars_mem, Submodule.mem_sup]
    constructor
    · rintro ⟨a, ha, b, hb, rfl⟩
      exact ⟨a, (h1 a).1 ha, b, (h2 b).1 hb, rfl⟩
    · rintro ⟨a, ha, b, hb, rfl⟩
      exact ⟨a, (h1 a).2 ha, b, (h2 b).2 hb, rfl⟩
  rw [genus, genus, Module.finrank_mul_finrank]
  exact ((Submodule.quotEquivOfEq _ _ e.symm).trans
    (Submodule.Quotient.restrictScalarsEquiv k _)).finrank_eq

theorem constDeg_subconstants : constDeg k F = Module.finrank k K * constDeg K F := by
  have e : (L K F (0 : Divisor (chart₁ K F) (chart₂ K F))).restrictScalars k =
      L k F (0 : Divisor (chart₁ k F) (chart₂ k F)) := by
    ext f
    have h1 := SetLike.ext_iff.1 (U₁_subconstants (k := k) hX) f
    have h2 := SetLike.ext_iff.1 (U₂_subconstants (k := k) hX) f
    exact and_congr h1 h2
  rw [constDeg, constDeg, Module.finrank_mul_finrank]
  exact (LinearEquiv.ofEq _ _ e.symm).finrank_eq

end subconstants

section rational

variable {K : Type*} [Field K] {F : Type*} [Field F] [Algebra K F]

/-- `F = K(s)` with `s` transcendental. -/
structure IsRational (K : Type*) {F : Type*} [Field K] [Field F] [Algebra K F] (s : F) : Prop where
  trans : Transcendental K s
  gen : IntermediateField.adjoin K {s} = ⊤

theorem IsRational.algebraMap_surjective [Algebra K[X] F] [Algebra (RatFunc K) F]
    [IsScalarTower K[X] (RatFunc K) F] [IsScalarTower K K[X] F] [IsScalarTower K (RatFunc K) F]
    (h : IsRational K (algebraMap K[X] F X)) : Function.Surjective (algebraMap (RatFunc K) F) := by
  intro f
  have hf : f ∈ IntermediateField.adjoin K {algebraMap K[X] F X} :=
    h.gen ▸ IntermediateField.mem_top
  induction hf using IntermediateField.adjoin_induction with
  | mem x hx =>
    rw [Set.mem_singleton_iff] at hx
    exact ⟨algebraMap K[X] (RatFunc K) X, by rw [hx, ← IsScalarTower.algebraMap_apply]⟩
  | algebraMap c => exact ⟨algebraMap K _ c, (IsScalarTower.algebraMap_apply _ _ _ _).symm⟩
  | add x y _ _ hx hy =>
    obtain ⟨a, rfl⟩ := hx; obtain ⟨b, rfl⟩ := hy; exact ⟨a + b, map_add _ _ _⟩
  | inv x _ hx => obtain ⟨a, rfl⟩ := hx; exact ⟨a⁻¹, map_inv₀ _ _⟩
  | mul x y _ _ hx hy =>
    obtain ⟨a, rfl⟩ := hx; obtain ⟨b, rfl⟩ := hy; exact ⟨a * b, map_mul _ _ _⟩

set_option synthInstance.maxHeartbeats 200000 in
/-- The genus and the constants when `[F : K(x)] = 1`. -/
theorem genus_of_surjective [Algebra K[X] F] [Algebra (RatFunc K) F]
    [IsScalarTower K[X] (RatFunc K) F] [IsScalarTower K K[X] F] [IsScalarTower K (RatFunc K) F]
    [FiniteDimensional (RatFunc K) F] [Algebra.IsSeparable (RatFunc K) F]
    (h : Function.Surjective (algebraMap (RatFunc K) F)) : genus K F = 0 ∧ constDeg K F = 1 := by
  let e : RatFunc K ≃ₗ[RatFunc K] F := LinearEquiv.ofBijective (Algebra.linearMap (RatFunc K) F)
    ⟨(algebraMap (RatFunc K) F).injective, h⟩
  let b : Module.Basis (Fin 1) (RatFunc K) F := (Module.Basis.singleton (Fin 1) (RatFunc K)).map e
  have hb : ∀ c : Fin 1 → RatFunc K, ∑ i, c i • b i = algebraMap (RatFunc K) F (c 0) := fun c => by
    rw [Fin.sum_univ_one, Module.Basis.map_apply, Module.Basis.singleton_apply, ← map_smul,
      smul_eq_mul, mul_one]; rfl
  have h₁ : ∀ c : Fin 1 → RatFunc K, IsIntegral K[X] (∑ i, c i • b i) ↔ ∀ i, c i ∈ polySub K :=
    fun c => by
      rw [hb, isIntegral_algebraMap_iff (algebraMap (RatFunc K) F).injective,
        IsIntegrallyClosed.isIntegral_iff, Fin.forall_fin_one]; rfl
  have h₂ : ∀ c : Fin 1 → RatFunc K, IsIntegral (RatFunc.inftyRing K) (∑ i, c i • b i) ↔
      ∀ i, c i ∈ degSub K ((fun _ => 0 : Fin 1 → ℤ) i) := fun c => by
    rw [hb, isIntegral_algebraMap_iff (algebraMap (RatFunc K) F).injective,
      IsIntegrallyClosed.isIntegral_iff, Fin.forall_fin_one]
    constructor
    · rintro ⟨a, ha⟩; exact Or.inr (ha ▸ a.2)
    · rintro (h0 | h0)
      · exact ⟨0, by rw [map_zero, h0]⟩
      · exact ⟨⟨c 0, h0⟩, rfl⟩
  exact ⟨by rw [genus_of_diagonal h₁ h₂]; rfl, by rw [constDeg_of_diagonal h₁ h₂]; rfl⟩

/-- **`K(s)` has genus 0 and constants `K`**, for every coordinate. -/
theorem genus_rational [Algebra K[X] F] [Algebra (RatFunc K) F]
    [IsScalarTower K[X] (RatFunc K) F] [IsScalarTower K K[X] F] [IsScalarTower K (RatFunc K) F]
    [FiniteDimensional (RatFunc K) F] [Algebra.IsSeparable (RatFunc K) F] {s : F}
    (h : IsRational K s) : genus K F = 0 ∧ constDeg K F = 1 := by
  have aux : ∀ (F' : Type _) [Field F'] [Algebra K F'] (s' : F') (_ : IsRational K s')
      (_ : F ≃ₐ[K] F'), genus K F = 0 ∧ constDeg K F = 1 := by
    intro F' _ _ s' h' e
    obtain ⟨_, _, _, _, _, rfl⟩ := exists_coordinate h'.trans
    have hs := h'.algebraMap_surjective
    haveI : FiniteDimensional (RatFunc K) F' :=
      Module.Finite.of_surjective (Algebra.linearMap (RatFunc K) F') hs
    haveI : Algebra.IsSeparable (RatFunc K) F' :=
      ⟨fun f => by obtain ⟨a, rfl⟩ := hs f; exact isSeparable_algebraMap _⟩
    obtain ⟨hg, hc⟩ := genus_of_surjective hs
    exact ⟨(genus_congr e).trans hg, (constDeg_congr e).trans hc⟩
  exact aux F s h AlgEquiv.refl

/-- **`F = K(s)` over a smaller field of constants.** -/
theorem genus_of_rational {k : Type*} [Field k] [Algebra k F] [Algebra k[X] F]
    [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
    [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F] [Algebra k K] [Algebra.IsAlgebraic k K]
    [IsScalarTower k K F] {s : F} (h : IsRational K s) :
    genus k F = 0 ∧ constDeg k F = Module.finrank k K := by
  obtain ⟨_, _, _, _, _, _, _, hX, -⟩ := exists_subconstants k F K
  obtain ⟨hg, hc⟩ := genus_rational h
  exact ⟨by rw [genus_subconstants (K := K) hX, hg, mul_zero],
    by rw [constDeg_subconstants (K := K) hX, hc, mul_one]⟩

end rational

end RiemannRoch
