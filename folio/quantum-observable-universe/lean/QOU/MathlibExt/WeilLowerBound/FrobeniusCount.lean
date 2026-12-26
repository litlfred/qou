import QOU.MathlibExt.WeilLowerBound.GaloisAction

/-!
# Counting Frobenius places of a Galois chart

`frobCount k B f` is the number of maximal ideals `Q` of `B` at which the map `f` acts as the
`q`-th power map, each counted with its degree `[B ⧸ Q : k]`. In the `AKLB` setting with
`L / K` Galois, summing over the Galois group gives `[L : K]` times the number of maximal ideals
of `A` with residue field `k` (`sum_frobCount`).
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace GaloisCount

/-- The Frobenius places of `f`, counted with degree. -/
noncomputable def frobCount (k : Type*) [CommRing k] [Fintype k] (B : Type*) {L : Type*} [CommRing B]
    [CommRing L] [Algebra B L] [Algebra k B] (f : L → L) : ℕ :=
  ∑ᶠ (Q : Ideal B) (_ : Q ∈ {Q : Ideal B | Q.IsMaximal ∧ IsFrobOn (Fintype.card k) f Q}),
    Module.finrank k (B ⧸ Q)

section invariant

variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B]
variable {G : Type*} [Group G] [MulSemiringAction G B] [SMulCommClass G A B]
  [Finite G] [Algebra.IsInvariant A B G]

variable (G) in
include G in
/-- Finitely many primes over a prime: they form one orbit. -/
theorem finite_primesOver (P : Ideal A) : (P.primesOver B).Finite := by
  rcases (P.primesOver B).eq_empty_or_nonempty with h | ⟨Q, hQ⟩
  · rw [h]; exact Set.finite_empty
  · haveI := hQ.1
    haveI := hQ.2
    rw [← Algebra.IsInvariant.orbit_eq_primesOver A B G P Q]
    exact Set.finite_range _

end invariant

variable (k : Type*) [Field k] [Fintype k]
variable {A K L B : Type*} [CommRing A] [CommRing B] [Field K] [Field L]
  [Algebra A K] [Algebra B L] [IsFractionRing A K] [IsFractionRing B L]
  [Algebra A B] [Algebra K L] [Algebra A L] [IsScalarTower A K L] [IsScalarTower A B L]
  [IsIntegrallyClosed A] [IsIntegralClosure B A L] [FiniteDimensional K L] [IsGalois K L]
  [Algebra k A] [Algebra k B] [IsScalarTower k A B] [IsDomain B] [NoZeroSMulDivisors A B]

variable (A K L B) in
/-- For a Galois extension the invariants of `galAction` are `A`. -/
theorem isInvariant_galAction :
    letI := galAction A K L B
    Algebra.IsInvariant A B (L ≃ₐ[K] L) := by
  letI := galAction A K L B
  refine ⟨fun b hb => ?_⟩
  have hfix : algebraMap B L b ∈ Set.range (algebraMap K L) :=
    (IsGalois.mem_range_algebraMap_iff_fixed _).2 fun σ => by
      rw [← algebraMap_galAction A K L B σ b, hb σ]
  obtain ⟨x, hx⟩ := hfix
  have hint : IsIntegral A x := by
    rw [← isIntegral_algebraMap_iff (A := K) (B := L), hx]
    exact (IsIntegralClosure.isIntegral_iff (R := A) (A := B)).2 ⟨b, rfl⟩
  obtain ⟨a, rfl⟩ := IsIntegrallyClosed.isIntegral_iff.1 hint
  refine ⟨a, IsIntegralClosure.algebraMap_injective B A L ?_⟩
  rw [← IsScalarTower.algebraMap_apply, IsScalarTower.algebraMap_apply A K L, hx]

/-- The Frobenius places of an automorphism are finite in number. -/
theorem finite_frob (Ps : Finset (Ideal A))
    (hPs : ∀ P, P ∈ Ps ↔ P.IsMaximal ∧ Nat.card (A ⧸ P) = Fintype.card k) (σ : L ≃ₐ[K] L) :
    {Q : Ideal B | Q.IsMaximal ∧ IsFrobOn (Fintype.card k) σ Q}.Finite := by
  letI := galAction A K L B
  haveI := smulCommClass_galAction A K L B
  haveI := isInvariant_galAction A K L B
  haveI := Algebra.IsInvariant.isIntegral A B (L ≃ₐ[K] L)
  refine (Ps.finite_toSet.biUnion fun P _ => finite_primesOver (L ≃ₐ[K] L) (B := B) P).subset ?_
  rintro Q ⟨hQ, hF⟩
  haveI := hQ
  have h := under_of_isFrobAt (A := A) ((isFrobAt_iff_on (Fintype.card k) σ Q).2 hF)
  exact Set.mem_biUnion ((hPs _).2 h) ⟨hQ.isPrime, ⟨rfl⟩⟩

