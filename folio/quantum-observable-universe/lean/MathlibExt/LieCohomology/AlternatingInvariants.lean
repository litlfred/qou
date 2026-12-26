import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
import Mathlib.LinearAlgebra.Alternating.Basic
import MathlibExt.LieCohomology.EndInvariants

/-!
# Alternating invariants of endomorphisms in the stable range

Let `V` be free of finite rank over a commutative ring `R`, let `α` be a finite set with
`|α| ≤ rank V`, and let `M` be an `R`-module without `2`-torsion. Then the alternating maps
`End(V)^α → M` invariant under the Lie algebra `End(V)` are

* the families `m : Perm α → M` with `m (τ σ τ⁻¹) = sign τ • m σ` (`altInvariantEquiv`),
* the functions from the partitions of `|α|` into distinct odd parts to `M`
  (`altInvariantEquivPartition`).

Partitions of `n` into distinct odd parts also index the monomials of degree `n` in an exterior
algebra with one generator in each degree `1, 3, 5, …`, so this gives the size of
`(Λⁿ 𝔤𝔩(V)^*)^{𝔤𝔩(V)}` for `n ≤ rank V`.

The hypothesis on `2` cannot be dropped: for `2 = 0` in `R` and `α` of two elements,
`tr(X)tr(Y) + tr(XY)` is alternating and invariant, and `2` has no partition into distinct odd
parts.
-/

set_option autoImplicit false

namespace LieCohomology

open Function Equiv Equiv.Perm

variable {R V M ι α : Type*} [CommRing R] [AddCommGroup V] [Module R V]
variable [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι] [Fintype α] [DecidableEq α]

/-! ## Permuting the arguments of a trace monomial -/

section Perm

variable (b : Module.Basis ι R V)

omit [DecidableEq ι] in
theorem permTrace_comp (σ τ : Perm α) (X : α → Module.End R V) :
    permTrace b σ (X ∘ τ) = permTrace b (τ * σ * τ⁻¹) X := by
  rw [permTrace_apply, permTrace_apply]
  refine Fintype.sum_equiv (Equiv.arrowCongr τ (Equiv.refl ι)) _ _ fun g => ?_
  refine Fintype.prod_equiv τ _ _ fun a => ?_
  simp [Equiv.arrowCongr]

omit [DecidableEq ι] in
theorem ofCoeffs_comp (m : Perm α → M) (τ : Perm α) (X : α → Module.End R V) :
    ofCoeffs b m (X ∘ τ) = ofCoeffs b (fun σ => m (τ⁻¹ * σ * τ)) X := by
  rw [ofCoeffs_apply, ofCoeffs_apply]
  refine Fintype.sum_equiv (MulAut.conj τ).toEquiv _ _ fun σ => ?_
  rw [permTrace_comp]
  simp [mul_assoc]

end Perm

/-! ## Class functions twisted by the sign -/

