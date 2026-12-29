/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.RingTheory.Ideal.GoingUp
import Mathlib.RingTheory.Polynomial.RationalRoot
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Multiset
import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# A nonzero algebraic integer has a conjugate of absolute value at least one

Let `A` be an integral domain of characteristic zero that is integral over `ℤ`, and `x ∈ A` not zero. Then there is a ring
homomorphism `σ : A → ℂ` with `1 ≤ |σ x|²`. The product of the complex roots of the minimal polynomial of `x` is a nonzero
integer up to sign, so some root has absolute value at least one, and the homomorphism of `ℤ[x]` that sends `x` to this root
extends to `A`.
-/

set_option autoImplicit false

open Polynomial

namespace MathlibExt.BraidThreeDimThree

/-- A monic integer polynomial with nonzero constant coefficient has a complex root of absolute value at least one. -/
theorem exists_root_one_le {p : ℤ[X]} (hp : p.Monic) (h0 : p.coeff 0 ≠ 0) (hd : p ≠ 1) :
    ∃ z : ℂ, aeval z p = 0 ∧ 1 ≤ Complex.normSq z := by
  obtain ⟨P, hP⟩ : ∃ P : ℂ[X], P = p.map (algebraMap ℤ ℂ) := ⟨_, rfl⟩
  have hPm : P.Monic := hP ▸ hp.map _
  have hs : P.Splits := IsAlgClosed.splits P
  have hprod : P.coeff 0 = (-1) ^ P.natDegree * P.roots.prod := by
    have := hs.coeff_zero_eq_prod_roots_of_monic hPm
    exact this
  by_contra hcon
  push_neg at hcon
  have hroot : ∀ z ∈ P.roots, Complex.normSq z < 1 := fun z hz => hcon z (by
    have h := (Polynomial.mem_roots hPm.ne_zero).1 hz
    rwa [hP, IsRoot.def, eval_map_algebraMap] at h)
  have hc : Complex.normSq (P.coeff 0) = ((p.coeff 0) ^ 2 : ℤ) := by
    rw [hP, coeff_map]
    simp [sq]
  have h1 : (1 : ℝ) ≤ Complex.normSq (P.coeff 0) := by
    rw [hc]
    exact_mod_cast Int.one_le_abs h0 |>.trans (by rw [← sq_abs]; nlinarith [Int.one_le_abs h0])
  have hne : P.roots ≠ 0 := by
    intro h
    have h3 : P.natDegree = 0 := by
      rw [Polynomial.splits_iff_card_roots.1 hs |>.symm, h]; rfl
    have h4 : p.natDegree = 0 := by
      rwa [hP, hp.natDegree_map] at h3
    exact hd (Polynomial.eq_one_of_monic_natDegree_zero hp h4)
  have h2 : Complex.normSq (P.coeff 0) < 1 := by
    rw [hprod, map_mul, map_pow, Complex.normSq_neg, Complex.normSq_one, one_pow, one_mul, map_multiset_prod]
    clear hprod hc h1
    generalize P.roots = m at hroot hne
    induction m using Multiset.induction_on with
    | empty => exact absurd rfl hne
    | cons a m ih =>
      rw [Multiset.map_cons, Multiset.prod_cons]
      have ha := hroot a (Multiset.mem_cons_self a m)
      by_cases hm : m = 0
      · simpa [hm] using ha
      · have := ih (fun z hz => hroot z (Multiset.mem_cons_of_mem hz)) hm
        have h5 : 0 ≤ Complex.normSq a := Complex.normSq_nonneg a
        have h6 : 0 ≤ (Multiset.map (Complex.normSq) m).prod :=
          Multiset.prod_nonneg (by
            intro b hb
            obtain ⟨z, -, rfl⟩ := Multiset.mem_map.1 hb
            exact Complex.normSq_nonneg z)
        exact mul_lt_one_of_nonneg_of_lt_one_left h5 ha this.le
  exact absurd h1 (not_le.2 h2)

/-- The minimal polynomial over `ℤ` of a nonzero element has a nonzero constant coefficient. -/
theorem minpoly_coeff_zero_ne_zero {A : Type*} [CommRing A] [IsDomain A] [Algebra.IsIntegral ℤ A] {x : A} (hx : x ≠ 0) :
    (minpoly ℤ x).coeff 0 ≠ 0 := by
  intro h
  have hi : IsIntegral ℤ x := Algebra.IsIntegral.isIntegral x
  obtain ⟨q, hq⟩ := X_dvd_iff.2 h
  have hqm : q.Monic := monic_X.of_mul_monic_left (hq ▸ minpoly.monic hi)
  refine minpoly.aeval_ne_zero_of_dvdNotUnit_minpoly hi hqm ⟨hqm.ne_zero, X, not_isUnit_X, by rw [hq, mul_comm]⟩ ?_
  have h2 : aeval x (minpoly ℤ x) = 0 := minpoly.aeval ℤ x
  rw [hq, map_mul, aeval_X] at h2
  exact (mul_eq_zero.1 h2).resolve_left hx

