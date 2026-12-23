import QOU.MathlibExt.RiemannHurwitz.Conorm
import QOU.MathlibExt.RiemannRoch.DivisorOrder
import Mathlib.RingTheory.FractionalIdeal.Extended
import Mathlib.RingTheory.DedekindDomain.Factorization

/-!
# Extending the fractional ideal of a divisor

For `A ⊆ B` Dedekind with fraction fields `K ⊆ L`, the fractional ideal `I(D) = ∏ v^(-D v)` of a
divisor on `A` extends to `I(conorm D)` (`extended_chartIdeal`), and every nonzero fractional ideal
is `I(D)` for some divisor `D` (`exists_chartIdeal_eq`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Ideal UniqueFactorizationMonoid FractionalIdeal IsLocalization
open scoped nonZeroDivisors

namespace RiemannRoch

section chartIdeal

variable {R : Type*} [CommRing R] [IsDedekindDomain R] {K : Type*} [Field K] [Algebra R K]
  [IsFractionRing R K]

theorem chartIdeal_zero : chartIdeal (K := K) (0 : HeightOneSpectrum R →₀ ℤ) = 1 :=
  Finsupp.prod_zero_index

theorem chartIdeal_sum {ι : Type*} (s : Finset ι) (f : ι → HeightOneSpectrum R →₀ ℤ) :
    chartIdeal (K := K) (∑ i ∈ s, f i) = ∏ i ∈ s, chartIdeal (f i) := by
  induction s using Finset.cons_induction with
  | empty => exact chartIdeal_zero
  | cons a s ha ih => rw [Finset.sum_cons, Finset.prod_cons, chartIdeal_add, ih]

theorem chartIdeal_neg (E : HeightOneSpectrum R →₀ ℤ) :
    chartIdeal (K := K) (-E) = (chartIdeal E)⁻¹ := by
  refine (eq_inv_of_mul_eq_one_left ?_).symm.trans rfl |>.symm
  rw [← chartIdeal_add, neg_add_cancel, chartIdeal_zero]

/-- A nonzero ideal is `I(-D)` for an effective `D`. -/
theorem exists_chartIdeal_eq_coeIdeal {J : Ideal R} (hJ : J ≠ ⊥) :
    ∃ D : HeightOneSpectrum R →₀ ℤ, chartIdeal (K := K) D = J := by
  have key : ∀ s : Multiset (Ideal R), (∀ p ∈ s, Prime p) →
      ∃ D : HeightOneSpectrum R →₀ ℤ, chartIdeal (K := K) D = ((s.prod : Ideal R) : FractionalIdeal R⁰ K) := by
    intro s
    induction s using Multiset.induction_on with
    | empty => intro _; exact ⟨0, by rw [chartIdeal_zero, Multiset.prod_zero, Ideal.one_eq_top, coeIdeal_top]⟩
    | cons p s ih =>
      intro hs
      obtain ⟨D, hD⟩ := ih fun q hq => hs q (Multiset.mem_cons_of_mem hq)
      have hp := hs p (Multiset.mem_cons_self p s)
      let v : HeightOneSpectrum R := ⟨p, Ideal.isPrime_of_prime hp, hp.ne_zero⟩
      refine ⟨Finsupp.single v (-1) + D, ?_⟩
      rw [chartIdeal_add, hD, chartIdeal_single, neg_neg, zpow_one, Multiset.prod_cons, coeIdeal_mul]
  obtain ⟨D, hD⟩ := key (factors J) fun p hp => prime_of_factor p hp
  refine ⟨D, hD.trans ?_⟩
  rw [associated_iff_eq.1 (factors_prod hJ)]

/-- **Every nonzero fractional ideal is the ideal of a divisor.** -/
theorem exists_chartIdeal_eq {I : FractionalIdeal R⁰ K} (hI : I ≠ 0) :
    ∃ D : HeightOneSpectrum R →₀ ℤ, chartIdeal (K := K) D = I := by
  obtain ⟨a, J, ha, rfl⟩ := exists_eq_spanSingleton_mul I
  have hJ : J ≠ ⊥ := by
    rintro rfl
    exact hI (by rw [coeIdeal_bot, mul_zero])
  have hA : Ideal.span {a} ≠ ⊥ := by rwa [ne_eq, Ideal.span_singleton_eq_bot]
  obtain ⟨D₁, h₁⟩ := exists_chartIdeal_eq_coeIdeal (K := K) hJ
  obtain ⟨D₂, h₂⟩ := exists_chartIdeal_eq_coeIdeal (K := K) hA
  refine ⟨-D₂ + D₁, ?_⟩
  rw [chartIdeal_add, chartIdeal_neg, h₁, h₂, coeIdeal_span_singleton, spanSingleton_inv]

end chartIdeal

section extension

variable {k : Type*} [Field k]
variable {A : Type*} [CommRing A] [IsDedekindDomain A] [Algebra k A]
variable {B : Type*} [CommRing B] [IsDedekindDomain B] [Algebra k B]
variable [Algebra A B] [IsScalarTower k A B] [NoZeroSMulDivisors A B] [Module.Finite A B]
variable (K L : Type*) [Field K] [Field L] [Algebra A K] [IsFractionRing A K] [Algebra B L]
  [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]

theorem extended_coeIdeal (p : Ideal A) :
    extendedHomₐ A K L B (p : FractionalIdeal A⁰ K) = (p.map (algebraMap A B) : FractionalIdeal B⁰ L) := by
  apply coeToSubmodule_injective
  change ((extended L _ (p : FractionalIdeal A⁰ K) : FractionalIdeal B⁰ L) : Submodule B L) =
    ((p.map (algebraMap A B) : FractionalIdeal B⁰ L) : Submodule B L)
  rw [coe_extended_eq_span, coe_coeIdeal, Ideal.map, coeSubmodule_span]
  have hs : ((p : FractionalIdeal A⁰ K) : Set K) = (coeSubmodule K p : Set K) := by
    rw [← coe_coeIdeal]; rfl
  rw [hs]
  congr 1
  ext x
  simp only [Set.mem_image, SetLike.mem_coe, IsLocalization.mem_coeSubmodule]
  constructor
  · rintro ⟨y, ⟨a, ha, rfl⟩, rfl⟩
    exact ⟨algebraMap A B a, ⟨a, ha, rfl⟩, by rw [IsLocalization.map_eq]⟩
  · rintro ⟨y, ⟨a, ha, rfl⟩, rfl⟩
    exact ⟨algebraMap A K a, ⟨a, ha, rfl⟩, by rw [IsLocalization.map_eq]⟩

theorem primesOver_toFinset (v : HeightOneSpectrum A) :
    (v.asIdeal.primesOver B).toFinset = primesOverFinset v.asIdeal B := by
  haveI := v.isMaximal
  ext P
  rw [Set.mem_toFinset, ← coe_primesOverFinset v.ne_bot B, Finset.mem_coe]

theorem extended_prime (v : HeightOneSpectrum A) :
    extendedHomₐ A K L B (v.asIdeal : FractionalIdeal A⁰ K) =
      ∏ P ∈ (primesOverFinset v.asIdeal B).attach,
        ((P.1 : FractionalIdeal B⁰ L) ^ ramificationIdx (algebraMap A B) v.asIdeal P.1) := by
  haveI := v.isMaximal
  haveI : Algebra.IsIntegral A B := Algebra.IsIntegral.of_finite A B
  rw [extended_coeIdeal, Ideal.map_algebraMap_eq_finset_prod_pow v.ne_bot, primesOver_toFinset,
    ← Finset.prod_attach (primesOverFinset v.asIdeal B)]
  generalize (primesOverFinset v.asIdeal B).attach = s
  induction s using Finset.cons_induction with
  | empty => rw [Finset.prod_empty, Finset.prod_empty, Ideal.one_eq_top, coeIdeal_top]
  | cons a s ha ih => rw [Finset.prod_cons, Finset.prod_cons, coeIdeal_mul, ih, coeIdeal_pow]

/-- **The ideal of the conorm.** `I(D) B = I(conorm D)`. -/
theorem extended_chartIdeal (D : HeightOneSpectrum A →₀ ℤ) :
    extendedHomₐ A K L B (chartIdeal (K := K) D) = chartIdeal (K := L) (conorm (B := B) D) := by
  induction D using Finsupp.induction_linear with
  | zero => rw [conorm_zero, chartIdeal_zero, chartIdeal_zero, map_one]
  | add D D' h h' => rw [chartIdeal_add, map_mul, h, h', conorm_add, chartIdeal_add]
  | single v n =>
    rw [chartIdeal_single, map_zpow₀, extended_prime, conorm_single, liftPrime, Finset.smul_sum,
      chartIdeal_sum, ← Finset.prod_zpow]
    refine Finset.prod_congr rfl fun P _ => ?_
    rw [Finsupp.smul_single, chartIdeal_single, smul_eq_mul, ← zpow_natCast, ← zpow_mul]
    simp only [factorPrime]
    ring_nf

end extension

end RiemannRoch
