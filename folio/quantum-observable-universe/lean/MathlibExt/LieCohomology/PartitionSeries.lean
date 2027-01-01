import MathlibExt.LieCohomology.PairCount
import MathlibExt.LieCohomology.SymmetricInvariants

/-!
# The Poincaré series at one place

The partitions of `n` into distinct parts from a set `T` are the subsets of `T` with sum `n`, so
their number is the coefficient of `Xⁿ` in `∏_{i ∈ T} (1 + Xⁱ)`. For the two sets that occur in the
cohomology of `𝔤𝔩_N` this gives, in degrees `n ≤ m`,

* distinct odd parts: `∏_{i ≤ m} (1 + X^{2i+1})` (`card_oddDistinct`),
* distinct parts `≡ 1 mod 4`: `∏_{i ≤ m} (1 + X^{4i+1})` (`card_distinctOneModFour`).

`placesSeries` is the product over `r₁` real and `r₂` complex places, and `normOneSeries` is its
quotient by `1 + X` (`placesSeries_eq`).
-/

set_option autoImplicit false

namespace LieCohomology

open PowerSeries

/-- The coefficients of `∏_{i ∈ T} (1 + Xⁱ)` count the subsets of `T` by their sum. -/
theorem coeff_prod_one_add_X_pow (T : Finset ℕ) (n : ℕ) :
    coeff n (∏ i ∈ T, (1 + X ^ i) : PowerSeries ℕ) =
      (T.powerset.filter fun s => ∑ i ∈ s, i = n).card := by
  rw [Finset.prod_one_add, map_sum, Finset.card_filter]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [Finset.prod_pow_eq_pow_sum, coeff_X_pow]
  exact if_congr eq_comm rfl rfl

