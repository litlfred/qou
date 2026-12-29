import QOU.MathlibExt.RiemannRoch.Main
import QOU.MathlibExt.ConstantField.FunctionField
import QOU.MathlibExt.ConstantField.QuotientTensor
import Mathlib.RingTheory.Ideal.GoingUp
import Mathlib.Algebra.BigOperators.Field

/-!
# Constant field extensions keep the genus

`F` is a function field over `k`, `K / k` is separable algebraic, and `F' = K ⊗ F` is a field.
Each chart of `F'` is the integral closure in `F'` of the corresponding chart ring of `F`, so it
is `K ⊗` the chart of `F`. Hence `H¹(0)` of `F'` is `K ⊗ H¹(0)` of `F`, and the genera agree.
No assumption on the constant field of `F` is needed.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial RiemannRoch

namespace ConstExt

/-- Integrality over `P` implies integrality over `A` when the elements of `P` are integral
over `A`. No map between `A` and `P` is needed. -/
theorem isIntegral_of_forall {A P S : Type*} [CommRing A] [CommRing P] [CommRing S] [Algebra A S]
    [Algebra P S] (h : ∀ p : P, IsIntegral A (algebraMap P S p)) {y : S} (hy : IsIntegral P y) :
    IsIntegral A y := by
  let φ : P →+* integralClosure A S := (algebraMap P S).codRestrict (integralClosure A S) h
  obtain ⟨f, hf, h0⟩ := hy
  have : IsIntegral (integralClosure A S) y :=
    ⟨f.map φ, hf.map φ, by rw [eval₂_map]; exact h0⟩
  exact isIntegral_trans (A := integralClosure A S) y this

/-- An element of the maximal ideal of a local ring `A` lies in every maximal ideal of a ring
integral over `A`; so `1 + t s` is a unit there. -/
theorem isUnit_one_add_mul {A S : Type*} [CommRing A] [IsLocalRing A] [CommRing S] [Algebra A S]
    [Algebra.IsIntegral A S] {t : A} (ht : t ∈ IsLocalRing.maximalIdeal A) (s : S) :
    IsUnit (1 + algebraMap A S t * s) := by
  by_contra hu
  obtain ⟨M, hM, hmem⟩ := exists_max_ideal_of_mem_nonunits hu
  haveI := hM
  have h1 : (M.comap (algebraMap A S)).IsMaximal := Ideal.isMaximal_under_of_isIntegral_of_isMaximal (R := A) M
  have h2 : algebraMap A S t ∈ M := by
    rw [← Ideal.mem_comap, IsLocalRing.eq_maximalIdeal h1]; exact ht
  have h3 : (1 : S) ∈ M := by
    have := M.sub_mem hmem (M.mul_mem_right s h2)
    simpa using this
  exact hM.ne_top ((Ideal.eq_top_iff_one M).2 h3)

section infty

variable {k K : Type*} [Field k] [Field K] [Algebra k K] [Algebra.IsAlgebraic k K]
  {S : Type*} [Field S] [Algebra k S] [Algebra K S] [IsScalarTower k K S]
  [Algebra (RatFunc K) S] [IsScalarTower K (RatFunc K) S]
  [Algebra (RatFunc.inftyRing k) S] [IsScalarTower k (RatFunc.inftyRing k) S]

theorem isIntegral_const (c : K) : IsIntegral (RatFunc.inftyRing k) (algebraMap K S c) := by
  have : IsIntegral k (algebraMap K S c) :=
    (Algebra.IsIntegral.isIntegral (R := k) c).map (IsScalarTower.toAlgHom k K S)
  exact this.tower_top

variable (ht : algebraMap (RatFunc.inftyRing k) S RatFunc.inftyUnif =
  algebraMap (RatFunc K) S (RatFunc.X)⁻¹)
include ht

theorem inftyUnif_mem_maximalIdeal :
    RatFunc.inftyUnif ∈ IsLocalRing.maximalIdeal (RatFunc.inftyRing k) := by
  rw [IsLocalRing.mem_maximalIdeal]
  exact RatFunc.irreducible_inftyUnif.not_isUnit

