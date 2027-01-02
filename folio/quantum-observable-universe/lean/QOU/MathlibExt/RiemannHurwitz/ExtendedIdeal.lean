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

open _root_.IsDedekindDomain Ideal UniqueFactorizationMonoid FractionalIdeal IsLocalization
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


/-- A prime factor of an ideal, as a point of the spectrum. -/
noncomputable def factorSpec (J : Ideal R) (p : {p // p ∈ factors J}) : HeightOneSpectrum R where
  asIdeal := p.1
  isPrime := Ideal.isPrime_of_prime (prime_of_factor _ p.2)
  ne_bot := (prime_of_factor _ p.2).ne_zero

/-- The divisor `Σ_{p ∣ J} p` of an ideal, with multiplicity. -/
noncomputable def divOfIdeal (J : Ideal R) : HeightOneSpectrum R →₀ ℤ :=
  ((factors J).attach.map fun p => Finsupp.single (factorSpec J p) (1 : ℤ)).sum

theorem chartIdeal_neg_sum (t : Multiset (HeightOneSpectrum R)) :
    chartIdeal (K := K) (-(t.map fun v => Finsupp.single v (1 : ℤ)).sum) =
      ((t.map HeightOneSpectrum.asIdeal).prod : FractionalIdeal R⁰ K) := by
  induction t using Multiset.induction_on with
  | empty => simp only [Multiset.map_zero, Multiset.sum_zero, neg_zero, Multiset.prod_zero,
      Ideal.one_eq_top, coeIdeal_top]; exact chartIdeal_zero
  | cons v t ih =>
    rw [Multiset.map_cons, Multiset.sum_cons, neg_add, chartIdeal_add, ih, Multiset.map_cons,
      Multiset.prod_cons, coeIdeal_mul, ← Finsupp.single_neg, chartIdeal_single, neg_neg, zpow_one]

theorem divOfIdeal_nonneg (J : Ideal R) : 0 ≤ divOfIdeal J := by
  unfold divOfIdeal
  generalize (factors J).attach = t
  induction t using Multiset.induction_on with
  | empty => simp
  | cons a t ih =>
    rw [Multiset.map_cons, Multiset.sum_cons]
    exact add_nonneg (Finsupp.single_nonneg.2 zero_le_one) ih

/-- `I(Σ_{p ∣ J} p) = J⁻¹`. -/
theorem chartIdeal_divOfIdeal {J : Ideal R} (hJ : J ≠ ⊥) :
    chartIdeal (K := K) (divOfIdeal J) = (J : FractionalIdeal R⁰ K)⁻¹ := by
  have h := chartIdeal_neg_sum (K := K) ((factors J).attach.map (factorSpec J))
  rw [Multiset.map_map, Multiset.map_map] at h
  have h1 : (factors J).attach.map (HeightOneSpectrum.asIdeal ∘ factorSpec J) = factors J :=
    Multiset.attach_map_val _
  have h2 : ((factors J).attach.map ((fun v => Finsupp.single v (1 : ℤ)) ∘ factorSpec J)) =
      (factors J).attach.map fun p => Finsupp.single (factorSpec J p) (1 : ℤ) := rfl
  rw [h1, h2, associated_iff_eq.1 (factors_prod hJ), chartIdeal_neg] at h
  rw [divOfIdeal, ← h, inv_inv]

end chartIdeal

section extension

variable {k : Type*} [Field k]
variable {A : Type*} [CommRing A] [IsDedekindDomain A] [Algebra k A]
variable {B : Type*} [CommRing B] [IsDedekindDomain B] [Algebra k B]
variable [Algebra A B] [IsScalarTower k A B] [NoZeroSMulDivisors A B] [Module.Finite A B]
variable (K L : Type*) [Field K] [Field L] [Algebra A K] [IsFractionRing A K] [Algebra B L]
  [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]

theorem extended_coeIdeal (p : Ideal A) :
    extendedHom L B (p : FractionalIdeal A⁰ K) = (p.map (algebraMap A B) : FractionalIdeal B⁰ L) := by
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
    (v.asIdeal.primesOver B).toFinset = IsDedekindDomain.primesOverFinset v.asIdeal B := by
  haveI := v.isMaximal
  ext P
  rw [Set.mem_toFinset, ← IsDedekindDomain.coe_primesOverFinset v.ne_bot B, Finset.mem_coe]

theorem extended_prime (v : HeightOneSpectrum A) :
    extendedHom L B (v.asIdeal : FractionalIdeal A⁰ K) =
      ∏ P ∈ (IsDedekindDomain.primesOverFinset v.asIdeal B).attach,
        ((P.1 : FractionalIdeal B⁰ L) ^ ramificationIdx' v.asIdeal P.1) := by
  haveI := v.isMaximal
  haveI : Algebra.IsIntegral A B := Algebra.IsIntegral.of_finite A B
  rw [extended_coeIdeal, Ideal.map_algebraMap_eq_finset_prod_pow v.ne_bot, primesOver_toFinset,
    ← Finset.prod_attach (IsDedekindDomain.primesOverFinset v.asIdeal B)]
  generalize (IsDedekindDomain.primesOverFinset v.asIdeal B).attach = s
  induction s using Finset.cons_induction with
  | empty => rw [Finset.prod_empty, Finset.prod_empty, Ideal.one_eq_top, coeIdeal_top]
  | cons a s ha ih =>
    haveI := (mem_primesOver v a).1
    haveI := (mem_primesOver v a).2
    rw [Finset.prod_cons, Finset.prod_cons, coeIdeal_mul, ih, coeIdeal_pow,
      ramificationIdx'_eq_ramificationIdx _ _ v.ne_bot]

/-- **The ideal of the conorm.** `I(D) B = I(conorm D)`. -/
theorem extended_chartIdeal (D : HeightOneSpectrum A →₀ ℤ) :
    extendedHom L B (chartIdeal (K := K) D) = chartIdeal (K := L) (conorm (B := B) D) := by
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
