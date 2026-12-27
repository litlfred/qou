import MathlibExt.SlotFockTrace

/-!
# Levels that exchange by a scalar flip give the subset basis of a slot

The joint factor `∏_m (1 + x K_m)` of a slot (`SlotFockTrace.fockTrace_eq_prod`) is the sum, over
every set `S` of distinct levels, of the weight `∏_{m ∈ S} x K_m`. It is the character of an exclusion
algebra whose basis is indexed by all subsets of levels. The probe
`computations/probes/n18_braided_fock_levels/` shows that the braided exclusion algebra of the weight
lines of one simple `U_q(sl₂)`-module keeps this basis only up to three levels. This file proves the
other direction: if distinct levels exchange by a scalar flip (a diagonal braiding), the subset basis
exists for any number of levels, over every commutative ring.

The algebra is given by structure constants on the basis `e_S`, `S` a finite set of levels:
`e_S · e_T = μ(S, T) e_{S ∪ T}` with `μ(S, T) = 0` when `S` and `T` meet, and otherwise the product
of the flip scalars `ε t s` over the pairs `s ∈ S`, `t ∈ T` with `t < s`.

* `mu_assoc`: the structure constants are associative,
  `μ(S, T) μ(S ∪ T, U) = μ(T, U) μ(S, T ∪ U)` for all `S, T, U`, so `e_S e_T = μ(S,T) e_{S∪T}`
  defines an associative algebra on the free module with basis the finite sets of levels.
* `mu_self`: `e_m e_m = 0` (exclusion).
* `mu_flip`, `mu_ordered`: for levels `i < j`, `e_i e_j = e_{{i,j}}` and `e_j e_i = ε i j · e_{{i,j}}`,
  so `e_j e_i = ε i j · e_i e_j`: the levels exchange by the scalar `ε i j`.
* `mu_append`: multiplying `e_S` on the right by a level above every level of `S` has coefficient 1,
  so the increasing product of the generators of `S` is `e_S`: the basis is spanned by monomials.
* `skewFockTrace_eq_joint`: the weighted trace over this basis is the joint factor `∏ (1 + x k_m)`.

Nothing here uses a field, a division or a real number. The flip scalars `ε` are arbitrary; for the
classical exterior algebra `ε = -1` is not needed because exclusion is imposed by `mu_self`.
-/

namespace SlotLevelSkewExterior

open Finset

variable {R : Type*} [CommRing R] {ι : Type*} [LinearOrder ι]

/-- The flip sign of a pair of level sets: the product of `ε t s` over `s ∈ S`, `t ∈ T`, `t < s`. -/
def pairSign (ε : ι → ι → R) (S T : Finset ι) : R :=
  ∏ s ∈ S, ∏ t ∈ T, if t < s then ε t s else 1

/-- Structure constants: zero when the level sets meet, the flip sign otherwise. -/
def mu (ε : ι → ι → R) (S T : Finset ι) : R :=
  if Disjoint S T then pairSign ε S T else 0

theorem pairSign_union_left (ε : ι → ι → R) {S T : Finset ι} (U : Finset ι) (h : Disjoint S T) :
    pairSign ε (S ∪ T) U = pairSign ε S U * pairSign ε T U := by
  unfold pairSign; rw [prod_union h]

theorem pairSign_union_right (ε : ι → ι → R) (S : Finset ι) {T U : Finset ι} (h : Disjoint T U) :
    pairSign ε S (T ∪ U) = pairSign ε S T * pairSign ε S U := by
  unfold pairSign; rw [← prod_mul_distrib]
  exact prod_congr rfl (fun s _ => prod_union h)