/-- `p / x ^ n` is integral over the ring at infinity of `k(x)` when `deg p ≤ n`. -/
theorem isIntegral_poly_div (p : K[X]) {n : ℕ} (hn : p.natDegree ≤ n) :
    IsIntegral (RatFunc.inftyRing k) (algebraMap (RatFunc K) S
      (algebraMap K[X] (RatFunc K) p / RatFunc.X ^ n)) := by
  have : algebraMap K[X] (RatFunc K) p / RatFunc.X ^ n =
      ∑ i ∈ Finset.range (n + 1), algebraMap K (RatFunc K) (p.coeff i) * (RatFunc.X)⁻¹ ^ (n - i) := by
    conv_lhs => rw [p.as_sum_range' (n + 1) (by omega)]
    rw [map_sum, Finset.sum_div]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hi' : i ≤ n := by simpa [Nat.lt_succ_iff] using hi
    rw [← C_mul_X_pow_eq_monomial, map_mul, map_pow, RatFunc.algebraMap_C, RatFunc.algebraMap_X,
      RatFunc.algebraMap_eq_C, mul_div_assoc, inv_pow]
    congr 1
    rw [div_eq_iff (pow_ne_zero _ RatFunc.X_ne_zero), eq_comm, inv_mul_eq_iff_eq_mul₀
      (pow_ne_zero _ RatFunc.X_ne_zero), ← pow_add]
    congr 1; omega
  rw [this, map_sum]
  refine IsIntegral.sum _ fun i _ => ?_
  rw [map_mul, map_pow, ← IsScalarTower.algebraMap_apply K (RatFunc K) S, ← ht]
  exact (isIntegral_const _).mul (isIntegral_algebraMap.pow _)

/-- **The ring at infinity of `K(x)` is integral over that of `k(x)`.** -/
theorem isIntegral_infty (f : RatFunc K) (hf : f ∈ RatFunc.inftyRing K) :
    IsIntegral (RatFunc.inftyRing k) (algebraMap (RatFunc K) S f) := by
  by_cases hf0 : f = 0
  · rw [hf0, map_zero]; exact isIntegral_zero
  set q := f.denom with hq
  set n := q.natDegree with hn
  have hXn : (RatFunc.X : RatFunc K) ^ n ≠ 0 := pow_ne_zero _ RatFunc.X_ne_zero
  have hq0 : algebraMap K[X] (RatFunc K) q ≠ 0 := RatFunc.algebraMap_ne_zero f.denom_ne_zero
  have hdeg : f.num.natDegree ≤ n := by
    rw [RatFunc.mem_inftyRing, RatFunc.intDegree] at hf
    change _ ≤ f.denom.natDegree
    omega
  have ha := isIntegral_poly_div ht f.num hdeg
  -- the denominator is `1 + x⁻¹ s` with `s` integral
  obtain ⟨s, hs, hb⟩ : ∃ s : S, IsIntegral (RatFunc.inftyRing k) s ∧
      algebraMap (RatFunc K) S (algebraMap K[X] (RatFunc K) q / RatFunc.X ^ n) =
        1 + algebraMap (RatFunc.inftyRing k) S RatFunc.inftyUnif * s := by
    by_cases hn0 : n = 0
    · refine ⟨0, isIntegral_zero, ?_⟩
      have : q = 1 := f.monic_denom.natDegree_eq_zero.1 hn0
      rw [this, hn0]; simp
    · refine ⟨_, isIntegral_poly_div ht q.eraseLead (n := n - 1) q.eraseLead_natDegree_le, ?_⟩
      have h1 : q = X ^ n + q.eraseLead := by
        have := q.eraseLead_add_monomial_natDegree_leadingCoeff
        rw [f.monic_denom.leadingCoeff, monomial_one_right_eq_X_pow] at this
        rw [add_comm]; exact this.symm
      have h2 : (RatFunc.X : RatFunc K) ^ n = RatFunc.X * RatFunc.X ^ (n - 1) := by
        rw [← pow_succ']; congr 1; omega
      conv_lhs => rw [h1]
      rw [ht, ← map_mul, ← map_one (algebraMap (RatFunc K) S), ← map_add]
      congr 1
      rw [map_add, map_pow, RatFunc.algebraMap_X, add_div, div_self hXn, h2, inv_mul_eq_div,
        div_div, mul_comm RatFunc.X]
  -- so it is a unit of the integral closure
  let T := integralClosure (RatFunc.inftyRing k) S
  have hu : IsUnit (1 + algebraMap (RatFunc.inftyRing k) T RatFunc.inftyUnif * (⟨s, hs⟩ : T)) :=
    isUnit_one_add_mul (inftyUnif_mem_maximalIdeal ht) _
  obtain ⟨v, hv⟩ := hu.exists_right_inv
  have hv' : algebraMap (RatFunc K) S (algebraMap K[X] (RatFunc K) q / RatFunc.X ^ n) * (v : S) = 1 := by
    rw [hb]; exact congrArg Subtype.val hv
  have : algebraMap (RatFunc K) S f = algebraMap (RatFunc K) S
      (algebraMap K[X] (RatFunc K) f.num / RatFunc.X ^ n) * (v : S) := by
    have h3 : f * (algebraMap K[X] (RatFunc K) q / RatFunc.X ^ n) =
        algebraMap K[X] (RatFunc K) f.num / RatFunc.X ^ n := by
      conv_lhs => rw [← RatFunc.num_div_denom f]
      field_simp
      exact mul_div_cancel_right₀ _ hq0
    rw [← h3, map_mul, mul_assoc, hv', mul_one]
  rw [this]
  exact ha.mul v.2

end infty

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F]
variable {K : Type*} [Field K] [Algebra k K] [Algebra.IsSeparable k K]
variable {F' : Type*} [Field F'] [Algebra k F'] [Algebra F F'] [Algebra K F']
  [IsScalarTower k F F'] [IsScalarTower k K F'] [Algebra.IsPushout k K F F']
  [Algebra K[X] F'] [Algebra (RatFunc K) F'] [IsScalarTower K[X] (RatFunc K) F']
  [IsScalarTower K K[X] F'] [IsScalarTower K (RatFunc K) F']
variable (hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X))
include hX

/-- **The affine chart of `K ⊗ F` is `K ⊗` the affine chart of `F`.** -/
theorem isIntegral_poly_iff (y : F') : IsIntegral K[X] y ↔
    y ∈ Submodule.span K (algebraMap F F' '' {f | IsIntegral k[X] f}) := by
  letI : Algebra k[X] F' := ((algebraMap F F').comp (algebraMap k[X] F)).toAlgebra
  haveI : IsScalarTower k[X] F F' := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : IsScalarTower k k[X] F' := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply k F F', IsScalarTower.algebraMap_apply k k[X] F]; rfl
  have h1 : IsIntegral K[X] y ↔ IsIntegral k[X] y := by
    constructor
    · refine isIntegral_of_forall fun p => ?_
      induction p using Polynomial.induction_on' with
      | add p q hp hq => rw [map_add]; exact hp.add hq
      | monomial n c =>
        rw [← C_mul_X_pow_eq_monomial, map_mul, map_pow, hX, ← algebraMap_eq,
          ← IsScalarTower.algebraMap_apply K K[X] F']
        have hc : IsIntegral k (algebraMap K F' c) :=
          (Algebra.IsIntegral.isIntegral (R := k) c).map (IsScalarTower.toAlgHom k K F')
        have hx : IsIntegral k[X] (algebraMap F F' (algebraMap k[X] F X)) :=
          isIntegral_algebraMap (R := k[X]) (A := F') (x := X)
        exact hc.tower_top.mul (hx.pow n)
    · refine isIntegral_of_forall fun p => ?_
      change IsIntegral K[X] (algebraMap F F' (algebraMap k[X] F p))
      rw [← algebraMap_poly hX]
      exact isIntegral_algebraMap
  rw [h1]
  exact ⟨mem_span_of_isIntegral k K (B := F), isIntegral_of_mem_span k K (B := F)⟩

/-- **The chart at infinity of `K ⊗ F` is `K ⊗` the chart at infinity of `F`.** -/
theorem isIntegral_infty_iff (y : F') : IsIntegral (RatFunc.inftyRing K) y ↔
    y ∈ Submodule.span K (algebraMap F F' '' {f | IsIntegral (RatFunc.inftyRing k) f}) := by
  letI : Algebra (RatFunc.inftyRing k) F' :=
    ((algebraMap F F').comp (algebraMap (RatFunc.inftyRing k) F)).toAlgebra
  haveI : IsScalarTower (RatFunc.inftyRing k) F F' := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : IsScalarTower k (RatFunc.inftyRing k) F' := IsScalarTower.of_algebraMap_eq fun c => by
    rw [IsScalarTower.algebraMap_apply k F F', IsScalarTower.algebraMap_apply k (RatFunc k) F]; rfl
  have hcomp : ∀ a : RatFunc.inftyRing k, algebraMap (RatFunc.inftyRing k) F' a =
      algebraMap (RatFunc K) F' (mapConst k K a) := fun a => (algebraMap_mapConst hX _).symm
  have ht : algebraMap (RatFunc.inftyRing k) F' RatFunc.inftyUnif =
      algebraMap (RatFunc K) F' (RatFunc.X)⁻¹ := by
    rw [hcomp]
    congr 1
    change mapConst k K (RatFunc.X)⁻¹ = _
    rw [map_inv₀, ← RatFunc.algebraMap_X, mapConst_poly, map_X, RatFunc.algebraMap_X]
  have h1 : IsIntegral (RatFunc.inftyRing K) y ↔ IsIntegral (RatFunc.inftyRing k) y := by
    constructor
    · exact isIntegral_of_forall (P := RatFunc.inftyRing K) fun f => isIntegral_infty ht (f : RatFunc K) f.2
    · refine isIntegral_of_forall fun a => ?_
      rw [hcomp]
      have hm : mapConst k K a ∈ RatFunc.inftyRing K := by
        rw [RatFunc.mem_inftyRing, intDegree_mapConst]; exact a.2
      exact isIntegral_algebraMap (R := RatFunc.inftyRing K) (A := F') (x := ⟨_, hm⟩)
  rw [h1]
  exact ⟨mem_span_of_isIntegral k K (B := F), isIntegral_of_mem_span k K (B := F)⟩

variable [FiniteDimensional (RatFunc k) F] [Algebra.IsSeparable (RatFunc k) F]
  [FiniteDimensional (RatFunc K) F'] [Algebra.IsSeparable (RatFunc K) F']

/-- The subspace `U₁(0) + U₂(0)` of `K ⊗ F` is `K ⊗` that of `F`. -/
theorem U_zero_eq : U₁ K F' (0 : Divisor (chart₁ K F') (chart₂ K F')) ⊔
      U₂ K F' (0 : Divisor (chart₁ K F') (chart₂ K F')) =
    Submodule.span K ((IsScalarTower.toAlgHom k F F').toLinearMap ''
      ((U₁ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ⊔
        U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) : Submodule k F) : Set F)) := by
  have e1 : ∀ y : F', y ∈ U₁ K F' (0 : Divisor (chart₁ K F') (chart₂ K F')) ↔ IsIntegral K[X] y :=
    fun y => (mem_U₁_zero K F').trans ⟨by rintro ⟨z, rfl⟩; exact z.2, fun h => ⟨⟨y, h⟩, rfl⟩⟩
  have e2 : ∀ y : F', y ∈ U₂ K F' (0 : Divisor (chart₁ K F') (chart₂ K F')) ↔
      IsIntegral (RatFunc.inftyRing K) y :=
    fun y => (mem_U₂_zero K F').trans ⟨by rintro ⟨z, rfl⟩; exact z.2, fun h => ⟨⟨y, h⟩, rfl⟩⟩
  have f1 : ∀ y : F, y ∈ U₁ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ↔ IsIntegral k[X] y :=
    fun y => (mem_U₁_zero k F).trans ⟨by rintro ⟨z, rfl⟩; exact z.2, fun h => ⟨⟨y, h⟩, rfl⟩⟩
  have f2 : ∀ y : F, y ∈ U₂ k F (0 : Divisor (chart₁ k F) (chart₂ k F)) ↔
      IsIntegral (RatFunc.inftyRing k) y :=
    fun y => (mem_U₂_zero k F).trans ⟨by rintro ⟨z, rfl⟩; exact z.2, fun h => ⟨⟨y, h⟩, rfl⟩⟩
  apply le_antisymm
  · refine sup_le (fun y hy => ?_) (fun y hy => ?_)
    · refine Submodule.span_mono ?_ ((isIntegral_poly_iff hX y).1 ((e1 y).1 hy))
      rintro _ ⟨f, hf, rfl⟩
      exact ⟨f, Submodule.mem_sup_left ((f1 f).2 hf), rfl⟩
    · refine Submodule.span_mono ?_ ((isIntegral_infty_iff hX y).1 ((e2 y).1 hy))
      rintro _ ⟨f, hf, rfl⟩
      exact ⟨f, Submodule.mem_sup_right ((f2 f).2 hf), rfl⟩
  · rw [Submodule.span_le]
    rintro _ ⟨f, hf, rfl⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 hf
    rw [map_add]
    refine add_mem (Submodule.mem_sup_left ((e1 _).2 ((isIntegral_poly_iff hX _).2 ?_)))
      (Submodule.mem_sup_right ((e2 _).2 ((isIntegral_infty_iff hX _).2 ?_)))
    · exact Submodule.subset_span ⟨a, (f1 a).1 ha, rfl⟩
    · exact Submodule.subset_span ⟨b, (f2 b).1 hb, rfl⟩

/-- `H¹(0)` of `K ⊗ F` is `K ⊗ H¹(0)` of `F`. -/
theorem finrank_H1_zero_eq :
    Module.finrank K (H1 K F' (0 : Divisor (chart₁ K F') (chart₂ K F'))) =
      Module.finrank k (H1 k F (0 : Divisor (chart₁ k F) (chart₂ k F))) := by
  exact (Submodule.quotEquivOfEq _ _ (U_zero_eq hX)).finrank_eq.trans
    (finrank_quot (‹Algebra.IsPushout k K F F'›.out) _)

/-- **Constant field extensions keep the genus.** -/
theorem genus_eq : genus K F' = genus k F := finrank_H1_zero_eq hX

end ConstExt
