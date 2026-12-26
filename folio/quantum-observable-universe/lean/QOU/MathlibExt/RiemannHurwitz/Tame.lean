import QOU.MathlibExt.RiemannHurwitz.ExtendedIdeal
import Mathlib.RingTheory.DedekindDomain.Different
import Mathlib.Dynamics.Newton
import Mathlib.FieldTheory.PrimitiveElement
import Mathlib.RingTheory.UniqueFactorizationDomain.Multiplicity

/-!
# The different at a tamely ramified prime

Let `B / A` be a finite extension of Dedekind domains, `P` a prime of `B` over `p` with
ramification index `e` and separable residue field extension. Mathlib proves `P^(e-1) ∣ 𝔇`
(`pow_sub_one_dvd_differentIdeal`). When `e` is not zero in `A / p` (tame ramification),
`P^e ∤ 𝔇` (`not_pow_dvd_differentIdeal_of_tame`), so `P` occurs in `𝔇` exactly `e - 1` times.

The proof finds `x ∈ B` with `x ∈ Q` (where `pB = P^e Q`) and `Tr(x) ∉ p`. In `T = B / P^e` the
residue field `B / P` lifts to a subfield (Newton's method on a primitive element,
`exists_algHom_of_nilpotent_ker`), over which `T` has dimension `e`, so the trace of `T` over
`A / p` restricted to that subfield is `e` times the residue trace, which is nonzero.

In the language of divisors, the coefficient of `P` in the divisor of the different is at least
`e - 1` (`le_divOfIdeal_differentIdeal`), with equality at a tame prime
(`divOfIdeal_differentIdeal_of_tame`).
-/

set_option autoImplicit false

open Ideal Polynomial IsDedekindDomain
open scoped nonZeroDivisors

namespace RiemannRoch

section residue

