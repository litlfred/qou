import QOU.MathlibExt.RiemannRoch.Charts
import QOU.MathlibExt.ConstantField.Constants
import Mathlib.FieldTheory.SeparableClosure

/-!
# `K ⊗ F` as a function field over `K`

`F` is a finite separable extension of `k(x)`, `K / k` is separable algebraic, and `F' = K ⊗ F`
is a field. Then `F'` contains `K(x)`, for the same `x`, and is finite and separable over it.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open Polynomial

namespace ConstExt

section ratFunc

variable (k K : Type*) [Field k] [Field K] [Algebra k K]

/-- `k(x) → K(x)`, extending the constants. -/
noncomputable def mapConst : RatFunc k →+* RatFunc K :=
  IsFractionRing.lift (A := k[X])
    (g := (algebraMap K[X] (RatFunc K)).comp (mapRingHom (algebraMap k K)))
    ((IsFractionRing.injective K[X] (RatFunc K)).comp
      (map_injective _ (algebraMap k K).injective))

variable {k K}

theorem mapConst_poly (p : k[X]) : mapConst k K (algebraMap k[X] (RatFunc k) p) =
    algebraMap K[X] (RatFunc K) (p.map (algebraMap k K)) :=
  IsFractionRing.lift_algebraMap _ _

theorem intDegree_mapConst (c : RatFunc k) : (mapConst k K c).intDegree = c.intDegree := by
  by_cases hc : c = 0
  · simp [hc, RatFunc.intDegree_zero]
  have hn := RatFunc.num_ne_zero hc
  have hd := c.denom_ne_zero
  have hinj : ∀ p : k[X], p ≠ 0 → p.map (algebraMap k K) ≠ 0 := fun p hp h =>
    hp (Polynomial.map_injective _ (algebraMap k K).injective (by rw [h, Polynomial.map_zero]))
  conv_lhs => rw [← RatFunc.num_div_denom c]
  conv_rhs => rw [← RatFunc.num_div_denom c]
  rw [map_div₀, mapConst_poly, mapConst_poly,
    RatFunc.intDegree_div_poly (hinj _ hn) (hinj _ hd),
    RatFunc.intDegree_div_poly hn hd, natDegree_map, natDegree_map]

end ratFunc

