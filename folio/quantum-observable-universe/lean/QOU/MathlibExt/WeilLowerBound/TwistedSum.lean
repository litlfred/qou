import QOU.MathlibExt.WeilLowerBound.FrobeniusPower

/-!
# Summing Frobenius counts over a Galois group

`k` is a finite field with `q` elements and `G` a finite group acting on the `k`-algebra `B`
with invariants `A`. For `σ ∈ G` the twisted count `∑ [B ⧸ Q : k]`, over the maximal ideals `Q`
at which `σ` is a Frobenius, summed over all `σ ∈ G`, is `|G|` times the number of maximal ideals
of `A` with residue field `k` (`sum_twisted_eq`). This is exact: ramification costs nothing.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

open scoped Pointwise

namespace GaloisCount

variable {k : Type*} [Field k] [Fintype k]
variable {A B : Type*} [CommRing A] [CommRing B] [Algebra A B] [Algebra k A] [Algebra k B]
  [IsScalarTower k A B]
variable {G : Type*} [Group G] [MulSemiringAction G B] [SMulCommClass G A B]
  [Finite G] [Algebra.IsInvariant A B G]

attribute [local instance] Ideal.Quotient.field

variable (G) in
include G in
/-- A prime over a maximal ideal with finite residue field is maximal with finite residue field. -/
theorem maximal_finite_of_mem_primesOver (P : Ideal A) [P.IsMaximal] [Finite (A ⧸ P)] {Q : Ideal B}
    (hQ : Q ∈ P.primesOver B) : Q.IsMaximal ∧ Finite (B ⧸ Q) := by
  haveI := Algebra.IsInvariant.isIntegral A B G
  haveI := hQ.1
  haveI := hQ.2
  haveI hm : Q.IsMaximal := Ideal.IsMaximal.of_liesOver_isMaximal Q P
  refine ⟨hm, ?_⟩
  haveI : Algebra.IsAlgebraic (A ⧸ P) (B ⧸ Q) := Algebra.IsIntegral.isAlgebraic
  haveI : Module.Finite (A ⧸ P) (B ⧸ Q) := Ideal.Quotient.finite_of_isInvariant G P Q
  exact Module.finite_of_finite (A ⧸ P)

/-- Conjugate maximal ideals have stabilizers of the same order. -/
theorem card_stabilizer_smul (g : G) (Q : Ideal B) :
    Nat.card (MulAction.stabilizer G (g • Q)) = Nat.card (MulAction.stabilizer G Q) := by
  rw [MulAction.stabilizer_smul_eq_stabilizer_map_conj]
  exact Subgroup.card_map_of_injective (MulAut.conj g).injective

/-- **Over one maximal ideal with residue field `k`**, the Frobenius counts weighted by residue
degree add up to `|G|`. -/
theorem sum_primesOver (P : Ideal A) [P.IsMaximal] (hcard : Nat.card (A ⧸ P) = Fintype.card k)
    (T : Finset (Ideal B)) (hT : ∀ Q, Q ∈ T ↔ Q ∈ P.primesOver B) (hne : T.Nonempty) :
    ∑ Q ∈ T, Nat.card {σ : G | IsFrobAt k σ Q} * Module.finrank k (B ⧸ Q) = Nat.card G := by
  haveI : Finite (A ⧸ P) := Nat.finite_of_card_ne_zero (by rw [hcard]; exact Fintype.card_ne_zero)
  obtain ⟨Q₀, hQ₀⟩ := hne
  have hQ₀' := (hT Q₀).1 hQ₀
  haveI := hQ₀'.1
  haveI := hQ₀'.2
  have horb := Algebra.IsInvariant.orbit_eq_primesOver A B G P Q₀
  have hterm : ∀ Q ∈ T, Nat.card {σ : G | IsFrobAt k σ Q} * Module.finrank k (B ⧸ Q) =
      Nat.card (MulAction.stabilizer G Q₀) := by
    intro Q hQ
    have hQ' := (hT Q).1 hQ
    obtain ⟨hm, hf⟩ := maximal_finite_of_mem_primesOver G P hQ'
    haveI := hm
    haveI := hf
    haveI := hQ'.2
    have hu : Q.under A = P := (Ideal.over_def Q P).symm
    rw [card_isFrobAt_mul_finrank Q (by rw [hu]; exact hcard)]
    rw [← horb] at hQ'
    obtain ⟨g, rfl⟩ := hQ'
    exact card_stabilizer_smul g Q₀
  rw [Finset.sum_congr rfl hterm, Finset.sum_const, smul_eq_mul]
  have hTc : T.card = (MulAction.orbit G Q₀).ncard := by
    rw [horb, ← Set.ncard_coe_finset]
    congr 1
    ext Q
    exact hT Q
  rw [hTc, ← MulAction.index_stabilizer, mul_comm]
  exact Subgroup.card_mul_index _

