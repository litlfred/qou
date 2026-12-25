/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Algebra.Tower
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.RingTheory.Polynomial.ScaleRoots

/-!
# The operator `k − ad(c a)` for `a` algebraic and `c` generic

Let `K → F` be commutative rings, `K` of characteristic zero. Call `c ∈ F` *generic* over `K`
when `q(c)` is a unit for every nonzero polynomial `q` over `K`. If `F` is a field, this says that `c`
is transcendental over `K`. If `F ≠ 0` and there is a generic element, then `K` is a domain, because its
nonzero elements become units in `F` (`isDomain_of_isUnit_aeval`). So this is not a hypothesis.

Let `a` be an element of an `F`-algebra `A` killed by a nonzero polynomial over `K`, and `c` generic.
Then for every integer `k ≥ 1` the map `x ↦ k x − (c a x − x c a)` is bijective
(`bijective_natCast_sub_ad_smul`). The operator `ad a` is a difference of two commuting algebraic
operators, so a nonzero polynomial `T` over `K` kills it. The homogenised polynomial
`P = Σ tᵢ c^{n-i} Xⁱ` kills `c · ad a`, and `P(k)` is a nonzero polynomial over `K` in `c`, hence a unit.
Then `k − c · ad a` divides `P(k)`.

An example is an integer matrix `a`, with `K = ℚ` and `F = ℂ`. Characteristic zero is needed: for `K = 𝔽_p`,
`F = 𝔽_p(c)` and `k = p` the map kills `1`.
-/

universe u v w

namespace Algebra.IsAlgebraic

open Polynomial

section Commuting

variable {K : Type u} {A : Type w} [CommRing K] [IsDomain K] [Ring A] [Algebra K A]

/-- The difference of two commuting algebraic elements is algebraic. -/
theorem isAlgebraic_sub {a b : A} (h : Commute a b) (ha : IsAlgebraic K a)
    (hb : IsAlgebraic K b) : IsAlgebraic K (a - b) := by
  have hs : ∀ x ∈ ({a, b} : Set A), ∀ y ∈ ({a, b} : Set A), x * y = y * x := by
    rintro x (rfl | rfl) y (rfl | rfl)
    · rfl
    · exact h.eq
    · exact h.eq.symm
    · rfl
  haveI hcomm : IsMulCommutative (Algebra.adjoin K ({a, b} : Set A)) :=
    Algebra.isMulCommutative_adjoin K (fun u hu v hv _ => hs u hu v hv)
  letI : CommRing (Algebra.adjoin K ({a, b} : Set A)) :=
    { (Algebra.adjoin K ({a, b} : Set A)).toRing with mul_comm := fun x y => hcomm.is_comm.comm x y }
  let S := Algebra.adjoin K ({a, b} : Set A)
  let a' : S := ⟨a, Algebra.subset_adjoin (by simp)⟩
  let b' : S := ⟨b, Algebra.subset_adjoin (by simp)⟩
  have ha' : IsAlgebraic K a' :=
    (isAlgebraic_algHom_iff S.val Subtype.val_injective).1 ha
  have hb' : IsAlgebraic K b' :=
    (isAlgebraic_algHom_iff S.val Subtype.val_injective).1 hb
  exact (ha'.sub hb').algHom S.val

end Commuting

variable {K : Type u} {F : Type v} {A : Type w} [CommRing K] [CommRing F] [Algebra K F]
  [Ring A] [Algebra F A]

variable (F) in
/-- `x ↦ a x − x a`, as an `F`-linear operator. -/
def adOp (a : A) : Module.End F A := LinearMap.mulLeft F a - LinearMap.mulRight F a

/-- `t − T` is a unit when `p(T) = 0` and `p(t)` is a unit. -/
theorem isUnit_algebraMap_sub {T : A} {p : F[X]} (hp : aeval T p = 0) {t : F}
    (ht : IsUnit (p.eval t)) : IsUnit (algebraMap F A t - T) := by
  obtain ⟨r, hr⟩ := X_sub_C_dvd_sub_C_eval (p := p) (a := t)
  have h := congrArg (aeval T) hr
  rw [map_sub, map_mul, map_sub, aeval_X, aeval_C, aeval_C, hp, zero_sub] at h
  have hc : Commute (algebraMap F A t - T) (aeval T r) :=
    (show Commute (algebraMap F A t) (aeval T r) from Algebra.commutes t _).sub_left
      (by have h := congrArg (aeval T) (mul_comm X r); simp only [map_mul, aeval_X] at h; exact h)
  have e : (algebraMap F A t - T) * aeval T r = algebraMap F A (p.eval t) := by
    rw [← neg_sub T, neg_mul, ← h, neg_neg]
  exact (hc.isUnit_mul_iff.1 (e ▸ ht.map (algebraMap F A))).1