variable {κ κ' T : Type*} [Field κ] [Field κ'] [CommRing T] [Algebra κ κ'] [Algebra κ T]
  [FiniteDimensional κ κ'] [Algebra.IsSeparable κ κ']

/-- **A separable residue field lifts.** If `π : T → κ'` is onto a finite separable extension
of `κ` with nilpotent kernel, `κ'` embeds in `T` over `κ`. -/
theorem exists_algHom_of_nilpotent_ker (π : T →ₐ[κ] κ') (hπ : Function.Surjective π)
    (hN : ∀ t, π t = 0 → IsNilpotent t) : Nonempty (κ' →ₐ[κ] T) := by
  let pb := Field.powerBasisOfFiniteOfSeparable κ κ'
  obtain ⟨x, hx⟩ := hπ pb.gen
  have hunit : ∀ u : T, π u ≠ 0 → IsUnit u := by
    intro u hu
    obtain ⟨v, hv⟩ := hπ (π u)⁻¹
    have h1 : π (u * v - 1) = 0 := by
      rw [map_sub, map_mul, hv, mul_inv_cancel₀ hu, map_one, sub_self]
    have h2 := (hN _ h1).isUnit_one_add
    rw [add_sub_cancel] at h2
    exact isUnit_of_mul_isUnit_left h2
  have hf : (minpoly κ pb.gen).Separable := Algebra.IsSeparable.isSeparable κ pb.gen
  obtain ⟨r, -, hr⟩ := (existsUnique_nilpotent_sub_and_aeval_eq_zero (x := x)
    (P := minpoly κ pb.gen) (hN _ (by rw [← Polynomial.aeval_algHom_apply, hx, minpoly.aeval]))
    (hunit _ (by
      rw [← Polynomial.aeval_algHom_apply, hx]
      exact hf.aeval_derivative_ne_zero (minpoly.aeval κ _)))).exists
  exact ⟨pb.lift r hr⟩

/-- If moreover `dim_κ T = m · [κ' : κ]` with `m ≠ 0` in `κ`, the trace of `T` over `κ` is not
identically zero. -/
theorem exists_trace_ne_zero_of_nilpotent_ker [Module.Finite κ T] (π : T →ₐ[κ] κ')
    (hπ : Function.Surjective π) (hN : ∀ t, π t = 0 → IsNilpotent t) (m : ℕ)
    (hm : Module.finrank κ T = m * Module.finrank κ κ') (hm0 : (m : κ) ≠ 0) :
    ∃ t : T, Algebra.trace κ T t ≠ 0 := by
  obtain ⟨φ⟩ := exists_algHom_of_nilpotent_ker π hπ hN
  letI : Algebra κ' T := φ.toRingHom.toAlgebra
  haveI : IsScalarTower κ κ' T := IsScalarTower.of_algebraMap_eq fun c => (φ.commutes c).symm
  haveI : Module.Finite κ' T := Module.Finite.of_restrictScalars_finite κ κ' T
  have hT : Module.finrank κ' T = m := by
    have h := Module.finrank_mul_finrank κ κ' T
    rw [hm, mul_comm m] at h
    exact Nat.eq_of_mul_eq_mul_left Module.finrank_pos h
  obtain ⟨z, hz⟩ : ∃ z, Algebra.trace κ κ' z ≠ 0 := by
    simpa [LinearMap.ext_iff] using Algebra.trace_ne_zero κ κ'
  refine ⟨algebraMap κ' T z, ?_⟩
  rw [← Algebra.trace_trace (S := κ'), Algebra.trace_algebraMap, hT, map_nsmul, nsmul_eq_mul]
  exact mul_ne_zero hm0 hz

end residue

section dedekind

variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B] [IsDedekindDomain A]
  [IsDedekindDomain B] [NoZeroSMulDivisors A B] [Module.Finite A B]

attribute [local instance] FractionRing.liftAlgebra FractionRing.isScalarTower_liftAlgebra
  Ideal.Quotient.field

/-- **The different at a tame prime.** If `P` lies over `p ≠ 0` with separable residue field
extension and ramification index `e` not zero in `A / p`, then `P^e ∤ 𝔇`. -/
theorem not_pow_dvd_differentIdeal_of_tame
    [Algebra.IsSeparable (FractionRing A) (FractionRing B)]
    {p : Ideal A} [p.IsMaximal] (hp : p ≠ ⊥) (P : Ideal B) [P.IsMaximal] [P.LiesOver p]
    [Algebra.IsSeparable (A ⧸ p) (B ⧸ P)]
    (he : ((ramificationIdx (algebraMap A B) p P : ℕ) : A ⧸ p) ≠ 0) :
    ¬ P ^ ramificationIdx (algebraMap A B) p P ∣ differentIdeal A B := by
  set e := ramificationIdx (algebraMap A B) p P with he_def
  have hpB : p.map (algebraMap A B) ≠ ⊥ :=
    (Ideal.map_eq_bot_iff_of_injective (FaithfulSMul.algebraMap_injective A B)).not.mpr hp
  have he0 : e ≠ 0 := fun h => he (by rw [h, Nat.cast_zero])
  have hP0 : P ≠ ⊥ := by
    rintro rfl
    apply he0
    rw [he_def]
    exact ramificationIdx_of_not_le fun h => hpB (le_bot_iff.1 h)
  obtain ⟨Q, hQ⟩ : P ^ e ∣ p.map (algebraMap A B) := Ideal.dvd_iff_le.2 le_pow_ramificationIdx
  have hfin : FiniteMultiplicity P (p.map (algebraMap A B)) :=
    FiniteMultiplicity.of_not_isUnit (by rw [Ideal.isUnit_iff]; exact IsMaximal.ne_top ‹_›) hpB
  have hnot : ¬ P ^ (e + 1) ∣ p.map (algebraMap A B) :=
    hfin.not_pow_dvd_of_multiplicity_lt (by
      rw [← IsDedekindDomain.ramificationIdx_eq_multiplicity hpB inferInstance]; omega)
  have hQP : ¬ Q ≤ P := fun h => hnot (by
    rw [hQ, pow_succ, mul_comm (P ^ e) P, mul_comm (P ^ e) Q]
    exact mul_dvd_mul_right (Ideal.dvd_iff_le.2 h) _)
  have hcop : IsCoprime (P ^ e) Q := by
    refine IsCoprime.pow_left ?_
    rw [Ideal.isCoprime_iff_sup_eq]
    by_contra h
    have h2 := ‹P.IsMaximal›.eq_of_le h le_sup_left
    exact hQP (h2 ▸ le_sup_right)
  letI : Algebra (A ⧸ p) (B ⧸ Q) := Ideal.Quotient.algebraQuotientOfLEComap (by
      rw [← Ideal.map_le_iff_le_comap, hQ]; exact Ideal.mul_le_left)
  letI : Algebra (A ⧸ p) (B ⧸ P ^ e) := Ideal.Quotient.algebraQuotientOfLEComap (by
      rw [← Ideal.map_le_iff_le_comap, hQ]; exact Ideal.mul_le_right)
  haveI : IsScalarTower A (A ⧸ p) (B ⧸ Q) := .of_algebraMap_eq' rfl
  haveI : IsScalarTower A (A ⧸ p) (B ⧸ P ^ e) := .of_algebraMap_eq' rfl
  haveI : Module.Finite (A ⧸ p) (B ⧸ Q) :=
    Module.Finite.of_restrictScalars_finite A (A ⧸ p) (B ⧸ Q)
  haveI : Module.Finite (A ⧸ p) (B ⧸ P ^ e) :=
    Module.Finite.of_restrictScalars_finite A (A ⧸ p) (B ⧸ P ^ e)
  let eqv : (B ⧸ p.map (algebraMap A B)) ≃ₐ[A ⧸ p] ((B ⧸ P ^ e) × B ⧸ Q) :=
    { __ := (Ideal.quotEquivOfEq hQ).trans (Ideal.quotientMulEquivQuotientProd (P ^ e) Q hcop),
      commutes' := Quotient.ind fun _ ↦ rfl }
  let π : (B ⧸ P ^ e) →ₐ[A ⧸ p] (B ⧸ P) :=
    { Ideal.Quotient.factor (Ideal.pow_le_self he0) with commutes' := Quotient.ind fun _ => rfl }
  have hπ : Function.Surjective π := Ideal.Quotient.factor_surjective (Ideal.pow_le_self he0)
  have hN : ∀ t, π t = 0 → IsNilpotent t := by
    intro t ht
    obtain ⟨b, rfl⟩ := Ideal.Quotient.mk_surjective t
    have hb : b ∈ P := Ideal.Quotient.eq_zero_iff_mem.1 ht
    exact ⟨e, by rw [← map_pow, Ideal.Quotient.eq_zero_iff_mem]; exact Ideal.pow_mem_pow hb e⟩
  have hdim : Module.finrank (A ⧸ p) (B ⧸ P ^ e) = e * Module.finrank (A ⧸ p) (B ⧸ P) :=
    finrank_prime_pow_ramificationIdx p P hP0 he0
  obtain ⟨t, ht⟩ := exists_trace_ne_zero_of_nilpotent_ker π hπ hN e hdim he
  obtain ⟨y, hy⟩ := Ideal.Quotient.mk_surjective (eqv.symm (t, 0))
  refine not_dvd_differentIdeal_of_intTrace_not_mem A (P ^ e) Q hQ.symm y ?_ ?_
  · simpa [eqv, Ideal.Quotient.eq_zero_iff_mem] using congr((eqv $hy).2)
  · rw [← Ideal.Quotient.eq_zero_iff_mem, ← Algebra.trace_quotient_eq_of_isDedekindDomain,
      hy, Algebra.trace_eq_of_algEquiv, Algebra.trace_prod_apply]
    simpa

/-- The coefficient of a prime in the divisor of an ideal is its multiplicity. -/
theorem pow_dvd_iff_le_divOfIdeal {R : Type*} [CommRing R] [IsDedekindDomain R] {J : Ideal R}
    (hJ : J ≠ ⊥) (v : HeightOneSpectrum R) (n : ℕ) :
    v.asIdeal ^ n ∣ J ↔ (n : ℤ) ≤ divOfIdeal J v := by
  have hJ' : ((J : FractionalIdeal R⁰ (FractionRing R))) = chartIdeal (-divOfIdeal J) := by
    rw [chartIdeal_neg, chartIdeal_divOfIdeal hJ, inv_inv]
  have hv : ((v.asIdeal ^ n : Ideal R) : FractionalIdeal R⁰ (FractionRing R)) =
      chartIdeal (Finsupp.single v (-(n : ℤ))) := by
    rw [chartIdeal_single, neg_neg, zpow_natCast, FractionalIdeal.coeIdeal_pow]
  rw [Ideal.dvd_iff_le, ← FractionalIdeal.coeIdeal_le_coeIdeal (FractionRing R), hJ', hv,
    chartIdeal_le_iff]
  constructor
  · intro h
    have := h v
    simp only [Finsupp.coe_neg, Pi.neg_apply, Finsupp.single_eq_same] at this
    omega
  · intro h w
    simp only [Finsupp.coe_neg, Pi.neg_apply]
    rcases eq_or_ne w v with rfl | hw
    · rw [Finsupp.single_eq_same]; omega
    · rw [Finsupp.single_eq_of_ne hw]
      have := divOfIdeal_nonneg J w
      simp only [Finsupp.coe_zero, Pi.zero_apply] at this
      omega

/-- **The different is at least `e - 1` at every prime.** -/
theorem le_divOfIdeal_differentIdeal
    [Algebra.IsSeparable (FractionRing A) (FractionRing B)]
    (v : HeightOneSpectrum A) (P : HeightOneSpectrum B) :
    (ramificationIdx (algebraMap A B) v.asIdeal P.asIdeal : ℤ) - 1 ≤
      divOfIdeal (differentIdeal A B) P := by
  haveI := v.isMaximal
  have h := pow_sub_one_dvd_differentIdeal A (p := v.asIdeal) P.asIdeal
    (ramificationIdx (algebraMap A B) v.asIdeal P.asIdeal) v.ne_bot
    (Ideal.dvd_iff_le.2 le_pow_ramificationIdx)
  have h2 := (pow_dvd_iff_le_divOfIdeal differentIdeal_ne_bot P _).1 h
  have h3 := divOfIdeal_nonneg (differentIdeal A B) P
  simp only [Finsupp.coe_zero, Pi.zero_apply] at h3
  omega

/-- **The different at a tame prime.** If `P` lies over `v`, with separable residue field
extension and ramification index `e ≠ 0` in the residue field of `v`, the coefficient of `P` in
the divisor of the different is `e - 1`. -/
theorem divOfIdeal_differentIdeal_of_tame
    [Algebra.IsSeparable (FractionRing A) (FractionRing B)]
    (v : HeightOneSpectrum A) (P : HeightOneSpectrum B) [P.asIdeal.LiesOver v.asIdeal]
    [Algebra.IsSeparable (A ⧸ v.asIdeal) (B ⧸ P.asIdeal)]
    (he : ((ramificationIdx (algebraMap A B) v.asIdeal P.asIdeal : ℕ) : A ⧸ v.asIdeal) ≠ 0) :
    divOfIdeal (differentIdeal A B) P =
      (ramificationIdx (algebraMap A B) v.asIdeal P.asIdeal : ℤ) - 1 := by
  haveI := v.isMaximal
  haveI : P.asIdeal.IsMaximal := P.isMaximal
  have h1 := le_divOfIdeal_differentIdeal v P
  have h2 := not_pow_dvd_differentIdeal_of_tame v.ne_bot P.asIdeal he
  rw [pow_dvd_iff_le_divOfIdeal differentIdeal_ne_bot] at h2
  omega

end dedekind

end RiemannRoch