variable (k : Type*) [Field k] (F : Type*) [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F]
variable (K : Type*) [Field K] [Algebra k K]
variable (F' : Type*) [Field F'] [Algebra k F'] [Algebra F F'] [Algebra K F']
  [IsScalarTower k F F'] [IsScalarTower k K F'] [Algebra.IsPushout k K F F']
  [Algebra K[X] F'] [Algebra (RatFunc K) F'] [IsScalarTower K[X] (RatFunc K) F']
  [IsScalarTower K K[X] F'] [IsScalarTower K (RatFunc K) F']

variable {k F K F'}

section compat

variable (hX : algebraMap K[X] F' X = algebraMap F F' (algebraMap k[X] F X))
include hX

theorem algebraMap_poly (p : k[X]) : algebraMap K[X] F' (p.map (algebraMap k K)) =
    algebraMap F F' (algebraMap k[X] F p) := by
  have : (algebraMap K[X] F').comp (mapRingHom (algebraMap k K)) =
      (algebraMap F F').comp (algebraMap k[X] F) := by
    refine ringHom_ext (fun a => ?_) (by simpa using hX)
    simp only [RingHom.comp_apply, coe_mapRingHom, map_C]
    rw [← algebraMap_eq, ← algebraMap_eq, ← IsScalarTower.algebraMap_apply K K[X] F',
      ← IsScalarTower.algebraMap_apply k k[X] F, ← IsScalarTower.algebraMap_apply k K F',
      ← IsScalarTower.algebraMap_apply k F F']
  exact RingHom.congr_fun this p

theorem algebraMap_mapConst (c : RatFunc k) : algebraMap (RatFunc K) F' (mapConst k K c) =
    algebraMap F F' (algebraMap (RatFunc k) F c) := by
  have : (algebraMap (RatFunc K) F').comp (mapConst k K) =
      (algebraMap F F').comp (algebraMap (RatFunc k) F) := by
    refine IsLocalization.ringHom_ext (nonZeroDivisors k[X]) (RingHom.ext fun p => ?_)
    simp only [RingHom.comp_apply]
    rw [mapConst_poly, ← IsScalarTower.algebraMap_apply K[X] (RatFunc K) F',
      ← IsScalarTower.algebraMap_apply k[X] (RatFunc k) F]
    exact algebraMap_poly hX p
  exact RingHom.congr_fun this c

/-- **`K ⊗ F` is finite over `K(x)`.** -/
theorem finiteDimensional [FiniteDimensional (RatFunc k) F] :
    FiniteDimensional (RatFunc K) F' := by
  let b := Module.finBasis (RatFunc k) F
  refine ⟨⟨(Set.finite_range fun i => algebraMap F F' (b i)).toFinset, ?_⟩⟩
  rw [Set.Finite.coe_toFinset, eq_top_iff]
  rintro y -
  refine (‹Algebra.IsPushout k K F F'›.out).inductionOn y _ (zero_mem _) (fun f => ?_)
    (fun c y hy => ?_) fun _ _ h h' => add_mem h h'
  · change algebraMap F F' f ∈ _
    rw [← b.sum_repr f, map_sum]
    refine sum_mem fun i _ => ?_
    rw [Algebra.smul_def, map_mul, ← algebraMap_mapConst hX, ← Algebra.smul_def]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨i, rfl⟩)
  · rw [algebra_compatible_smul (RatFunc K) c y]
    exact Submodule.smul_mem _ _ hy

/-- **`K ⊗ F` is separable over `K(x)`.** -/
theorem isSeparable [Algebra.IsSeparable (RatFunc k) F] : Algebra.IsSeparable (RatFunc K) F' := by
  letI : Algebra (RatFunc k) (RatFunc K) := (mapConst k K).toAlgebra
  letI : Algebra (RatFunc k) F' := ((algebraMap F F').comp (algebraMap (RatFunc k) F)).toAlgebra
  haveI : IsScalarTower (RatFunc k) F F' := IsScalarTower.of_algebraMap_eq fun _ => rfl
  haveI : IsScalarTower (RatFunc k) (RatFunc K) F' :=
    IsScalarTower.of_algebraMap_eq fun c => (algebraMap_mapConst hX c).symm
  refine ⟨fun y => ?_⟩
  rw [← mem_separableClosure_iff]
  refine (‹Algebra.IsPushout k K F F'›.out).inductionOn y _ (zero_mem _) (fun f => ?_)
    (fun c y hy => ?_) fun _ _ h h' => add_mem h h'
  · change algebraMap F F' f ∈ _
    rw [mem_separableClosure_iff]
    have h : IsSeparable (RatFunc k) (algebraMap F F' f) :=
      (Algebra.IsSeparable.isSeparable (RatFunc k) f).map (f := IsScalarTower.toAlgHom (RatFunc k) F F')
        (algebraMap F F').injective
    exact h.tower_top (RatFunc K)
  · rw [algebra_compatible_smul (RatFunc K) c y]
    exact (separableClosure (RatFunc K) F').smul_mem hy

end compat

section existence

variable [Algebra.IsAlgebraic k K]

variable (k F K F') in
omit [Algebra.IsPushout k K F F'] [Algebra K[X] F'] [Algebra (RatFunc K) F']
  [IsScalarTower K[X] (RatFunc K) F'] [IsScalarTower K K[X] F'] [IsScalarTower K (RatFunc K) F'] in
/-- `x` stays transcendental over the larger constant field. -/
theorem transcendental_x : Transcendental K (algebraMap F F' (algebraMap k[X] F X)) := by
  intro h
  have h1 : IsAlgebraic k (algebraMap F F' (algebraMap k[X] F X)) := h.restrictScalars k
  rw [isAlgebraic_algebraMap_iff (algebraMap F F').injective] at h1
  have hinj : Function.Injective (algebraMap k[X] F) := by
    rw [IsScalarTower.algebraMap_eq k[X] (RatFunc k) F]
    exact (algebraMap (RatFunc k) F).injective.comp (IsFractionRing.injective k[X] (RatFunc k))
  have h2 : IsAlgebraic k (X : k[X]) :=
    (isAlgebraic_algHom_iff (IsScalarTower.toAlgHom k k[X] F) hinj).1 h1
  exact transcendental_X k h2

end existence

end ConstExt