/-- A ring with a generic element over it, in a nonzero algebra, is a domain. -/
theorem isDomain_of_isUnit_aeval [Nontrivial K] [Nontrivial F] {c : F}
    (hc : ∀ q : K[X], q ≠ 0 → IsUnit (aeval c q)) : IsDomain K := by
  have hu : ∀ x : K, x ≠ 0 → IsUnit (algebraMap K F x) := fun x hx => by
    simpa using hc (C x) (C_ne_zero.2 hx)
  haveI : NoZeroDivisors K := ⟨fun {x y} h => by
    by_contra hxy
    push_neg at hxy
    have h1 := (hu x hxy.1).mul (hu y hxy.2)
    rw [← map_mul, h, map_zero] at h1
    exact not_isUnit_zero h1⟩
  exact NoZeroDivisors.to_isDomain K

/-- The homogenised value `Σ tᵢ kⁱ c^{n-i}` of a nonzero polynomial is a unit for `c` generic. -/
theorem isUnit_eval_scaleRoots [CharZero K] [Nontrivial F] {c : F}
    (hc : ∀ q : K[X], q ≠ 0 → IsUnit (aeval c q)) {p : K[X]} (hp : p ≠ 0) {k : ℕ} (hk : 0 < k) :
    IsUnit (((p.map (algebraMap K F)).scaleRoots c).eval (k : F)) := by
  haveI := isDomain_of_isUnit_aeval hc
  have hl : p.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.2 hp
  have h1 : (algebraMap K F) p.leadingCoeff ≠ 0 := by
    simpa using (hc (C p.leadingCoeff) (C_ne_zero.2 hl)).ne_zero
  have h2 : (C : K →+* K[X]) p.leadingCoeff ≠ 0 := C_ne_zero.2 hl
  -- the value is `q(c)` for `q = Σ tᵢ kⁱ X^{n-i}`
  have e : aeval c (((p.map C).scaleRoots X).eval (k : K[X])) =
      ((p.map (algebraMap K F)).scaleRoots c).eval (k : F) := by
    have h3 : (aeval c : K[X] →ₐ[K] F).toRingHom (p.map C).leadingCoeff ≠ 0 := by
      rw [leadingCoeff_map_of_leadingCoeff_ne_zero _ h2]
      simpa using h1
    have h4 := map_scaleRoots (p.map C) X (aeval c : K[X] →ₐ[K] F).toRingHom h3
    have h5 : (p.map C).map (aeval c : K[X] →ₐ[K] F).toRingHom = p.map (algebraMap K F) := by
      rw [Polynomial.map_map]
      congr 1
      ext x
      simp
    rw [h5] at h4
    have h6 : (aeval c : K[X] →ₐ[K] F).toRingHom X = c := aeval_X c
    rw [h6] at h4
    rw [← h4]
    exact (eval_natCast_map (aeval c : K[X] →ₐ[K] F).toRingHom _ k).symm
  rw [← e]
  refine hc _ fun h0 => ?_
  -- its constant term is `t_n k^n`
  have h7 := congrArg (evalRingHom (0 : K)) h0
  have h8 : (evalRingHom (0 : K)) (p.map C).leadingCoeff ≠ 0 := by
    rw [leadingCoeff_map_of_leadingCoeff_ne_zero _ h2]
    simpa using hl
  have h9 := map_scaleRoots (p.map C) X (evalRingHom (0 : K)) h8
  have h10 : (p.map C).map (evalRingHom (0 : K)) = p := by
    rw [Polynomial.map_map]
    convert Polynomial.map_id
    ext x
    simp
  rw [map_zero, ← eval_natCast_map, h9, h10] at h7
  simp [scaleRoots_zero, hl, hk.ne'] at h7

/-- **`k − ad(c a)` is bijective** for `a` killed by a nonzero polynomial over `K` and `c` generic. -/
theorem bijective_natCast_sub_ad_smul [CharZero K] {c : F}
    (hc : ∀ q : K[X], q ≠ 0 → IsUnit (aeval c q)) {a : A}
    {p : K[X]} (hp : p ≠ 0) (h : aeval a (p.map (algebraMap K F)) = 0) {k : ℕ} (hk : 0 < k) :
    Function.Bijective fun x : A => (k : A) * x - (c • a * x - x * c • a) := by
  rcases subsingleton_or_nontrivial F with hF | hF
  · haveI := Module.subsingleton F A
    exact ⟨fun _ _ _ => Subsingleton.elim _ _, fun y => ⟨y, Subsingleton.elim _ _⟩⟩
  haveI := isDomain_of_isUnit_aeval hc
  letI : Algebra K A := Algebra.compHom A (algebraMap K F)
  haveI : IsScalarTower K F A := IsScalarTower.of_algebraMap_eq fun _ => rfl
  rw [aeval_map_algebraMap] at h
  have hL : IsAlgebraic K (LinearMap.mulLeft K a : Module.End K A) :=
    IsAlgebraic.algHom (Algebra.lmul K A) ⟨p, hp, h⟩
  have hR : IsAlgebraic K (LinearMap.mulRight K a : Module.End K A) := by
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
    rw [key, h, mul_zero]; rfl
  have hLR : Commute (LinearMap.mulLeft K a : Module.End K A) (LinearMap.mulRight K a) :=
    LinearMap.ext fun x => (mul_assoc a x a).symm
  obtain ⟨T, hT0, e⟩ := isAlgebraic_sub hLR hL hR
  -- the same polynomial kills `ad a` over `F`
  have hT : aeval (adOp F a) (T.map (algebraMap K F)) = 0 := by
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
  have hP := scaleRoots_aeval_eq_zero (r := c) hT
  have hu := (Module.End.isUnit_iff _).1
    (isUnit_algebraMap_sub hP (isUnit_eval_scaleRoots hc hT0 hk))
  convert hu using 1
  funext x
  change (k : A) * x - (c • a * x - x * c • a) = (k : F) • x - c • (a * x - x * a)
  rw [smul_sub, smul_mul_assoc, mul_smul_comm, Nat.cast_smul_eq_nsmul, nsmul_eq_mul]

/-- The same for `a` killed by a product of two nonzero polynomials. The product may be zero only if
`K` is not a domain, and then `F = 0`. -/
theorem bijective_natCast_sub_ad_smul_of_mul [CharZero K] {c : F}
    (hc : ∀ q : K[X], q ≠ 0 → IsUnit (aeval c q)) {a : A} {p q : K[X]} (hp : p ≠ 0) (hq : q ≠ 0)
    (h : aeval a ((p * q).map (algebraMap K F)) = 0) {k : ℕ} (hk : 0 < k) :
    Function.Bijective fun x : A => (k : A) * x - (c • a * x - x * c • a) := by
  rcases subsingleton_or_nontrivial F with hF | hF
  · haveI := Module.subsingleton F A
    exact ⟨fun _ _ _ => Subsingleton.elim _ _, fun y => ⟨y, Subsingleton.elim _ _⟩⟩
  haveI := isDomain_of_isUnit_aeval hc
  exact bijective_natCast_sub_ad_smul hc (mul_ne_zero hp hq) h hk

variable {B D : Type*} [Ring B] [Algebra F B] [Ring D] [Algebra F D]

/-- A pair of algebraic elements is algebraic. -/
theorem aeval_prodMk {a : A} {b : B} {p q : K[X]}
    (h : aeval a (p.map (algebraMap K F)) = 0) (h' : aeval b (q.map (algebraMap K F)) = 0) :
    aeval (a, b) ((p * q).map (algebraMap K F)) = 0 := by
  have e1 := aeval_algHom_apply (AlgHom.fst F A B) (a, b) ((p * q).map (algebraMap K F))
  have e2 := aeval_algHom_apply (AlgHom.snd F A B) (a, b) ((p * q).map (algebraMap K F))
  refine Prod.ext (e1.symm.trans ?_) (e2.symm.trans ?_)
  · change aeval a _ = 0
    rw [Polynomial.map_mul, map_mul, h, zero_mul]
  · change aeval b _ = 0
    rw [Polynomial.map_mul, map_mul, h', mul_zero]

/-- The image of a pair of algebraic elements under a map of algebras is algebraic. -/
theorem aeval_pair (φ : A × B →ₐ[F] D) {a : A} {b : B} {p q : K[X]}
    (h : aeval a (p.map (algebraMap K F)) = 0) (h' : aeval b (q.map (algebraMap K F)) = 0) :
    aeval (φ (a, b)) ((p * q).map (algebraMap K F)) = 0 := by
  rw [aeval_algHom_apply, aeval_prodMk h h', map_zero]

end Algebra.IsAlgebraic