/-- **The Galois count.** `Ps` is the finite set of maximal ideals of `A` with residue field
`k`. Then `∑_{σ ∈ Gal(L/K)} frobCount σ = [L : K] · |Ps|`. -/
theorem sum_frobCount [Fintype (L ≃ₐ[K] L)] (Ps : Finset (Ideal A))
    (hPs : ∀ P, P ∈ Ps ↔ P.IsMaximal ∧ Nat.card (A ⧸ P) = Fintype.card k) :
    ∑ σ : L ≃ₐ[K] L, frobCount k B (σ : L → L) = Module.finrank K L * Ps.card := by
  letI := galAction A K L B
  haveI := smulCommClass_galAction A K L B
  haveI := isInvariant_galAction A K L B
  haveI := Algebra.IsInvariant.isIntegral A B (L ≃ₐ[K] L)
  have hWfin : {Q : Ideal B | Q.IsMaximal ∧ Q.under A ∈ Ps}.Finite := by
    refine (Ps.finite_toSet.biUnion fun P _ => finite_primesOver (L ≃ₐ[K] L) (B := B) P).subset ?_
    rintro Q ⟨hQ, hP⟩
    exact Set.mem_biUnion hP ⟨hQ.isPrime, ⟨rfl⟩⟩
  have hTfin : ∀ σ : L ≃ₐ[K] L, {Q : Ideal B | Q.IsMaximal ∧ IsFrobOn (Fintype.card k) σ Q}.Finite :=
    finite_frob k Ps hPs
  have hfr : ∀ (σ : L ≃ₐ[K] L) (Q : Ideal B), Q.IsMaximal → IsFrobOn (Fintype.card k) σ Q →
      Q.under A ∈ Ps := fun σ Q hQ hF => by
    haveI := hQ
    exact (hPs _).2 (under_of_isFrobAt (A := A) ((isFrobAt_iff_on (Fintype.card k) σ Q).2 hF))
  have hiff : ∀ (σ : L ≃ₐ[K] L) (Q : Ideal B), Q.under A ∈ Ps →
      (IsFrobOn (Fintype.card k) σ Q ↔ IsArithFrobAt A σ Q) := fun σ Q hP =>
    (isFrobAt_iff_on (Fintype.card k) σ Q).symm.trans (isFrobAt_iff ((hPs _).1 hP).2)
  have hfinP : ∀ P ∈ Ps, P.IsMaximal ∧ Finite (A ⧸ P) := fun P hP =>
    ⟨((hPs P).1 hP).1, Nat.finite_of_card_ne_zero (by
      rw [((hPs P).1 hP).2]; exact Fintype.card_ne_zero)⟩
  have key := sum_twisted_eq (G := L ≃ₐ[K] L) Ps hWfin.toFinset hfinP (fun Q => by simp)
    (fun P hP => by
      haveI := (hfinP P hP).1
      haveI : IsDomain A := (IsFractionRing.injective A K).isDomain (algebraMap A K)
      haveI : FaithfulSMul A B := (faithfulSMul_iff_algebraMap_injective A B).2
        fun a b h => smul_left_injective A (one_ne_zero (α := B))
          (by simpa [Algebra.smul_def] using h)
      obtain ⟨Q, hQ, hQo⟩ := Ideal.exists_maximal_ideal_liesOver_of_isIntegral (S := B) P
      exact ⟨Q, by simpa [← hQo.over] using ⟨hQ, hP⟩, hQo.over.symm⟩)
    (fun σ => (hTfin σ).toFinset) (fun σ Q => by
      rw [Set.Finite.mem_toFinset, Set.Finite.mem_toFinset]
      constructor
      · rintro ⟨hQ, hF⟩
        have hP := hfr σ Q hQ hF
        exact ⟨⟨hQ, hP⟩, (hiff σ Q hP).1 hF⟩
      · rintro ⟨⟨hQ, hP⟩, hF⟩
        exact ⟨hQ, (hiff σ Q hP).2 hF⟩)
  rw [IsGalois.card_aut_eq_finrank] at key
  rw [← key]
  refine Finset.sum_congr rfl fun σ _ => ?_
  refine (finsum_mem_eq_finite_toFinset_sum _ (hTfin σ)).trans (Finset.sum_congr rfl fun Q hQ => ?_)
  obtain ⟨hQm, hF⟩ := (Set.Finite.mem_toFinset _).1 hQ
  have hP := hfr σ Q hQm hF
  haveI := hQm
  haveI := (hfinP _ hP).1
  haveI := (hfinP _ hP).2
  haveI := (maximal_finite_of_mem_primesOver (L ≃ₐ[K] L) (Q.under A) (B := B)
    ⟨hQm.isPrime, ⟨rfl⟩⟩).2
  exact finrank_quotient_eq Q ((hPs _).1 hP).2

end GaloisCount