/-- Partitions of `n` into distinct parts from `T`, for a set `T` of positive integers. -/
theorem card_partition_distinct (T : Finset ℕ) (hT : ∀ i ∈ T, 0 < i) (n : ℕ)
    (Q : n.Partition → Prop) [Fintype {p : n.Partition // Q p}]
    (hQ : ∀ p, Q p ↔ p.parts.Nodup ∧ ∀ i ∈ p.parts, i ∈ T) :
    Fintype.card {p : n.Partition // Q p} = coeff n (∏ i ∈ T, (1 + X ^ i) : PowerSeries ℕ) := by
  rw [coeff_prod_one_add_X_pow, ← Fintype.card_coe]
  refine Fintype.card_congr
    { toFun := fun p => ⟨⟨p.1.parts, ((hQ _).mp p.2).1⟩, Finset.mem_filter.mpr
        ⟨Finset.mem_powerset.mpr ((hQ _).mp p.2).2, (congrArg Multiset.sum (Multiset.map_id' _)).trans p.1.parts_sum⟩⟩
      invFun := fun s => ⟨⟨s.1.1, fun {i} hi => hT i (Finset.mem_powerset.mp
        (Finset.mem_filter.mp s.2).1 hi), ?_⟩, (hQ _).mpr ⟨s.1.2, Finset.mem_powerset.mp
          (Finset.mem_filter.mp s.2).1⟩⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have := (Finset.mem_filter.mp s.2).2
  rwa [Finset.sum, Multiset.map_id'] at this

/-- The Poincaré series of a complex place, up to degree `m`: one generator in each odd degree. -/
noncomputable def complexSeries (m : ℕ) : PowerSeries ℕ :=
  ∏ i ∈ Finset.range (m + 1), (1 + X ^ (2 * i + 1))

/-- The Poincaré series of a real place, up to degree `m`: one generator in each degree
`≡ 1 mod 4`. -/
noncomputable def realSeries (m : ℕ) : PowerSeries ℕ :=
  ∏ i ∈ Finset.range (m + 1), (1 + X ^ (4 * i + 1))

theorem le_of_mem_parts {n : ℕ} (p : n.Partition) {i : ℕ} (hi : i ∈ p.parts) : i ≤ n :=
  (Multiset.le_sum_of_mem hi).trans_eq p.parts_sum

theorem mem_oddDistincts {n : ℕ} (p : n.Partition) : p ∈ Nat.Partition.oddDistincts n ↔
    p.parts.Nodup ∧ ∀ i ∈ p.parts, i % 2 = 1 := by
  simp only [Nat.Partition.oddDistincts, Nat.Partition.odds, Nat.Partition.distincts,
    Finset.mem_inter, Finset.mem_filter, Finset.mem_univ, true_and, Nat.not_even_iff,
    Nat.Partition.restricted]
  exact and_comm

theorem card_oddDistinct {n m : ℕ} (hn : n ≤ m) :
    Fintype.card (OddDistinct n) = coeff n (complexSeries m) := by
  have h := card_partition_distinct ((Finset.range (m + 1)).image fun i => 2 * i + 1)
    (by simp) n (fun p => p ∈ Nat.Partition.oddDistincts n) fun p => by
      beta_reduce
      rw [mem_oddDistincts]
      refine and_congr_right fun _ => forall₂_congr fun i hi => ?_
      have := le_of_mem_parts p hi
      simp only [Finset.mem_image, Finset.mem_range]
      exact ⟨fun h => ⟨i / 2, by omega, by omega⟩, fun ⟨j, _, h⟩ => by omega⟩
  rw [Finset.prod_image fun i _ j _ hij => by omega] at h
  exact h

theorem card_distinctOneModFour {n m : ℕ} (hn : n ≤ m) :
    Fintype.card (DistinctOneModFour n) = coeff n (realSeries m) := by
  have h := card_partition_distinct ((Finset.range (m + 1)).image fun i => 4 * i + 1)
    (by simp) n (fun p => p ∈ Nat.Partition.oddDistincts n ∧ ∀ i ∈ p.parts, i % 4 = 1) fun p => by
      beta_reduce
      rw [mem_oddDistincts, and_assoc]
      refine and_congr_right fun _ => ⟨fun h i hi => ?_, fun h => ⟨fun i hi => ?_, fun i hi => ?_⟩⟩
      · have := le_of_mem_parts p hi
        have := h.2 i hi
        exact Finset.mem_image.mpr ⟨i / 4, Finset.mem_range.mpr (by omega), by omega⟩
      all_goals
        obtain ⟨j, -, hj⟩ := Finset.mem_image.mp (h i hi)
        omega
  rw [Finset.prod_image fun i _ j _ hij => by omega] at h
  exact h

/-- The factor `1 + X`, from the generator of degree `1`. -/
theorem complexSeries_eq (m : ℕ) :
    complexSeries m = (1 + X) * ∏ i ∈ Finset.range m, (1 + X ^ (2 * i + 3)) := by
  rw [complexSeries, Finset.prod_range_succ', mul_comm]
  simp [mul_add, add_assoc]

/-- The factor `1 + X`, from the generator of degree `1`. -/
theorem realSeries_eq (m : ℕ) :
    realSeries m = (1 + X) * ∏ i ∈ Finset.range m, (1 + X ^ (4 * i + 5)) := by
  rw [realSeries, Finset.prod_range_succ', mul_comm]
  simp [mul_add, add_assoc]

/-- The Poincaré series of `r₁` real and `r₂` complex places, up to degree `m`. -/
noncomputable def placesSeries (r₁ r₂ m : ℕ) : PowerSeries ℕ :=
  realSeries m ^ r₁ * complexSeries m ^ r₂

/-- The Poincaré series of `r₁` real and `r₂` complex places after removing one class of degree
`1`: the exterior algebra on `r₁ + r₂ - 1` classes of degree `1`, on `r₁` classes in each of the
degrees `5, 9, 13, …` and on `r₂` classes in each of the degrees `3, 5, 7, …`. -/
noncomputable def normOneSeries (r₁ r₂ m : ℕ) : PowerSeries ℕ :=
  (1 + X) ^ (r₁ + r₂ - 1) * (∏ i ∈ Finset.range m, (1 + X ^ (4 * i + 5))) ^ r₁ *
    (∏ i ∈ Finset.range m, (1 + X ^ (2 * i + 3))) ^ r₂

theorem placesSeries_eq {r₁ r₂ : ℕ} (h : 0 < r₁ + r₂) (m : ℕ) :
    placesSeries r₁ r₂ m = (1 + X) * normOneSeries r₁ r₂ m := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt h
  rw [placesSeries, normOneSeries, realSeries_eq, complexSeries_eq, mul_pow, mul_pow,
    show r₁ + r₂ - 1 = k by omega]
  have hp : ((1 + X) ^ r₁ * (1 + X) ^ r₂ : PowerSeries ℕ) = (1 + X) * (1 + X) ^ k := by
    rw [← pow_add, ← pow_succ']; congr 1; omega
  generalize (∏ i ∈ Finset.range m, (1 + X ^ (4 * i + 5)) : PowerSeries ℕ) = A
  generalize (∏ i ∈ Finset.range m, (1 + X ^ (2 * i + 3)) : PowerSeries ℕ) = B
  calc (1 + X) ^ r₁ * A ^ r₁ * ((1 + X) ^ r₂ * B ^ r₂)
      = (1 + X) ^ r₁ * (1 + X) ^ r₂ * (A ^ r₁ * B ^ r₂) := by ring
    _ = _ := by rw [hp]; ring

end LieCohomology
