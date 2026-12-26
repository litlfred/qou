import QOU.MathlibExt.Plucker.Places
import QOU.MathlibExt.RiemannHurwitz.FunctionField
import QOU.MathlibExt.RiemannHurwitz.Galois
import QOU.MathlibExt.FunctionFieldGenus.Rational

/-!
# Orders in an extension, and the different in characteristic `0`

Let `B / A` be a finite extension of Dedekind domains, with fraction fields `L / K`.

* `Plucker.conorm_apply`: the conorm of `D` at `P` is `e(P) D(v)`, `v` the prime under `P`.
* `Plucker.extended_spanSingleton`: `(a) B = (a)`.
* `Plucker.ord_algebraMap`: **`ord_P a = e(P) ord_v a`** for `a ∈ K`.
* `divOfIdeal_differentIdeal_charZero`: over a perfect field `k` of characteristic `0` with
  finite residue fields, the different has exponent `e(P) - 1` at every `P`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Ideal nonZeroDivisors FractionalIdeal

namespace RiemannRoch

variable {k : Type*} [Field k]
variable {A : Type*} [CommRing A] [IsDedekindDomain A] [Algebra k A]
variable {B : Type*} [CommRing B] [IsDedekindDomain B] [Algebra k B]
variable [Algebra A B] [IsScalarTower k A B] [NoZeroSMulDivisors A B] [Module.Finite A B]

namespace Plucker

theorem liftPrime_apply_self (P : HeightOneSpectrum B) :
    liftPrime (below A P) P = ramificationIdx (algebraMap A B) (below A P).asIdeal P.asIdeal := by
  have hP : P.asIdeal ∈ primesOverFinset (below A P).asIdeal B :=
    (mem_primesOverFinset_iff _ P).2 rfl
  rw [liftPrime, Finsupp.finset_sum_apply,
    Finset.sum_eq_single_of_mem ⟨P.asIdeal, hP⟩ (Finset.mem_attach _ _)]
  · have : factorPrime (below A P) ⟨P.asIdeal, hP⟩ = P := HeightOneSpectrum.ext rfl
    rw [this, Finsupp.single_eq_same]
  · intro Q _ hQ
    refine Finsupp.single_eq_of_ne fun h => hQ ?_
    exact Subtype.ext (congrArg HeightOneSpectrum.asIdeal h).symm

theorem liftPrime_apply_of_ne (v : HeightOneSpectrum A) (P : HeightOneSpectrum B)
    (h : below A P ≠ v) : liftPrime v P = 0 := by
  rw [liftPrime, Finsupp.finset_sum_apply]
  refine Finset.sum_eq_zero fun Q _ => Finsupp.single_eq_of_ne fun hQ => h ?_
  rw [hQ]
  exact (mem_primesOverFinset_iff v _).1 Q.2

/-- **The conorm at a prime.** -/
theorem conorm_apply (D : HeightOneSpectrum A →₀ ℤ) (P : HeightOneSpectrum B) :
    conorm (B := B) D P =
      D (below A P) * ramificationIdx (algebraMap A B) (below A P).asIdeal P.asIdeal := by
  rw [conorm, Finsupp.sum, Finsupp.finset_sum_apply]
  by_cases hs : below A P ∈ D.support
  · rw [Finset.sum_eq_single_of_mem _ hs]
    · rw [Finsupp.smul_apply, liftPrime_apply_self, smul_eq_mul]
    · intro v _ hv
      rw [Finsupp.smul_apply, liftPrime_apply_of_ne v P (Ne.symm hv), smul_zero]
  · rw [Finsupp.notMem_support_iff.1 hs, zero_mul]
    refine Finset.sum_eq_zero fun v hv => ?_
    rw [Finsupp.smul_apply, liftPrime_apply_of_ne v P (fun h => hs (h ▸ hv)), smul_zero]

variable (K L : Type*) [Field K] [Field L] [Algebra A K] [IsFractionRing A K] [Algebra B L]
  [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]

