/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Algebra.Tower
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.Algebra.Algebra.Spectrum.Basic
import Mathlib.FieldTheory.IsAlgClosed.Spectrum

/-!
# The operator `k − ad(c a)` for `a` algebraic and `c` transcendental

Let `K ⊆ F` be fields, `c ∈ F` transcendental over `K`, and `a` an element of an `F`-algebra `A` that is
algebraic over `K`. Then for every integer `k ≥ 1` the map `x ↦ k x − (c a x − x c a)` is bijective
(`bijective_natCast_sub_ad_smul`). It is `c (k/c − ad a)`. The operator `ad a` is a difference of
two commuting algebraic operators, so a polynomial over `K` kills it, and `k/c` is not a root of that
polynomial.

An example is an integer matrix `a`, with `K = ℚ` and `F = ℂ`.
-/

universe u v w

namespace Algebra.IsAlgebraic

open Polynomial

section Commuting

variable {K : Type u} {A : Type w} [Field K] [Ring A] [Algebra K A]

/-- The difference of two commuting algebraic elements is algebraic. -/
theorem isAlgebraic_sub {a b : A} (h : Commute a b) (ha : IsAlgebraic K a)
    (hb : IsAlgebraic K b) : IsAlgebraic K (a - b) := by
  have hs : ∀ x ∈ ({a, b} : Set A), ∀ y ∈ ({a, b} : Set A), x * y = y * x := by
    rintro x (rfl | rfl) y (rfl | rfl)
    · rfl
    · exact h.eq
    · exact h.eq.symm
    · rfl
  letI := Algebra.adjoinCommRingOfComm K hs
  let S := Algebra.adjoin K ({a, b} : Set A)
  let a' : S := ⟨a, Algebra.subset_adjoin (by simp)⟩
  let b' : S := ⟨b, Algebra.subset_adjoin (by simp)⟩
  have ha' : IsAlgebraic K a' :=
    (isAlgebraic_algHom_iff S.val Subtype.val_injective).1 ha
  have hb' : IsAlgebraic K b' :=
    (isAlgebraic_algHom_iff S.val Subtype.val_injective).1 hb
  exact (ha'.sub hb').algHom S.val

end Commuting

variable {K : Type u} {F : Type v} {A : Type w} [Field K] [Field F] [CharZero F] [Algebra K F]
  [Ring A] [Algebra K A] [Algebra F A] [IsScalarTower K F A]

variable (F) in
/-- `x ↦ a x − x a`, as an `F`-linear operator. -/
def adOp (a : A) : Module.End F A := LinearMap.mulLeft F a - LinearMap.mulRight F a

omit [CharZero F] in
/-- `t − T` is a unit when `p(T) = 0` and `p(t) ≠ 0`. -/
theorem isUnit_algebraMap_sub {B : Type*} [Ring B] [Algebra F B] {T : B} {p : F[X]}
    (hp : aeval T p = 0) {t : F} (ht : p.eval t ≠ 0) : IsUnit (algebraMap F B t - T) := by
  by_contra h
  have h1 := spectrum.subset_polynomial_aeval T p ⟨t, h, rfl⟩
  rw [hp] at h1
  exact h1 (by
    change IsUnit (algebraMap F B (p.eval t) - 0)
    rw [sub_zero]; exact (IsUnit.mk0 _ ht).map (algebraMap F B))