variable (R M α) in
/-- The families `m : Perm α → M` with `m (τ σ τ⁻¹) = sign τ • m σ`. -/
def signClassFunctions : Submodule R (Perm α → M) where
  carrier := {m | ∀ τ σ : Perm α, m (τ * σ * τ⁻¹) = sign τ • m σ}
  add_mem' h h' τ σ := by simp [h τ σ, h' τ σ]
  zero_mem' τ σ := by simp
  smul_mem' c m h τ σ := by simp [h τ σ, smul_comm c]

variable (R V M α) in
/-- The alternating maps `End(V)^α → M` invariant under the Lie algebra `End(V)`. -/
def altInvariants : Submodule R (Module.End R V [⋀^α]→ₗ[R] M) :=
  (invariantMaps R V M α).comap (AlternatingMap.toMultilinearMapLM (R := R) (S := R))

variable (b : Module.Basis ι R V)

theorem ofCoeffs_injective (e : α ↪ ι) :
    Injective (ofCoeffs b : (Perm α → M) → MultilinearMap R (fun _ : α => Module.End R V) M) :=
  fun _ _ h => (invariantEquiv b e).injective (Subtype.ext h)

omit [DecidableEq ι] in
/-- The alternating map with coefficients `m`. -/
theorem ofCoeffs_eq_zero_of_eq (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0) {m : Perm α → M}
    (hm : m ∈ signClassFunctions R M α) (X : α → Module.End R V) (i j : α) (hX : X i = X j)
    (hij : i ≠ j) : ofCoeffs b m X = 0 := by
  have h₁ : X ∘ swap i j = X := by
    funext c
    rcases eq_or_ne c i with rfl | hi
    · simp [hX]
    · rcases eq_or_ne c j with rfl | hj
      · simp [hX]
      · simp [swap_apply_of_ne_of_ne hi hj]
  have h₂ := ofCoeffs_comp b m (swap i j) X
  have h₃ : (fun σ => m ((swap i j)⁻¹ * σ * swap i j)) = -m := by
    funext σ
    have := hm (swap i j) σ
    rw [sign_swap hij, Units.neg_smul, one_smul, swap_inv] at this
    rw [swap_inv, this]; rfl
  rw [h₁, h₃, ofCoeffs_apply, ofCoeffs_apply] at h₂
  simp only [Pi.neg_apply, smul_neg, Finset.sum_neg_distrib] at h₂
  rw [ofCoeffs_apply]
  exact h2 _ (by rw [two_nsmul]; exact eq_neg_iff_add_eq_zero.mp h₂)

/-- **Alternating invariants in the stable range**, as sign-twisted class functions on `Perm α`. -/
noncomputable def altInvariantEquiv (e : α ↪ ι) (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0) :
    signClassFunctions R M α ≃ₗ[R] altInvariants R V M α where
  toFun m := ⟨{ ofCoeffs b (m : Perm α → M) with
    map_eq_zero_of_eq' := ofCoeffs_eq_zero_of_eq b h2 m.2 }, isInvariant_ofCoeffs b _⟩
  map_add' m m' := Subtype.ext <| AlternatingMap.coe_multilinearMap_injective <|
    congrArg Subtype.val ((invariantEquiv b e).map_add (m : Perm α → M) m')
  map_smul' c m := Subtype.ext <| AlternatingMap.coe_multilinearMap_injective <|
    congrArg Subtype.val ((invariantEquiv b e).map_smul c (m : Perm α → M))
  invFun f := ⟨(invariantEquiv b e).symm ⟨_, f.2⟩, by
    intro τ σ
    set m := (invariantEquiv b e).symm ⟨_, f.2⟩ with hm
    have hf : ∀ X, ofCoeffs b m X = (f : Module.End R V [⋀^α]→ₗ[R] M) X := fun X =>
      DFunLike.congr_fun (congrArg Subtype.val ((invariantEquiv b e).apply_symm_apply ⟨_, f.2⟩)) X
    have key : (fun σ => m (τ⁻¹⁻¹ * σ * τ⁻¹)) = fun σ => sign τ • m σ := by
      refine ofCoeffs_injective b e (MultilinearMap.ext fun X => ?_)
      rw [← ofCoeffs_comp, hf, AlternatingMap.map_perm, ← hf, sign_inv, ofCoeffs_apply,
        ofCoeffs_apply, Finset.smul_sum]
      exact Finset.sum_congr rfl fun σ _ => smul_comm _ _ _
    simpa using congrFun key σ⟩
  left_inv m := Subtype.ext ((invariantEquiv b e).symm_apply_apply (m : Perm α → M))
  right_inv f := Subtype.ext <| AlternatingMap.coe_multilinearMap_injective <|
    congrArg Subtype.val ((invariantEquiv b e).apply_symm_apply ⟨_, f.2⟩)

/-! ## Counting: partitions into distinct odd parts -/

/-- The centraliser of `σ` consists of even permutations exactly when the cycle lengths of `σ`,
fixed points included, are odd and distinct. -/
theorem partition_mem_oddDistincts_iff (σ : Perm α) :
    σ.partition ∈ Nat.Partition.oddDistincts (Fintype.card α) ↔
      Subgroup.centralizer {σ} ≤ alternatingGroup α := by
  rw [centralizer_le_alternating_iff, Nat.Partition.oddDistincts, Finset.mem_inter,
    Nat.Partition.odds, Nat.Partition.distincts, Finset.mem_filter, Nat.Partition.restricted, Finset.mem_filter,
    parts_partition, sum_cycleType]
  have h1 : 1 ∉ σ.cycleType := fun h => absurd (one_lt_of_mem_cycleType h) (lt_irrefl 1)
  simp only [Finset.mem_univ, true_and, Multiset.mem_add, Nat.not_even_iff_odd,
    Multiset.nodup_add, ← Multiset.nodup_iff_count_le_one]
  constructor
  · rintro ⟨ho, hn, hr, -⟩
    refine ⟨fun c hc => ho c (Or.inl hc), ?_, hn⟩
    have := Multiset.nodup_iff_count_le_one.mp hr 1
    rw [Multiset.count_replicate_self] at this
    omega
  · rintro ⟨ho, hc, hn⟩
    refine ⟨?_, hn, ?_, ?_⟩
    · rintro i (hi | hi)
      · exact ho i hi
      · rw [Multiset.eq_of_mem_replicate hi]; exact odd_one
    · rw [Multiset.nodup_iff_count_le_one]
      intro i
      rw [Multiset.count_replicate]
      split_ifs <;> omega
    · rw [Multiset.disjoint_left]
      intro i hi hi'
      rw [Multiset.eq_of_mem_replicate hi'] at hi
      exact h1 hi

/-- Every partition of `|α|` is the partition of a permutation of `α`. -/
theorem exists_partition_eq (p : (Fintype.card α).Partition) : ∃ σ : Perm α, σ.partition = p := by
  obtain ⟨σ, hσ⟩ := (exists_with_cycleType_iff α (m := p.parts.filter (2 ≤ ·))).mpr
    ⟨by
      have := congrArg Multiset.sum (Multiset.filter_add_not (2 ≤ ·) p.parts)
      rw [Multiset.sum_add, p.parts_sum] at this
      omega,
      fun a ha => (Multiset.mem_filter.mp ha).2⟩
  refine ⟨σ, Nat.Partition.ext ?_⟩
  have h1 : p.parts.filter (¬ 2 ≤ ·) =
      Multiset.replicate (Multiset.card (p.parts.filter (¬ 2 ≤ ·))) 1 := by
    refine Multiset.eq_replicate_card.mpr fun a ha => ?_
    obtain ⟨ha, ha'⟩ := Multiset.mem_filter.mp ha
    have := p.parts_pos ha
    omega
  have h2 := Multiset.filter_add_not (2 ≤ ·) p.parts
  have h3 := congrArg Multiset.sum h2
  rw [Multiset.sum_add, h1, p.parts_sum, Multiset.sum_replicate, smul_eq_mul, mul_one] at h3
  have h4 : Fintype.card α - (p.parts.filter (2 ≤ ·)).sum =
      Multiset.card (p.parts.filter (¬ 2 ≤ ·)) := by omega
  rw [parts_partition, ← sum_cycleType, hσ, h4, ← h1, h2]

/-- The partitions of `n` into distinct odd parts. -/
abbrev OddDistinct (n : ℕ) : Type := {p : n.Partition // p ∈ Nat.Partition.oddDistincts n}

/-- A permutation with a given partition. -/
noncomputable def repr (p : (Fintype.card α).Partition) : Perm α := (exists_partition_eq p).choose

theorem partition_repr (p : (Fintype.card α).Partition) : (repr p : Perm α).partition = p :=
  (exists_partition_eq p).choose_spec

theorem exists_conj_repr (σ : Perm α) : ∃ τ : Perm α, τ * repr σ.partition * τ⁻¹ = σ :=
  isConj_iff.mp (partition_eq_of_isConj.mpr (partition_repr _))

/-- A sign-twisted class function vanishes where an odd permutation centralises. -/
theorem signClass_eq_zero (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0) {m : Perm α → M}
    (hm : m ∈ signClassFunctions R M α) {σ : Perm α}
    (hσ : σ.partition ∉ Nat.Partition.oddDistincts (Fintype.card α)) : m σ = 0 := by
  rw [partition_mem_oddDistincts_iff, SetLike.not_le_iff_exists] at hσ
  obtain ⟨τ, hc, ho⟩ := hσ
  have hs : sign τ = -1 := (Int.units_eq_one_or _).resolve_left ho
  have := hm τ σ
  rw [hs, Units.neg_smul, one_smul, Subgroup.mem_centralizer_singleton_iff.mp hc,
    mul_inv_cancel_right] at this
  exact h2 _ (by rw [two_nsmul]; exact eq_neg_iff_add_eq_zero.mp this)

/-- Sign-twisted class functions are free on the partitions into distinct odd parts. -/
noncomputable def signClassEquiv (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0) :
    signClassFunctions R M α ≃ₗ[R]
      (OddDistinct (Fintype.card α) → M) :=
  LinearEquiv.ofBijective
    { toFun := fun (m : signClassFunctions R M α) (p : OddDistinct (Fintype.card α)) =>
        (m : Perm α → M) (repr p.1)
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl } <| by
    constructor
    · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
      intro m hm
      refine Subtype.ext (funext fun σ => ?_)
      by_cases hσ : σ.partition ∈ Nat.Partition.oddDistincts (Fintype.card α)
      · obtain ⟨τ, hτ⟩ := exists_conj_repr σ
        have h₀ : (m : Perm α → M) (repr σ.partition) = 0 := congrFun hm ⟨_, hσ⟩
        rw [← hτ, m.2 τ, h₀, smul_zero]; rfl
      · exact signClass_eq_zero h2 m.2 hσ
    · intro F
      let m : Perm α → M := fun σ =>
        if h : σ.partition ∈ Nat.Partition.oddDistincts (Fintype.card α) then
          sign (exists_conj_repr σ).choose • F ⟨σ.partition, h⟩ else 0
      have key : ∀ (p : OddDistinct (Fintype.card α)) (τ : Perm α),
          m (τ * repr p.1 * τ⁻¹) = sign τ • F p := by
        rintro ⟨p, hp⟩ τ
        have hq : (τ * repr p * τ⁻¹).partition = p :=
          (partition_eq_of_isConj.mp (isConj_iff.mpr ⟨τ, rfl⟩)).symm.trans (partition_repr p)
        have hm : m (τ * repr p * τ⁻¹) =
            sign (exists_conj_repr (τ * repr p * τ⁻¹)).choose • F ⟨p, hp⟩ := by
          have h' : (τ * repr p * τ⁻¹).partition ∈
              Nat.Partition.oddDistincts (Fintype.card α) := by rw [hq]; exact hp
          change dite _ _ _ = _
          rw [dif_pos h']
          congr 3
        rw [hm]
        congr 1
        have hc := (exists_conj_repr (τ * repr p * τ⁻¹)).choose_spec
        generalize (exists_conj_repr (τ * repr p * τ⁻¹)).choose = c at hc ⊢
        rw [hq] at hc
        have hz : τ⁻¹ * c ∈ Subgroup.centralizer {(repr p : Perm α)} := by
          rw [Subgroup.mem_centralizer_singleton_iff]
          have := congrArg (fun x => τ⁻¹ * x * c) hc
          simpa [mul_assoc] using this
        have he := (partition_mem_oddDistincts_iff _).mp (by rw [partition_repr]; exact hp) hz
        rw [mem_alternatingGroup, sign_mul, map_inv, inv_mul_eq_one] at he
        exact he.symm
      refine ⟨⟨m, fun τ σ => ?_⟩, funext fun p => ?_⟩
      · by_cases hσ : σ.partition ∈ Nat.Partition.oddDistincts (Fintype.card α)
        · obtain ⟨ρ, hρ⟩ := exists_conj_repr σ
          have h₁ := key ⟨_, hσ⟩ ρ
          have h₂ := key ⟨_, hσ⟩ (τ * ρ)
          rw [hρ] at h₁
          rw [h₁, smul_smul, ← sign_mul, ← h₂]
          congr 1
          exact (congrArg (fun x => τ * x * τ⁻¹) hρ).symm.trans (by simp [mul_assoc])
        · have hq : (τ * σ * τ⁻¹).partition = σ.partition :=
            (partition_eq_of_isConj.mp (isConj_iff.mpr ⟨τ, rfl⟩)).symm
          have a : m σ = 0 := dif_neg hσ
          have b : m (τ * σ * τ⁻¹) = 0 := dif_neg (by rw [hq]; exact hσ)
          rw [a, b, smul_zero]
      · simpa using key p 1

/-- **Alternating invariants in the stable range.** For `|α| ≤ rank V` and `M` without `2`-torsion,
the invariant alternating maps `End(V)^α → M` are the functions to `M` from the partitions of `|α|`
into distinct odd parts. -/
noncomputable def altInvariantEquivPartition (e : α ↪ ι)
    (h2 : ∀ x : M, (2 : ℕ) • x = 0 → x = 0) :
    altInvariants R V M α ≃ₗ[R] (OddDistinct (Fintype.card α) → M) :=
  (altInvariantEquiv b e h2).symm.trans (signClassEquiv h2)

end LieCohomology
