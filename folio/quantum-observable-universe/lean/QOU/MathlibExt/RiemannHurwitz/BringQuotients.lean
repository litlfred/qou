import QOU.MathlibExt.RiemannHurwitz.BringOrbits

/-!
# Quotients of Bring's curve by cyclic groups

Let `σ` be an automorphism of Bring's curve, that is, a permutation of the five coordinates.
`IsBring.quotient_table` gives the number of points that `σ` fixes and the genus of the quotient by
the group of `σ`, for each cycle type:

| cycle type | elements | fixed points | genus |
|---|---|---|---|
| (12) | 10 | 6 | 1 |
| (123) | 20 | 0 | 2 |
| (12)(34) | 15 | 2 | 2 |
| (1234) | 30 | 2 | 1 |
| (123)(45) | 20 | 0 | 1 |
| (12345) | 24 | 4 | 0 |

The table in the source gives the genus 0 for (123)(45). The value is 1: the cube of this element
is a transposition, with 6 fixed points, so `6 = 6 (2 g' - 2) + 6`.

Proof. The points with nontrivial stabiliser form orbits of 60, 30 and 24 points, with cyclic
stabilisers of orders 2, 4 and 5. Double counting gives the sum of the numbers of fixed points over
all elements of a given order. Conjugate elements fix equally many points. The rest is
Riemann–Hurwitz.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Proposition 4.1.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]
  [IsAlgClosed k] [CharZero k] [Algebra k[X] E]
  [Algebra (RatFunc k) E] [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E]
  [IsScalarTower k (RatFunc k) E] [FiniteDimensional (RatFunc k) E]
  [Algebra.IsSeparable (RatFunc k) E]

omit [IsAlgClosed k] [CharZero k] [Algebra k[X] E] [Algebra (RatFunc k) E]
  [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E]
  [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E] in
/-- Conjugate automorphisms fix equally many points. -/
theorem fixCount_conj (σ τ : E ≃ₐ[k] E) : fixCount (τ * σ * τ⁻¹) = fixCount σ := by
  have h : fixedBy (curvePoints k E) (τ * σ * τ⁻¹) = (fun ν => τ • ν) '' fixedBy (curvePoints k E) σ := by
    ext ν
    constructor
    · intro hν
      refine ⟨τ⁻¹ • ν, ?_, smul_inv_smul τ ν⟩
      have h1 : (τ * σ * τ⁻¹) • ν = ν := hν
      rw [mem_fixedBy, ← mul_smul, eq_inv_smul_iff, ← mul_smul, ← mul_assoc]
      exact h1
    · rintro ⟨μ, hμ, rfl⟩
      have h1 : σ • μ = μ := hμ
      change (τ * σ * τ⁻¹) • τ • μ = τ • μ
      rw [← mul_smul, inv_mul_cancel_right, mul_smul, h1]
  rw [fixCount, h, Set.ncard_image_of_injective _ (MulAction.injective τ), fixCount]