/-- A ring homomorphism to `ℂ` from an integral extension of `ℤ` without zero divisors is injective. -/
theorem hom_injective {A : Type*} [CommRing A] [IsDomain A] [Algebra.IsIntegral ℤ A] (f : A →+* ℂ) : Function.Injective f := by
  rw [RingHom.injective_iff_ker_eq_bot]
  refine Ideal.eq_bot_of_comap_eq_bot (R := ℤ) ?_
  refine eq_bot_iff.2 fun n hn => ?_
  rw [Ideal.mem_comap, RingHom.mem_ker] at hn
  have h : ((n : ℤ) : ℂ) = 0 := by simpa using hn
  exact_mod_cast h

universe u

/-- **A nonzero algebraic integer has a conjugate of absolute value at least one.** -/
theorem exists_hom_one_le {A : Type u} [CommRing A] [IsDomain A] [CharZero A] [Algebra.IsIntegral ℤ A] {x : A}
    (hx : x ≠ 0) : ∃ σ : A →+* ℂ, 1 ≤ Complex.normSq (σ x) := by
  have hi : IsIntegral ℤ x := Algebra.IsIntegral.isIntegral x
  obtain ⟨z, hz, hz1⟩ := exists_root_one_le (minpoly.monic hi) (minpoly_coeff_zero_ne_zero hx) (minpoly.ne_one ℤ x)
  haveI : FaithfulSMul ℤ A := (faithfulSMul_iff_algebraMap_injective ℤ A).2 (algebraMap ℤ A).injective_int
  let f : Algebra.adjoin ℤ {x} →ₐ[ℤ] ℂ :=
    (AdjoinRoot.liftAlgHom (minpoly ℤ x) (Algebra.ofId ℤ ℂ) z (by rwa [aeval_def] at hz)).comp (minpoly.equivAdjoin hi).symm.toAlgHom
  have hfx : f ⟨x, Algebra.self_mem_adjoin_singleton ℤ x⟩ = z := by
    have h : (minpoly.equivAdjoin hi) (AdjoinRoot.root (minpoly ℤ x)) = ⟨x, Algebra.self_mem_adjoin_singleton ℤ x⟩ := by
      apply Subtype.ext
      simp [minpoly.equivAdjoin, AdjoinRoot.Minpoly.toAdjoin, AdjoinRoot.liftAlgHom_root]
    have h2 := (minpoly.equivAdjoin hi).symm_apply_apply (AdjoinRoot.root (minpoly ℤ x))
    rw [h] at h2
    change AdjoinRoot.liftAlgHom (minpoly ℤ x) (Algebra.ofId ℤ ℂ) z (by rwa [aeval_def] at hz) ((minpoly.equivAdjoin hi).symm ⟨x, _⟩) = z
    rw [h2]; exact AdjoinRoot.liftAlgHom_root _ _ _ _
  haveI : Algebra.IsIntegral ℤ (Algebra.adjoin ℤ {x}) := ⟨fun b =>
    (isIntegral_algHom_iff (Algebra.adjoin ℤ {x}).val Subtype.val_injective).1 (Algebra.IsIntegral.isIntegral (b : A))⟩
  letI : Algebra (Algebra.adjoin ℤ {x}) ℂ := f.toRingHom.toAlgebra
  haveI : FaithfulSMul (Algebra.adjoin ℤ {x}) ℂ :=
    (faithfulSMul_iff_algebraMap_injective _ _).2 (hom_injective f.toRingHom)
  haveI : Algebra.IsIntegral (Algebra.adjoin ℤ {x}) A := Algebra.IsIntegral.tower_top (R := ℤ)
  let g : A →ₐ[Algebra.adjoin ℤ {x}] ℂ := IsAlgClosed.lift
  refine ⟨g.toRingHom, ?_⟩
  have hg : g x = z := by
    have := g.commutes ⟨x, Algebra.self_mem_adjoin_singleton ℤ x⟩
    exact this.trans hfx
  change 1 ≤ Complex.normSq (g x)
  rw [hg]
  exact hz1

end MathlibExt.BraidThreeDimThree