/-- **Associativity of the structure constants.** -/
theorem mu_assoc (ε : ι → ι → R) (S T U : Finset ι) :
    mu ε S T * mu ε (S ∪ T) U = mu ε T U * mu ε S (T ∪ U) := by
  unfold mu
  by_cases hST : Disjoint S T
  · by_cases hTU : Disjoint T U
    · by_cases hSU : Disjoint S U
      · have h1 : Disjoint (S ∪ T) U := disjoint_union_left.2 ⟨hSU, hTU⟩
        have h2 : Disjoint S (T ∪ U) := disjoint_union_right.2 ⟨hST, hSU⟩
        rw [if_pos hST, if_pos h1, if_pos hTU, if_pos h2, pairSign_union_left ε U hST,
          pairSign_union_right ε S hTU]
        ring
      · have h1 : ¬ Disjoint (S ∪ T) U := fun h => hSU (disjoint_union_left.1 h).1
        have h2 : ¬ Disjoint S (T ∪ U) := fun h => hSU (disjoint_union_right.1 h).2
        rw [if_neg h1, if_neg h2]; ring
    · have h1 : ¬ Disjoint (S ∪ T) U := fun h => hTU (disjoint_union_left.1 h).2
      rw [if_neg h1, if_neg hTU]; ring
  · have h2 : ¬ Disjoint S (T ∪ U) := fun h => hST (disjoint_union_right.1 h).1
    rw [if_neg hST, if_neg h2]; ring

/-- **Exclusion:** `e_m e_m = 0`. -/
theorem mu_self (ε : ι → ι → R) (m : ι) : mu ε {m} {m} = 0 := by
  unfold mu; rw [if_neg]; simp

/-- For `i < j`, `e_i e_j = e_{{i,j}}`. -/
theorem mu_ordered (ε : ι → ι → R) {i j : ι} (h : i < j) : mu ε {i} {j} = 1 := by
  unfold mu pairSign
  rw [if_pos (disjoint_singleton.2 (ne_of_lt h))]
  simp [not_lt.2 (le_of_lt h)]

/-- For `i < j`, `e_j e_i = ε i j · e_{{i,j}}`. -/
theorem mu_flip (ε : ι → ι → R) {i j : ι} (h : i < j) : mu ε {j} {i} = ε i j := by
  unfold mu pairSign
  rw [if_pos (disjoint_singleton.2 (ne_of_gt h))]
  simp [h]

/-- **The levels exchange by a scalar:** `e_j e_i = ε i j · e_i e_j`, both products landing on
the same basis vector `e_{{i,j}}`. -/
theorem flip_relation (ε : ι → ι → R) {i j : ι} (h : i < j) :
    mu ε {j} {i} = ε i j * mu ε {i} {j} ∧ ({j} ∪ {i} : Finset ι) = {i} ∪ {j} := by
  refine ⟨by rw [mu_flip ε h, mu_ordered ε h, mul_one], union_comm _ _⟩

/-- **Increasing monomials:** a level above every level of `S` appends with coefficient 1. -/
theorem mu_append (ε : ι → ι → R) {S : Finset ι} {t : ι} (h : ∀ s ∈ S, s < t) :
    mu ε S {t} = 1 := by
  unfold mu pairSign
  rw [if_pos (disjoint_singleton_right.2 (fun ht => lt_irrefl t (h t ht)))]
  refine prod_eq_one (fun s hs => ?_)
  simp [not_lt.2 (le_of_lt (h s hs))]

/-- The weighted trace over the subset basis: each `e_S`, `S ⊆ s`, weighted `∏_{m ∈ S} x k_m`. -/
def skewFockTrace (x : R) (k : ι → R) (s : Finset ι) : R :=
  ∑ S ∈ s.powerset, ∏ m ∈ S, x * k m

omit [LinearOrder ι] in
/-- **The joint factor.** With a diagonal braiding between levels the subset basis exists, and its
weighted trace is `∏ (1 + x k_m)`, the joint factor of `SlotFockTrace`. -/
theorem skewFockTrace_eq_joint (x : R) (k : ι → R) (s : Finset ι) :
    skewFockTrace x k s = ∏ m ∈ s, (1 + x * k m) :=
  SlotFockTrace.fockTrace_eq_prod x k s

end SlotLevelSkewExterior