/-- Double counting of fixed points of the elements of order `d`. -/
theorem IsTransitiveType.sum_fixCount
    (h : IsTransitiveType (⊤ : Subgroup (E ≃ₐ[k] E)) (genus k E) 2 [2, 4, 5])
    (hG : Nat.card (⊤ : Subgroup (E ≃ₐ[k] E)) = 120) [Finite (E ≃ₐ[k] E)] {d : ℕ} (hd : 2 ≤ d)
    (A : Finset (E ≃ₐ[k] E)) (hA : ∀ σ, σ ∈ A ↔ orderOf σ = d) :
    ∑ σ ∈ A, fixCount σ = 60 * (if d ∣ 2 then d.totient else 0) +
      (30 * (if d ∣ 4 then d.totient else 0) + 24 * (if d ∣ 5 then d.totient else 0)) := by
  let s : curvePoints k E → ℕ := fun ν => Nat.card (stabilizer (⊤ : Subgroup (E ≃ₐ[k] E)) ν)
  have hcard : ∀ n m : ℕ, List.count n [2, 4, 5] = 1 → 2 ≤ n → m * n = 120 →
      {ν | s ν = n}.ncard = m := fun n m h1 h2 h3 => by
    have h4 := h.count n h2
    rw [h1, one_mul, hG, ← h3] at h4
    exact Nat.eq_of_mul_eq_mul_right (by omega) h4
  have c2 := hcard 2 60 (by decide) (by norm_num) (by norm_num)
  have c4 := hcard 4 30 (by decide) (by norm_num) (by norm_num)
  have c5 := hcard 5 24 (by decide) (by norm_num) (by norm_num)
  have f2 : {ν | s ν = 2}.Finite := Set.finite_of_ncard_ne_zero (by omega)
  have f4 : {ν | s ν = 4}.Finite := Set.finite_of_ncard_ne_zero (by omega)
  have f5 : {ν | s ν = 5}.Finite := Set.finite_of_ncard_ne_zero (by omega)
  haveI := f2.fintype
  haveI := f4.fintype
  haveI := f5.fintype
  -- the elements of order `d` that fix a point
  have hloc : ∀ ν, Nat.card {σ : A // σ.1 • ν = ν} = if d ∣ s ν then d.totient else 0 := by
    intro ν
    have e : {σ : A // σ.1 • ν = ν} ≃
        {a : stabilizer (⊤ : Subgroup (E ≃ₐ[k] E)) ν // orderOf a = d} :=
      ⟨fun σ => ⟨⟨⟨σ.1.1, Subgroup.mem_top _⟩, σ.2⟩, by
          rw [← Subgroup.orderOf_coe, ← Subgroup.orderOf_coe]; exact (hA _).1 σ.1.2⟩,
        fun a => ⟨⟨a.1.1.1, (hA _).2 (by
          rw [Subgroup.orderOf_coe, Subgroup.orderOf_coe]; exact a.2)⟩, a.1.2⟩,
        fun _ => rfl, fun _ => rfl⟩
    rw [Nat.card_congr e]
    split_ifs with hdv
    · exact card_orderOf_stabilizer hdv
    · haveI : IsEmpty {a : stabilizer (⊤ : Subgroup (E ≃ₐ[k] E)) ν // orderOf a = d} :=
        ⟨fun a => hdv (a.2 ▸ orderOf_dvd_natCard a.1)⟩
      exact Nat.card_of_isEmpty
  have hfix : ∀ σ : A, fixCount σ.1 = Nat.card {ν : {ν | s ν = 2} // σ.1 • ν.1 = ν.1} +
      (Nat.card {ν : {ν | s ν = 4} // σ.1 • ν.1 = ν.1} +
        Nat.card {ν : {ν | s ν = 5} // σ.1 • ν.1 = ν.1}) := fun σ => by
    rw [← Nat.card_sum, ← Nat.card_sum, fixCount, ← Nat.card_coe_set_eq]
    refine (Nat.card_congr (Equiv.ofBijective (fun x => match x with
      | .inl ν => ⟨ν.1.1, ν.2⟩
      | .inr (.inl ν) => ⟨ν.1.1, ν.2⟩
      | .inr (.inr ν) => ⟨ν.1.1, ν.2⟩) ⟨?_, ?_⟩)).symm
    · have hs : ∀ (n m : ℕ) (a : {ν | s ν = n}) (b : {ν | s ν = m}), a.1 = b.1 → n = m :=
        fun n m a b hab => (show s a.1 = n from a.2).symm.trans (hab ▸ b.2)
      rintro (a | a | a) (b | b | b) hab <;> have hab' := congrArg Subtype.val hab
      · exact congrArg Sum.inl (Subtype.ext (Subtype.ext hab'))
      · exact absurd (hs _ _ a.1 b.1 hab') (by norm_num)
      · exact absurd (hs _ _ a.1 b.1 hab') (by norm_num)
      · exact absurd (hs _ _ a.1 b.1 hab') (by norm_num)
      · exact congrArg (Sum.inr ∘ Sum.inl) (Subtype.ext (Subtype.ext hab'))
      · exact absurd (hs _ _ a.1 b.1 hab') (by norm_num)
      · exact absurd (hs _ _ a.1 b.1 hab') (by norm_num)
      · exact absurd (hs _ _ a.1 b.1 hab') (by norm_num)
      · exact congrArg (Sum.inr ∘ Sum.inr) (Subtype.ext (Subtype.ext hab'))
    · rintro ⟨ν, hν⟩
      have h2 := orderOf_dvd_stabilizer (G := ⊤) (ν := ν) ⟨σ.1, Subgroup.mem_top _⟩ hν
      rw [← Subgroup.orderOf_coe, (hA σ.1).1 σ.2] at h2
      rcases h.mem ν with h3 | h3
      · rw [h3] at h2
        have := Nat.le_of_dvd one_pos h2
        omega
      · simp only [List.mem_cons, List.not_mem_nil, or_false] at h3
        rcases h3 with h3 | h3 | h3
        · exact ⟨.inl ⟨⟨ν, h3⟩, hν⟩, rfl⟩
        · exact ⟨.inr (.inl ⟨⟨ν, h3⟩, hν⟩), rfl⟩
        · exact ⟨.inr (.inr ⟨⟨ν, h3⟩, hν⟩), rfl⟩
  have hsum : ∀ (n : ℕ) [Fintype {ν | s ν = n}],
      ∑ σ : A, Nat.card {ν : {ν | s ν = n} // σ.1 • ν.1 = ν.1} =
        {ν | s ν = n}.ncard * (if d ∣ n then d.totient else 0) := fun n _ => by
    rw [sum_card_comm fun (σ : A) (ν : {ν | s ν = n}) => σ.1 • ν.1 = ν.1, ← Nat.card_coe_set_eq,
      Nat.card_eq_fintype_card, ← smul_eq_mul, ← Finset.card_univ, ← Finset.sum_const]
    refine Finset.sum_congr rfl fun ν _ => ?_
    rw [hloc, show s ν.1 = n from ν.2]
  rw [← Finset.sum_coe_sort, Finset.sum_congr rfl fun σ _ => hfix σ, Finset.sum_add_distrib,
    Finset.sum_add_distrib, hsum, hsum, hsum, c2, c4, c5]

omit [IsAlgClosed k] [CharZero k] [Algebra k[X] E] [Algebra (RatFunc k) E]
  [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E]
  [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E] in
/-- The genus of the quotient is determined by the group. -/
theorem IsQuotientGenus.unique {H : Subgroup (E ≃ₐ[k] E)} [Finite H] {g g₁ g₂ : ℕ}
    (h₁ : IsQuotientGenus k H g g₁) (h₂ : IsQuotientGenus k H g g₂) : g₁ = g₂ := by
  obtain ⟨T₁, hT₁, e₁⟩ := h₁.hurwitz
  obtain ⟨T₂, hT₂, e₂⟩ := h₂.hurwitz
  have key : ∀ T T' : Finset (curvePoints k E), (∀ ν ∉ T, stabilizer H ν = ⊥) →
      (∀ ν ∉ T', stabilizer H ν = ⊥) → ∑ ν ∈ T, (Nat.card (stabilizer H ν) - 1 : ℕ) =
        ∑ ν ∈ T', (Nat.card (stabilizer H ν) - 1 : ℕ) := fun T T' hT hT' => by
    haveI := Fintype.ofFinite {σ : H // σ ≠ 1}
    rw [sum_card_stabilizer_sub_one T hT, sum_card_stabilizer_sub_one T' hT']
  have h3 := key T₁ T₂ hT₁ hT₂
  rw [h3] at e₁
  have hpos : (0 : ℤ) < Nat.card H := by exact_mod_cast Nat.card_pos
  have h5 : (Nat.card H : ℤ) * (2 * g₁ - 2) = Nat.card H * (2 * g₂ - 2) := by linarith
  have h6 := mul_left_cancel₀ hpos.ne' h5
  omega

section perm

open Equiv

set_option maxRecDepth 100000 in
/-- The cycle types of the permutations of five letters by order, and their numbers. -/
theorem cycleTypes_five :
    (∀ π : Perm (Fin 5), (π.cycleType.lcm = 2 ↔ π.cycleType = {2} ∨ π.cycleType = {2, 2}) ∧
      (π.cycleType.lcm = 3 ↔ π.cycleType = {3}) ∧ (π.cycleType.lcm = 4 ↔ π.cycleType = {4}) ∧
      (π.cycleType.lcm = 5 ↔ π.cycleType = {5}) ∧ (π.cycleType.lcm = 6 ↔ π.cycleType = {3, 2}) ∧
      (π.cycleType = {4} → (π ^ 2).cycleType = {2, 2}) ∧
      (π.cycleType = {3, 2} → (π ^ 2).cycleType = {3} ∧ (π ^ 3).cycleType = {2})) ∧
    ((Finset.univ.filter fun π : Perm (Fin 5) => π.cycleType = {2}).card = 10 ∧
      (Finset.univ.filter fun π : Perm (Fin 5) => π.cycleType = {3}).card = 20 ∧
      (Finset.univ.filter fun π : Perm (Fin 5) => π.cycleType = {2, 2}).card = 15 ∧
      (Finset.univ.filter fun π : Perm (Fin 5) => π.cycleType = {4}).card = 30 ∧
      (Finset.univ.filter fun π : Perm (Fin 5) => π.cycleType = {3, 2}).card = 20 ∧
      (Finset.univ.filter fun π : Perm (Fin 5) => π.cycleType = {5}).card = 24) := by
  decide +kernel

variable (φ : Perm (Fin 5) ≃* (E ≃ₐ[k] E))

omit [IsAlgClosed k] [CharZero k] [Algebra k[X] E] [Algebra (RatFunc k) E]
  [IsScalarTower k[X] (RatFunc k) E] [IsScalarTower k k[X] E] [IsScalarTower k (RatFunc k) E]
  [FiniteDimensional (RatFunc k) E] [Algebra.IsSeparable (RatFunc k) E] in
theorem sum_cycleType (c : Multiset ℕ) {π : Perm (Fin 5)} (hπ : π.cycleType = c) :
    ∑ ρ ∈ Finset.univ.filter (fun ρ : Perm (Fin 5) => ρ.cycleType = c), fixCount (φ ρ) =
      (Finset.univ.filter fun ρ : Perm (Fin 5) => ρ.cycleType = c).card * fixCount (φ π) := by
  rw [← smul_eq_mul, ← Finset.sum_const]
  refine Finset.sum_congr rfl fun ρ hρ => ?_
  have h1 : IsConj π ρ := Perm.isConj_iff_cycleType_eq.2 (hπ.trans (Finset.mem_filter.1 hρ).2.symm)
  obtain ⟨τ, hτ⟩ := isConj_iff.1 h1
  rw [← hτ, map_mul, map_mul, map_inv, fixCount_conj]

theorem sum_order (h : IsTransitiveType (⊤ : Subgroup (E ≃ₐ[k] E)) (genus k E) 2 [2, 4, 5])
    (hG : Nat.card (⊤ : Subgroup (E ≃ₐ[k] E)) = 120) [Finite (E ≃ₐ[k] E)] {d : ℕ} (hd : 2 ≤ d) :
    ∑ ρ ∈ Finset.univ.filter (fun ρ : Perm (Fin 5) => ρ.cycleType.lcm = d), fixCount (φ ρ) =
      60 * (if d ∣ 2 then d.totient else 0) +
      (30 * (if d ∣ 4 then d.totient else 0) + 24 * (if d ∣ 5 then d.totient else 0)) := by
  rw [← h.sum_fixCount hG hd ((Finset.univ.filter fun ρ : Perm (Fin 5) =>
    ρ.cycleType.lcm = d).map φ.toEquiv.toEmbedding) fun σ => ?_, Finset.sum_map]
  · rfl
  · constructor
    · intro hσ
      obtain ⟨ρ, hρ, rfl⟩ := Finset.mem_map.1 hσ
      change orderOf (φ ρ) = d
      rw [φ.orderOf_eq, ← Perm.lcm_cycleType]
      exact (Finset.mem_filter.1 hρ).2
    · intro hσ
      refine Finset.mem_map.2 ⟨φ.symm σ, Finset.mem_filter.2 ⟨Finset.mem_univ _, ?_⟩,
        φ.apply_symm_apply σ⟩
      rw [Perm.lcm_cycleType, φ.symm.orderOf_eq, hσ]

/-- The numbers of fixed points, by cycle type. -/
theorem fixCount_table (hg : genus k E = 4)
    (h : IsTransitiveType (⊤ : Subgroup (E ≃ₐ[k] E)) (genus k E) 2 [2, 4, 5])
    (hG : Nat.card (⊤ : Subgroup (E ≃ₐ[k] E)) = 120) [Finite (E ≃ₐ[k] E)] (π : Perm (Fin 5)) :
    (π.cycleType = {2} → fixCount (φ π) = 6) ∧ (π.cycleType = {3} → fixCount (φ π) = 0) ∧
      (π.cycleType = {2, 2} → fixCount (φ π) = 2) ∧ (π.cycleType = {4} → fixCount (φ π) = 2) ∧
      (π.cycleType = {3, 2} → fixCount (φ π) = 0) ∧ (π.cycleType = {5} → fixCount (φ π) = 4) := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨hty, n2, n3, n22, n4, n6, n5⟩ := cycleTypes_five
  have ho : ∀ ρ : Perm (Fin 5), orderOf (φ ρ) = ρ.cycleType.lcm := fun ρ => by
    rw [φ.orderOf_eq, Perm.lcm_cycleType]
  -- the types that are determined by the order
  have hone : ∀ (d : ℕ) (c : Multiset ℕ), 2 ≤ d →
      (∀ ρ : Perm (Fin 5), ρ.cycleType.lcm = d ↔ ρ.cycleType = c) → π.cycleType = c →
      (Finset.univ.filter fun ρ : Perm (Fin 5) => ρ.cycleType = c).card * fixCount (φ π) =
        60 * (if d ∣ 2 then d.totient else 0) +
        (30 * (if d ∣ 4 then d.totient else 0) + 24 * (if d ∣ 5 then d.totient else 0)) := by
    intro d c hd hc hπ
    rw [← sum_cycleType φ c hπ, ← sum_order φ h hG hd]
    exact Finset.sum_congr (Finset.filter_congr fun ρ _ => (hc ρ).symm) fun _ _ => rfl
  -- the two types of order 2
  have htwo : ∀ ρ ρ' : Perm (Fin 5), ρ.cycleType = {2} → ρ'.cycleType = {2, 2} →
      fixCount (φ ρ) = 6 ∧ fixCount (φ ρ') = 2 := by
    intro ρ ρ' h1 h2
    have h3 := sum_order φ h hG (d := 2) le_rfl
    have h4 : (Finset.univ.filter fun ρ : Perm (Fin 5) => ρ.cycleType.lcm = 2) =
        (Finset.univ.filter fun ρ : Perm (Fin 5) => ρ.cycleType = {2}) ∪
          Finset.univ.filter fun ρ : Perm (Fin 5) => ρ.cycleType = {2, 2} := by
      rw [← Finset.filter_or]
      exact Finset.filter_congr fun ρ _ => (hty ρ).1
    rw [h4, Finset.sum_union (Finset.disjoint_filter.2 fun ρ _ h5 h6 => by
      rw [h5] at h6; exact absurd h6 (by decide)), sum_cycleType φ _ h1, sum_cycleType φ _ h2,
      n2, n22, if_pos dvd_rfl, if_pos (by norm_num), if_neg (by norm_num),
      Nat.totient_prime Nat.prime_two] at h3
    obtain ⟨g₁, -, e₁⟩ := hurwitz_prime (k := k) (σ := φ ρ) (p := 2)
      (by rw [ho]; exact (hty ρ).1.2 (.inl h1))
    obtain ⟨g₂, -, e₂⟩ := hurwitz_prime (k := k) (σ := φ ρ') (p := 2)
      (by rw [ho]; exact (hty ρ').1.2 (.inr h2))
    rw [hg] at e₁ e₂
    push_cast at e₁ e₂
    omega
  have hs2 : ∃ ρ : Perm (Fin 5), ρ.cycleType = {2} := by
    by_contra hc; push_neg at hc
    rw [Finset.filter_false_of_mem fun ρ _ => hc ρ] at n2; simp at n2
  have hs22 : ∃ ρ : Perm (Fin 5), ρ.cycleType = {2, 2} := by
    by_contra hc; push_neg at hc
    rw [Finset.filter_false_of_mem fun ρ _ => hc ρ] at n22; simp at n22
  refine ⟨fun hπ => ?_, fun hπ => ?_, fun hπ => ?_, fun hπ => ?_, fun hπ => ?_, fun hπ => ?_⟩
  · obtain ⟨ρ', h'⟩ := hs22; exact (htwo π ρ' hπ h').1
  · have := hone 3 _ (by norm_num) (fun ρ => (hty ρ).2.1) hπ
    rw [n3, if_neg (by norm_num), if_neg (by norm_num), if_neg (by norm_num)] at this
    omega
  · obtain ⟨ρ, h'⟩ := hs2; exact (htwo ρ π h' hπ).2
  · have := hone 4 _ (by norm_num) (fun ρ => (hty ρ).2.2.1) hπ
    rw [n4, if_neg (by norm_num), if_pos (by norm_num), if_neg (by norm_num),
      show Nat.totient 4 = 2 by decide] at this
    omega
  · have := hone 6 _ (by norm_num) (fun ρ => (hty ρ).2.2.2.2.1) hπ
    rw [n6, if_neg (by norm_num), if_neg (by norm_num), if_neg (by norm_num)] at this
    omega
  · have := hone 5 _ (by norm_num) (fun ρ => (hty ρ).2.2.2.1) hπ
    rw [n5, if_neg (by norm_num), if_neg (by norm_num), if_pos (by norm_num),
      show Nat.totient 5 = 4 by decide] at this
    omega

/-- **Quotients of Bring's curve by cyclic groups.** For a permutation `π` of the coordinates of
the given cycle type, `φ π` fixes `n` points and the quotient by its group has genus `g'`:
(12): 6, 1; (123): 0, 2; (12)(34): 2, 2; (1234): 2, 1; (123)(45): 0, 1; (12345): 4, 0.

Cited result: s40879-023-00706-0#proposition:4.1 (part; missing: the column of the normalisers, and
that the meromorphic functions on the Riemann surface of Bring's curve are this function field; the
genus for the type of order 6 is 1 here and 0 in the source) -/
theorem IsBring.quotient_table {z : Fin 5 → E} (hz : IsBring k z) :
    ∃ φ : Perm (Fin 5) ≃* (E ≃ₐ[k] E), (∀ π i j, φ π (z i / z j) = z (π i) / z (π j)) ∧
      ∀ π, ∀ r ∈ ([({2}, 6, 1), ({3}, 0, 2), ({2, 2}, 2, 2), ({4}, 2, 1), ({3, 2}, 0, 1),
          ({5}, 4, 0)] : List (Multiset ℕ × ℕ × ℕ)), π.cycleType = r.1 →
        fixCount (φ π) = r.2.1 ∧
          IsQuotientGenus k (Subgroup.zpowers (φ π)) (genus k E) r.2.2 := by
  obtain ⟨hg, -, hfin, hG, h⟩ := hz.isTransitiveType
  obtain ⟨φ, hφ⟩ := Hyperelliptic.IsBring.autEquivPerm' hz (by norm_num)
  refine ⟨φ, hφ, fun π r hr hπ => ?_⟩
  have hF := fun ρ => fixCount_table φ hg h hG ρ
  have hty := cycleTypes_five.1
  have ho : orderOf (φ π) = π.cycleType.lcm := by rw [φ.orderOf_eq, Perm.lcm_cycleType]
  have hinv : ∀ {n : ℕ} (i j a b : ℕ), orderOf (φ π) = n → i * a % n = j % n → j * b % n = i % n →
      fixCount (φ π ^ i) = fixCount (φ π ^ j) := fun i j a b h1 h2 h3 => fixCount_pow_eq h1 a b h2 h3
  obtain ⟨t2, t3, t22, t4, t6, t5⟩ := hF π
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl | rfl | rfl | rfl | rfl
  · refine ⟨t2 hπ, ?_⟩
    haveI : Fact (Nat.Prime 2) := ⟨by norm_num⟩
    obtain ⟨g', hq, e⟩ := hurwitz_prime (k := k) (ho.trans ((hty π).1.2 (.inl hπ)))
    rw [t2 hπ, hg] at e; push_cast at e
    obtain rfl : g' = 1 := by omega
    exact hq
  · refine ⟨t3 hπ, ?_⟩
    haveI : Fact (Nat.Prime 3) := ⟨by norm_num⟩
    obtain ⟨g', hq, e⟩ := hurwitz_prime (k := k) (ho.trans ((hty π).2.1.2 hπ))
    rw [t3 hπ, hg] at e; push_cast at e
    obtain rfl : g' = 2 := by omega
    exact hq
  · refine ⟨t22 hπ, ?_⟩
    haveI : Fact (Nat.Prime 2) := ⟨by norm_num⟩
    obtain ⟨g', hq, e⟩ := hurwitz_prime (k := k) (ho.trans ((hty π).1.2 (.inr hπ)))
    rw [t22 hπ, hg] at e; push_cast at e
    obtain rfl : g' = 2 := by omega
    exact hq
  · refine ⟨t4 hπ, ?_⟩
    have h4 := ho.trans ((hty π).2.2.1.2 hπ)
    obtain ⟨g', hq, -, e⟩ := hurwitz_powers (k := k) (by norm_num) h4
    have e3 := hinv 3 1 3 3 h4 rfl rfl
    have e2 := (hF (π ^ 2)).2.2.1 ((hty π).2.2.2.2.2.1 hπ)
    rw [map_pow] at e2
    have e1 := t4 hπ
    rw [hg] at e
    simp only [Finset.sum_Ico_succ_top (show 1 ≤ 3 by norm_num),
      Finset.sum_Ico_succ_top (show 1 ≤ 2 by norm_num),
      Finset.sum_Ico_succ_top (show 1 ≤ 1 by norm_num), Finset.Ico_self, Finset.sum_empty,
      pow_one, e3, e2, e1] at e
    push_cast at e
    obtain rfl : g' = 1 := by omega
    exact hq
  · refine ⟨t6 hπ, ?_⟩
    have h6 := ho.trans ((hty π).2.2.2.2.1.2 hπ)
    obtain ⟨g', hq, -, e⟩ := hurwitz_powers (k := k) (by norm_num) h6
    have e5 := hinv 5 1 5 5 h6 rfl rfl
    have e4 := hinv 4 2 2 2 h6 rfl rfl
    have e2 := (hF (π ^ 2)).2.1 ((hty π).2.2.2.2.2.2 hπ).1
    have e3 := (hF (π ^ 3)).1 ((hty π).2.2.2.2.2.2 hπ).2
    rw [map_pow] at e2 e3
    have e1 := t6 hπ
    rw [hg] at e
    simp only [Finset.sum_Ico_succ_top (show 1 ≤ 5 by norm_num),
      Finset.sum_Ico_succ_top (show 1 ≤ 4 by norm_num),
      Finset.sum_Ico_succ_top (show 1 ≤ 3 by norm_num),
      Finset.sum_Ico_succ_top (show 1 ≤ 2 by norm_num),
      Finset.sum_Ico_succ_top (show 1 ≤ 1 by norm_num), Finset.Ico_self, Finset.sum_empty,
      pow_one, e5, e4, e3, e2, e1] at e
    push_cast at e
    obtain rfl : g' = 1 := by omega
    exact hq
  · refine ⟨t5 hπ, ?_⟩
    haveI : Fact (Nat.Prime 5) := ⟨by norm_num⟩
    obtain ⟨g', hq, e⟩ := hurwitz_prime (k := k) (ho.trans ((hty π).2.2.2.1.2 hπ))
    rw [t5 hπ, hg] at e; push_cast at e
    obtain rfl : g' = 0 := by omega
    exact hq

end perm

end RiemannRoch
