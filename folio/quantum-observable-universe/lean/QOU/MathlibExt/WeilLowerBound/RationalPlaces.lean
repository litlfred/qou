import QOU.MathlibExt.WeilLowerBound.TwistedCount
import QOU.MathlibExt.WeilLowerBound.ProjectiveLine
import QOU.MathlibExt.WeilLowerBound.FrobeniusCount

/-!
# Frobenius places as places, and rational places as maximal ideals

Two translations used in the lower bound: the Frobenius places of a Galois automorphism, as a
finite set of places of a Dedekind chart whose degrees add up to `frobCount`
(`exists_places_frob`); and the rational places of a chart, as a finite set of maximal ideals
with `q` residues (`exists_ratIdeals`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open IsDedekindDomain GaloisCount

namespace RiemannRoch

section frob

variable (k : Type*) [Field k] [Fintype k]
variable {A K L B : Type*} [CommRing A] [CommRing B] [Field K] [Field L]
  [Algebra A K] [Algebra B L] [IsFractionRing A K] [IsFractionRing B L]
  [Algebra A B] [Algebra K L] [Algebra A L] [IsScalarTower A K L] [IsScalarTower A B L]
  [IsIntegrallyClosed A] [IsIntegralClosure B A L] [FiniteDimensional K L] [IsGalois K L]
  [Algebra k A] [Algebra k B] [IsScalarTower k A B] [IsDedekindDomain B] [NoZeroSMulDivisors A B]

/-- The Frobenius places of `σ`, as places of `B`, with their degrees adding up to
`frobCount`. `A` must not be a field. -/
theorem exists_places_frob (hA : ¬ (⊥ : Ideal A).IsMaximal) (Ps : Finset (Ideal A))
    (hPs : ∀ P, P ∈ Ps ↔ P.IsMaximal ∧ Nat.card (A ⧸ P) = Fintype.card k) (σ : L ≃ₐ[K] L) :
    ∃ S : Finset (HeightOneSpectrum B), (∀ v, v ∈ S ↔ IsFrobOn (Fintype.card k) σ v.asIdeal) ∧
      ∑ v ∈ S, primeDeg k v = frobCount k B σ := by
  letI := galAction A K L B
  haveI := smulCommClass_galAction A K L B
  haveI := isInvariant_galAction A K L B
  haveI := Algebra.IsInvariant.isIntegral A B (L ≃ₐ[K] L)
  have hT := finite_frob k Ps hPs σ (B := B)
  have hinj : Function.Injective (HeightOneSpectrum.asIdeal (R := B)) :=
    fun v w h => HeightOneSpectrum.ext h
  have hS : {v : HeightOneSpectrum B | IsFrobOn (Fintype.card k) σ v.asIdeal}.Finite :=
    (hT.preimage hinj.injOn).subset fun v hv => ⟨v.isMaximal, hv⟩
  refine ⟨hS.toFinset, fun v => by simp, ?_⟩
  have himg : HeightOneSpectrum.asIdeal '' {v : HeightOneSpectrum B | IsFrobOn (Fintype.card k) σ v.asIdeal} =
      {Q : Ideal B | Q.IsMaximal ∧ IsFrobOn (Fintype.card k) σ Q} := by
    ext Q
    constructor
    · rintro ⟨v, hv, rfl⟩
      exact ⟨v.isMaximal, hv⟩
    · rintro ⟨hQ, hF⟩
      have hne : Q ≠ ⊥ := by
        rintro rfl
        haveI := hQ
        have h := (under_of_isFrobAt (A := A) ((isFrobAt_iff_on (Fintype.card k) σ ⊥).2 hF)).1
        have hinjAB : Function.Injective (algebraMap A B) := by
          rw [injective_iff_map_eq_zero]
          intro a ha
          rw [Algebra.algebraMap_eq_smul_one] at ha
          exact (NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero ha).resolve_right one_ne_zero
        rw [Ideal.under, Ideal.comap_bot_of_injective _ hinjAB] at h
        exact hA h
      exact ⟨⟨Q, hQ.isPrime, hne⟩, hF, rfl⟩
  rw [frobCount, ← himg, finsum_mem_image hinj.injOn,
    finsum_mem_eq_finite_toFinset_sum _ hS]
  rfl

end frob

section rat

/-- An integral extension of a ring with `⊥` not maximal has `⊥` not maximal. -/
theorem bot_not_maximal_of_integral {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    [Algebra.IsIntegral R A] (hinj : Function.Injective (algebraMap R A))
    (hR : ¬ (⊥ : Ideal R).IsMaximal) : ¬ (⊥ : Ideal A).IsMaximal := by
  intro h
  have := Ideal.IsMaximal.under R (⊥ : Ideal A)
  rw [Ideal.under, Ideal.comap_bot_of_injective _ hinj] at this
  exact hR this

variable (k : Type*) [Field k] [Fintype k]

/-- A maximal ideal with residue field `k` lies over one. -/
theorem under_rat {R A : Type*} [CommRing R] [CommRing A] [Algebra R A] [Algebra k R] [Algebra k A]
    [IsScalarTower k R A] [Algebra.IsIntegral R A] (P : Ideal A) [P.IsMaximal]
    (hP : Nat.card (A ⧸ P) = Fintype.card k) :
    (P.under R).IsMaximal ∧ Nat.card (R ⧸ P.under R) = Fintype.card k := by
  haveI : (P.under R).IsMaximal := Ideal.IsMaximal.under R P
  refine ⟨inferInstance, (card_quot_eq_iff k _).2 fun x => ?_⟩
  obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective x
  obtain ⟨c, hc⟩ := (card_quot_eq_iff k P).1 hP (Ideal.Quotient.mk P (algebraMap R A r))
  refine ⟨c, ?_⟩
  change Ideal.Quotient.mk _ (algebraMap k R c) = _
  rw [Ideal.Quotient.eq, Ideal.under, Ideal.mem_comap, map_sub,
    ← IsScalarTower.algebraMap_apply, ← Ideal.Quotient.eq]
  exact hc

/-- Finitely many rational places over a base with finitely many. -/
theorem finite_ratIdeals {R A : Type*} [CommRing R] [CommRing A] [IsDedekindDomain A] [Algebra R A]
    [Algebra k R] [Algebra k A] [IsScalarTower k R A] [NoZeroSMulDivisors R A]
    [Algebra.IsIntegral R A] (Ps : Finset (Ideal R))
    (hPs : ∀ P, P ∈ Ps ↔ P.IsMaximal ∧ Nat.card (R ⧸ P) = Fintype.card k) :
    {P : Ideal A | P.IsMaximal ∧ Nat.card (A ⧸ P) = Fintype.card k}.Finite := by
  have hinjRA : Function.Injective (algebraMap R A) := by
    rw [injective_iff_map_eq_zero]
    intro a ha
    rw [Algebra.algebraMap_eq_smul_one] at ha
    exact (NoZeroSMulDivisors.eq_zero_or_eq_zero_of_smul_eq_zero ha).resolve_right one_ne_zero
  haveI : IsDomain R := Function.Injective.isDomain (algebraMap R A) hinjRA
  refine (Ps.finite_toSet.biUnion (t := fun p => p.primesOver A) fun p hp => ?_).subset ?_
  · haveI := ((hPs p).1 hp).1
    exact _root_.primesOver_finite p A
  · rintro P ⟨hP, hc⟩
    haveI := hP
    exact Set.mem_biUnion ((hPs _).2 (under_rat k P hc)) ⟨hP.isPrime, ⟨rfl⟩⟩

variable {A : Type*} [CommRing A] [IsDedekindDomain A]
  [Algebra k A] [∀ v : HeightOneSpectrum A, FiniteDimensional k (A ⧸ v.asIdeal)]

/-- The rational places of a Dedekind domain that is not a field, as maximal ideals with `q`
residues. -/
theorem exists_ratIdeals (hA : ¬ (⊥ : Ideal A).IsMaximal)
    (hfin : {P : Ideal A | P.IsMaximal ∧ Nat.card (A ⧸ P) = Fintype.card k}.Finite) :
    ∃ Ps : Finset (Ideal A), (∀ P, P ∈ Ps ↔ P.IsMaximal ∧ Nat.card (A ⧸ P) = Fintype.card k) ∧
      Ps.card = Nat.card {v : HeightOneSpectrum A // primeDeg k v = 1} := by
  have hinj : Function.Injective (HeightOneSpectrum.asIdeal (R := A)) :=
    fun v w h => HeightOneSpectrum.ext h
  have hq : 1 < Fintype.card k := Fintype.one_lt_card
  have hcard : ∀ v : HeightOneSpectrum A,
      Nat.card (A ⧸ v.asIdeal) = Fintype.card k ^ primeDeg k v := by
    intro v
    rw [Module.natCard_eq_pow_finrank (K := k), Nat.card_eq_fintype_card]; rfl
  have himg : {P : Ideal A | P.IsMaximal ∧ Nat.card (A ⧸ P) = Fintype.card k} =
      HeightOneSpectrum.asIdeal '' {v : HeightOneSpectrum A | primeDeg k v = 1} := by
    ext P
    constructor
    · rintro ⟨hP, hc⟩
      have hne : P ≠ ⊥ := by rintro rfl; exact hA hP
      refine ⟨⟨P, hP.isPrime, hne⟩, ?_, rfl⟩
      have := hcard ⟨P, hP.isPrime, hne⟩
      rw [hc] at this
      exact ((Nat.pow_eq_self_iff hq).1 this.symm)
    · rintro ⟨v, hv, rfl⟩
      refine ⟨v.isMaximal, ?_⟩
      rw [hcard, show primeDeg k v = 1 from hv, pow_one]
  refine ⟨hfin.toFinset, fun P => by simp, ?_⟩
  rw [← Set.ncard_eq_toFinset_card _ hfin, himg, Set.ncard_image_of_injective _ hinj,
    ← Nat.card_coe_set_eq]
  rfl

end rat

end RiemannRoch
