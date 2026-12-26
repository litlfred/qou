import QOU.MathlibExt.RiemannHurwitz.PlaceOrbits

/-!
# Orders in an extension of function fields

* `ord_algebraMap`: for a prime `P` of `B` over `v` and `x ∈ K`, `ord_P x = e(P | v) ord_v x`.
* `pord_algebraMap`: for a Galois extension `E / F` of function fields, a place `P` of `E` over `v`
  and `x ∈ F`, `ord_P x = e_v ord_v x`, with `e_v` the common ramification index over `v`.
* `exists_under`: every place of `F` lies under a place of `E`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain Ideal nonZeroDivisors Polynomial

namespace RiemannRoch

section chart

variable {A : Type*} [CommRing A] [IsDedekindDomain A]
variable {B : Type*} [CommRing B] [IsDedekindDomain B]
variable [Algebra A B] [NoZeroSMulDivisors A B] [Module.Finite A B]

theorem liftPrime_apply_self (P : HeightOneSpectrum B) : liftPrime (below A P) P =
    (ramificationIdx (algebraMap A B) (below A P).asIdeal P.asIdeal : ℤ) := by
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

/-- The coefficient of the conorm at `P` is `e(P | v)` times the coefficient at `v`. -/
theorem conorm_apply (D : HeightOneSpectrum A →₀ ℤ) (P : HeightOneSpectrum B) :
    conorm D P = ramificationIdx (algebraMap A B) (below A P).asIdeal P.asIdeal * D (below A P) := by
  induction D using Finsupp.induction_linear with
  | zero => rw [conorm_zero]; simp
  | add D D' h h' => rw [conorm_add, Finsupp.add_apply, h, h', Finsupp.add_apply, mul_add]
  | single v n =>
    rw [conorm_single, Finsupp.smul_apply, smul_eq_mul]
    by_cases h : below A P = v
    · subst h
      rw [liftPrime_apply_self, Finsupp.single_eq_same, mul_comm]
    · rw [liftPrime_apply_of_ne v P h, Finsupp.single_eq_of_ne h, mul_zero, mul_zero]

variable (K L : Type*) [Field K] [Field L] [Algebra A K] [IsFractionRing A K] [Algebra B L]
  [IsFractionRing B L] [Algebra K L] [Algebra A L] [IsScalarTower A B L] [IsScalarTower A K L]

/-- **Orders in an extension.** `ord_P x = e(P | v) ord_v x`, for `x ∈ K` and `P` over `v`. -/
theorem ord_algebraMap (P : HeightOneSpectrum B) {x : K} (hx : x ≠ 0) :
    ord L P (algebraMap K L x) =
      ramificationIdx (algebraMap A B) (below A P).asIdeal P.asIdeal * ord K (below A P) x := by
  have hI : FractionalIdeal.spanSingleton A⁰ x ≠ 0 := FractionalIdeal.spanSingleton_ne_zero_iff.2 hx
  have h1 := extended_chartIdeal (B := B) K L (divOf (FractionalIdeal.spanSingleton A⁰ x))
  rw [chartIdeal_divOf hI] at h1
  have h2 : FractionalIdeal.extendedHomₐ A K L B (FractionalIdeal.spanSingleton A⁰ x) =
      FractionalIdeal.spanSingleton B⁰ (algebraMap K L x) := by
    have hf : IsLocalization.map L (algebraMap A B)
        (nonZeroDivisors_le_comap_nonZeroDivisors_of_injective _
          (FaithfulSMul.algebraMap_injective A B)) = algebraMap K L := by
      refine IsLocalization.ringHom_ext A⁰ (RingHom.ext fun a => ?_)
      rw [RingHom.comp_apply, IsLocalization.map_eq, RingHom.comp_apply,
        ← IsScalarTower.algebraMap_apply A B L, ← IsScalarTower.algebraMap_apply A K L]
    apply FractionalIdeal.coeToSubmodule_injective
    change ((FractionalIdeal.extended L _ (FractionalIdeal.spanSingleton A⁰ x) :
      FractionalIdeal B⁰ L) : Submodule B L) = _
    rw [FractionalIdeal.coe_extended_eq_span, hf]
    refine Eq.trans ?_ (FractionalIdeal.coe_spanSingleton B⁰ (algebraMap K L x)).symm
    refine le_antisymm (Submodule.span_le.2 ?_) (Submodule.span_le.2 ?_)
    · rintro _ ⟨y, hy, rfl⟩
      obtain ⟨a, rfl⟩ := (FractionalIdeal.mem_spanSingleton A⁰).1 hy
      rw [Algebra.smul_def, map_mul, ← IsScalarTower.algebraMap_apply A K L,
        IsScalarTower.algebraMap_apply A B L, ← Algebra.smul_def]
      exact Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)
    · rintro _ rfl
      exact Submodule.subset_span ⟨x, FractionalIdeal.mem_spanSingleton_self _ _, rfl⟩
  have h3 := congrArg (fun I => divOf I P) (h2.symm.trans h1)
  simp only [divOf_chartIdeal, conorm_apply, divOf_apply] at h3
  unfold ord
  linarith

end chart

section functionField

variable {k : Type*} [Field k] {F : Type*} [Field F] [Algebra k F] [Algebra k[X] F]
  [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F] [IsScalarTower k k[X] F]
  [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
  [Algebra.IsSeparable (RatFunc k) F]
variable {E : Type*} [Field E] [Algebra k E] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]
variable [Algebra F E] [IsScalarTower k F E] [IsScalarTower k[X] F E]
  [IsScalarTower (RatFunc k) F E] [FiniteDimensional F E] [Algebra.IsSeparable F E] [IsGalois F E]

/-- `ord_P x = e_v ord_v x`, for `x ∈ F` and `P` over `v`. -/
theorem pord_algebraMap (P : Place (chart₁ k E) (chart₂ k E)) {x : F} (hx : x ≠ 0) :
    pord P (algebraMap F E x) = placeIdx k F E (under k F P) * pord (under k F P) x := by
  rcases P with P | P
  · refine (ord_algebraMap (A := chart₁ k F) F E P hx).trans ?_
    change _ = (ramificationIdxIn (below (chart₁ k F) P).asIdeal (chart₁ k E) : ℤ) * _
    haveI := (below (chart₁ k F) P).isMaximal
    haveI := P.isPrime
    rw [ramificationIdxIn_eq_ramificationIdx (below (chart₁ k F) P).asIdeal P.asIdeal F E]
    rfl
  · refine (ord_algebraMap (A := chart₂ k F) F E P hx).trans ?_
    change _ = (ramificationIdxIn (below (chart₂ k F) P).asIdeal (chart₂ k E) : ℤ) * _
    haveI := (below (chart₂ k F) P).isMaximal
    haveI := P.isPrime
    rw [ramificationIdxIn_eq_ramificationIdx (below (chart₂ k F) P).asIdeal P.asIdeal F E]
    rfl

variable (E) in
/-- Every place of `F` lies under a place of `E`. -/
theorem exists_under [IsAlgClosed k] (v : Place (chart₁ k F) (chart₂ k F)) :
    ∃ P : Place (chart₁ k E) (chart₂ k E), under k F P = v := by
  have h1 := placeIdx_mul_fibreCard k F E v
  have h2 : 0 < Module.finrank F E := Module.finrank_pos
  have h3 : fibreCard k F E v ≠ 0 := fun h => by rw [h, mul_zero] at h1; omega
  rw [← ncard_fibre] at h3
  exact Set.nonempty_of_ncard_ne_zero h3

end functionField

end RiemannRoch