/-- **`k − ad(c a)` is bijective** for `a` algebraic, `c` transcendental and `k ≥ 1`. -/
theorem bijective_natCast_sub_ad_smul {c : F} (hc : Transcendental K c) {a : A}
    (ha : IsAlgebraic K a) {k : ℕ} (hk : 0 < k) :
    Function.Bijective fun x : A => (k : A) * x - (c • a * x - x * c • a) := by
  have hc0 : c ≠ 0 := by rintro rfl; exact hc isAlgebraic_zero
  have hL : IsAlgebraic K (LinearMap.mulLeft K a : Module.End K A) :=
    ha.algHom (Algebra.lmul K A)
  have hR : IsAlgebraic K (LinearMap.mulRight K a : Module.End K A) := by
    obtain ⟨p, hp, e⟩ := ha
    refine ⟨p, hp, LinearMap.ext fun x => ?_⟩
    have key : ∀ q : K[X], aeval (LinearMap.mulRight K a : Module.End K A) q x = x * aeval a q := by
      intro q
      induction q using Polynomial.induction_on' with
      | add f g hf hg => rw [map_add, map_add, LinearMap.add_apply, hf, hg, mul_add]
      | monomial n r =>
        have hpow : ((LinearMap.mulRight K a : Module.End K A) ^ n) x = x * a ^ n := by
          induction n with
          | zero => simp
          | succ n ih => rw [pow_succ', Module.End.mul_apply, ih, pow_succ, ← mul_assoc]; rfl
        rw [aeval_monomial, aeval_monomial, Module.End.mul_apply, hpow,
          Module.algebraMap_end_apply, ← Algebra.smul_def, mul_smul_comm]
    rw [key, e, mul_zero]; rfl
  have hLR : Commute (LinearMap.mulLeft K a : Module.End K A) (LinearMap.mulRight K a) :=
    LinearMap.ext fun x => (mul_assoc a x a).symm
  obtain ⟨p, hp, e⟩ := isAlgebraic_sub hLR hL hR
  -- the same polynomial kills `ad a` over `F`
  have hT : aeval (adOp F a) (p.map (algebraMap K F)) = 0 := by
    rw [aeval_map_algebraMap]
    refine LinearMap.ext fun x => ?_
    have key : ∀ q : K[X], aeval (adOp F a) q x =
        aeval (LinearMap.mulLeft K a - LinearMap.mulRight K a : Module.End K A) q x := by
      intro q
      induction q using Polynomial.induction_on' with
      | add f g hf hg => rw [map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, hf, hg]
      | monomial n r =>
        have hpow : ∀ n : ℕ, ((adOp F a) ^ n) x =
            ((LinearMap.mulLeft K a - LinearMap.mulRight K a : Module.End K A) ^ n) x := by
          intro n
          induction n with
          | zero => rfl
          | succ n ih => rw [pow_succ', pow_succ', Module.End.mul_apply, Module.End.mul_apply, ih]; rfl
        rw [aeval_monomial, aeval_monomial, Module.End.mul_apply, Module.End.mul_apply, hpow,
          Module.algebraMap_end_apply]
        rfl
    rw [key, e]; rfl
  have hk0 : (k : F) ≠ 0 := Nat.cast_ne_zero.2 hk.ne'
  have ht : (p.map (algebraMap K F)).eval ((k : F) / c) ≠ 0 := by
    rw [eval_map_algebraMap]
    intro h
    apply hc
    have h1 : IsAlgebraic K ((k : F) / c) := ⟨p, hp, h⟩
    have h2 : IsAlgebraic K (k : F) := isAlgebraic_nat k
    have := h2.mul h1.inv
    rwa [inv_div, mul_div_cancel₀ _ hk0] at this
  have hu := isUnit_algebraMap_sub hT ht
  have hu' := ((IsUnit.mk0 c hc0).map (algebraMap F (Module.End F A))).mul hu
  rw [Module.End.isUnit_iff] at hu'
  convert hu' using 1
  funext x
  change (k : A) * x - (c • a * x - x * c • a) = c • (((k : F) / c) • x - (a * x - x * a))
  rw [smul_sub, smul_smul, mul_div_cancel₀ _ hc0, smul_sub, smul_mul_assoc, mul_smul_comm,
    Nat.cast_smul_eq_nsmul, nsmul_eq_mul]

omit [Algebra K A] [IsScalarTower K F A] in
/-- The same, for an element of an `F`-algebra killed by a nonzero polynomial over `K`. -/
theorem bijective_natCast_sub_ad_smul_of_aeval {c : F} (hc : Transcendental K c) {a : A}
    {p : K[X]} (hp : p ≠ 0) (h : aeval a (p.map (algebraMap K F)) = 0) {k : ℕ} (hk : 0 < k) :
    Function.Bijective fun x : A => (k : A) * x - (c • a * x - x * c • a) := by
  letI : Algebra K A := Algebra.compHom A (algebraMap K F)
  haveI : IsScalarTower K F A := IsScalarTower.of_algebraMap_eq fun _ => rfl
  exact bijective_natCast_sub_ad_smul hc ⟨p, hp, by rwa [aeval_map_algebraMap] at h⟩ hk

omit [CharZero F] [Algebra K A] [IsScalarTower K F A] in
/-- A pair of algebraic elements is algebraic. -/
theorem aeval_prodMk {B : Type*} [Ring B] [Algebra F B] {a : A} {b : B} {p q : K[X]}
    (h : aeval a (p.map (algebraMap K F)) = 0) (h' : aeval b (q.map (algebraMap K F)) = 0) :
    aeval (a, b) ((p * q).map (algebraMap K F)) = 0 := by
  have e1 := aeval_algHom_apply (AlgHom.fst F A B) (a, b) ((p * q).map (algebraMap K F))
  have e2 := aeval_algHom_apply (AlgHom.snd F A B) (a, b) ((p * q).map (algebraMap K F))
  refine Prod.ext (e1.symm.trans ?_) (e2.symm.trans ?_)
  · change aeval a _ = 0
    rw [Polynomial.map_mul, map_mul, h, zero_mul]
  · change aeval b _ = 0
    rw [Polynomial.map_mul, map_mul, h', mul_zero]

omit [CharZero F] [Algebra K A] [IsScalarTower K F A] in
/-- The image of a pair of algebraic elements under a map of algebras is algebraic. -/
theorem aeval_pair {B D : Type*} [Ring B] [Algebra F B] [Ring D] [Algebra F D]
    (φ : A × B →ₐ[F] D) {a : A} {b : B} {p q : K[X]}
    (h : aeval a (p.map (algebraMap K F)) = 0) (h' : aeval b (q.map (algebraMap K F)) = 0) :
    aeval (φ (a, b)) ((p * q).map (algebraMap K F)) = 0 := by
  rw [aeval_algHom_apply, aeval_prodMk h h', map_zero]

end Algebra.IsAlgebraic