/-- A maximal ideal at which some `σ` is a Frobenius lies over a maximal ideal with residue
field `k`. -/
theorem under_of_isFrobAt {σ : G} {Q : Ideal B} [Q.IsMaximal] (h : IsFrobAt k σ Q) :
    (Q.under A).IsMaximal ∧ Nat.card (A ⧸ Q.under A) = Fintype.card k := by
  haveI := Algebra.IsInvariant.isIntegral A B G
  haveI : (Q.under A).IsMaximal := Ideal.IsMaximal.under A Q
  exact ⟨inferInstance, card_under_of_isFrobAt h⟩

/-- **Summing twisted counts over the group.** `Ps` is the (finite) set of maximal ideals of `A`
with residue field `k`, `W` the maximal ideals of `B` over them, and every `P ∈ Ps` has some
ideal of `W` over it. For `σ ∈ G` let `T σ` be the ideals of `W` at which `σ` is a Frobenius.
Then `∑_{σ ∈ G} ∑_{Q ∈ T σ} [B ⧸ Q : k] = |G| · |Ps|`. -/
theorem sum_twisted_eq [Fintype G] (Ps : Finset (Ideal A)) (W : Finset (Ideal B))
    (hPs : ∀ P, P ∈ Ps ↔ P.IsMaximal ∧ Nat.card (A ⧸ P) = Fintype.card k)
    (hW : ∀ Q, Q ∈ W ↔ Q.IsMaximal ∧ Q.under A ∈ Ps)
    (hne : ∀ P ∈ Ps, ∃ Q ∈ W, Q.under A = P) (T : G → Finset (Ideal B))
    (hT : ∀ σ Q, Q ∈ T σ ↔ Q ∈ W ∧ IsFrobAt k σ Q) :
    ∑ σ : G, ∑ Q ∈ T σ, Module.finrank k (B ⧸ Q) = Nat.card G * Ps.card := by
  haveI := Algebra.IsInvariant.isIntegral A B G
  let S : Ideal B → Finset G := fun Q => (Set.toFinite {σ : G | IsFrobAt k σ Q}).toFinset
  have h1 : ∑ σ : G, ∑ Q ∈ T σ, Module.finrank k (B ⧸ Q) =
      ∑ Q ∈ W, ∑ σ ∈ S Q, Module.finrank k (B ⧸ Q) := by
    refine Finset.sum_comm' fun σ Q => ?_
    rw [hT, Set.Finite.mem_toFinset]
    simp only [Finset.mem_univ, true_and, Set.mem_setOf_eq]
    exact and_comm
  have h2 : ∀ Q ∈ W, ∑ σ ∈ S Q, Module.finrank k (B ⧸ Q) =
      Nat.card {σ : G | IsFrobAt k σ Q} * Module.finrank k (B ⧸ Q) := by
    intro Q _
    rw [Finset.sum_const, smul_eq_mul, ← Set.ncard_eq_toFinset_card, Nat.card_coe_set_eq]
  rw [h1, Finset.sum_congr rfl h2]
  let U : Ideal A → Finset (Ideal B) := fun P =>
    (W.finite_toSet.subset (fun Q (hQ : Q ∈ {Q | Q ∈ W ∧ Q.under A = P}) => hQ.1)).toFinset
  have h3 : ∑ Q ∈ W, Nat.card {σ : G | IsFrobAt k σ Q} * Module.finrank k (B ⧸ Q) =
      ∑ P ∈ Ps, ∑ Q ∈ U P, Nat.card {σ : G | IsFrobAt k σ Q} * Module.finrank k (B ⧸ Q) := by
    rw [Finset.sum_comm' (s := Ps) (t := U) (t' := W) (s' := fun Q => {Q.under A})
      (f := fun _ Q => Nat.card {σ : G | IsFrobAt k σ Q} * Module.finrank k (B ⧸ Q))]
    · simp only [Finset.sum_singleton]
    · intro P Q
      rw [Set.Finite.mem_toFinset, Finset.mem_singleton]
      constructor
      · rintro ⟨hP, hQ, rfl⟩; exact ⟨rfl, hQ⟩
      · rintro ⟨rfl, hQ⟩; exact ⟨((hW Q).1 hQ).2, hQ, rfl⟩
  rw [h3, Finset.sum_congr rfl fun P hP => ?_, Finset.sum_const, smul_eq_mul, mul_comm]
  obtain ⟨hPm, hPc⟩ := (hPs P).1 hP
  haveI := hPm
  refine sum_primesOver P hPc _ (fun Q => ?_) ?_
  · rw [Set.Finite.mem_toFinset]
    change Q ∈ W ∧ Q.under A = P ↔ _
    rw [hW]
    constructor
    · rintro ⟨⟨hm, _⟩, hu⟩
      exact ⟨hm.isPrime, ⟨hu.symm⟩⟩
    · rintro ⟨hp, ho⟩
      have hu : Q.under A = P := ho.over.symm
      haveI := hp
      haveI := ho
      exact ⟨⟨Ideal.IsMaximal.of_liesOver_isMaximal Q P, hu ▸ hP⟩, hu⟩
  · obtain ⟨Q, hQ, hu⟩ := hne P hP
    exact ⟨Q, (Set.Finite.mem_toFinset _).2 ⟨hQ, hu⟩⟩

end GaloisCount