theorem extended_spanSingleton (a : K) :
    extendedHomₐ A K L B (spanSingleton A⁰ a) = spanSingleton B⁰ (algebraMap K L a) := by
  obtain ⟨r, s, hs, rfl⟩ := IsFractionRing.div_surjective (A := A) a
  have hs0 : s ≠ 0 := nonZeroDivisors.ne_zero hs
  have hsK : algebraMap A K s ≠ 0 := by
    rw [ne_eq, map_eq_zero_iff _ (IsFractionRing.injective A K)]; exact hs0
  have key : ∀ t : A, extendedHomₐ A K L B (spanSingleton A⁰ (algebraMap A K t)) =
      spanSingleton B⁰ (algebraMap A L t) := by
    intro t
    rw [← coeIdeal_span_singleton, extended_coeIdeal, Ideal.map_span, Set.image_singleton,
      coeIdeal_span_singleton, ← IsScalarTower.algebraMap_apply]
  rw [div_eq_mul_inv, ← spanSingleton_mul_spanSingleton, ← spanSingleton_inv, map_mul,
    map_inv₀, key, key, spanSingleton_inv, spanSingleton_mul_spanSingleton, map_mul, map_inv₀,
    ← IsScalarTower.algebraMap_apply, ← IsScalarTower.algebraMap_apply]

/-- **Orders in an extension.** `ord_P a = e(P | v) ord_v a`, `v` the prime under `P`. -/
theorem ord_algebraMap (P : HeightOneSpectrum B) {a : K} (ha : a ≠ 0) :
    ord L P (algebraMap K L a) =
      ramificationIdx (algebraMap A B) (below A P).asIdeal P.asIdeal * ord K (below A P) a := by
  have hI : spanSingleton A⁰ a ≠ 0 := spanSingleton_ne_zero' ha
  have h1 := extended_chartIdeal (A := A) (B := B) K L
    (divOf (spanSingleton A⁰ a))
  rw [chartIdeal_divOf hI, extended_spanSingleton] at h1
  have h2 := congrArg (fun I => FractionalIdeal.count L P I) h1
  simp only at h2
  rw [count_chartIdeal, conorm_apply, divOf_apply] at h2
  unfold ord
  rw [h2]
  ring

end Plucker

variable (K L : Type*) [Field K] [Field L] [Algebra A K] [IsFractionRing A K] [Algebra B L]
  [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]

/-- **The different in characteristic `0`.** Every prime is tame, so the different has exponent
`e(P) - 1` at `P`. -/
theorem divOfIdeal_differentIdeal_charZero [PerfectField k] [CharZero k] [FiniteDimensional K L]
    [Algebra.IsSeparable K L] [∀ P : HeightOneSpectrum B, FiniteDimensional k (B ⧸ P.asIdeal)]
    (P : HeightOneSpectrum B) :
    divOfIdeal (differentIdeal A B) P =
      (ramificationIdx (algebraMap A B) (below A P).asIdeal P.asIdeal : ℤ) - 1 := by
  haveI := isSeparable_fractionRing (A := A) (B := B) K L
  set w := below A P with hw_def
  haveI := w.isMaximal
  haveI : P.asIdeal.IsMaximal := P.isMaximal
  letI : Field (A ⧸ w.asIdeal) := Ideal.Quotient.field _
  letI : Field (B ⧸ P.asIdeal) := Ideal.Quotient.field _
  haveI : IsScalarTower k (A ⧸ w.asIdeal) (B ⧸ P.asIdeal) :=
    IsScalarTower.of_algebraMap_eq fun c => by
      change _ = Ideal.Quotient.mk P.asIdeal (algebraMap A B (algebraMap k A c))
      rw [← IsScalarTower.algebraMap_apply k A B]
      rfl
  haveI : Algebra.IsSeparable k (B ⧸ P.asIdeal) := inferInstance
  haveI : Algebra.IsSeparable (A ⧸ w.asIdeal) (B ⧸ P.asIdeal) :=
    Algebra.isSeparable_tower_top_of_isSeparable k _ _
  have he0 : ramificationIdx (algebraMap A B) w.asIdeal P.asIdeal ≠ 0 :=
    Ideal.IsDedekindDomain.ramificationIdx_ne_zero_of_liesOver P.asIdeal w.ne_bot
  have he : ((ramificationIdx (algebraMap A B) w.asIdeal P.asIdeal : ℕ) : A ⧸ w.asIdeal) ≠ 0 := by
    rw [← map_natCast (algebraMap k (A ⧸ w.asIdeal))]
    exact (_root_.map_ne_zero _).2 (Nat.cast_ne_zero.2 he0)
  exact divOfIdeal_differentIdeal_of_tame w P he

end RiemannRoch
