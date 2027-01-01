import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.BigOperators.Group.Finset.Powerset
import MathlibExt.SlotLevelSkewExterior

/-!
# The slot clause of N18 as a log readout plus the level premise

The cost of a set `s` of slot levels is read from the weighted trace over the subset basis,
`E(s) = F (skewFockTrace x k s)`. Two inputs are used:

* **the level premise** (distinct levels exchange by a scalar flip). It gives the subset basis and the
  joint factor `skewFockTrace x k s = ∏_{m ∈ s} (1 + x k_m)` (`SlotLevelSkewExterior`).
* **the log readout**: `F (a * b) = F a + F b`, `F 1 = 0`. On the Markov trace this is the readout
  whose cluster expansion gives the `n`-body terms (block `cluster-n-body-term`).

From these two, additivity over the levels is a theorem, not a third input
(`levelCost_union`, `levelCost_eq_sum`). It can be stated as the cluster expansion of the cost over
the levels: every cluster term of two or more levels vanishes (`levelCluster_eq_zero`), and the
one-level term is `F (1 + x k_m)` (`levelCluster_singleton`). The cluster term here is the Möbius
inversion of the block `cluster-n-body-term`, with the sign written `(-1)^(|T| + |U|)`, equal to
`(-1)^(|T| - |U|)` for `U ⊆ T`, to avoid subtraction of naturals.

"One function of the joint factor" is weaker. A cost that is one power series in the joint factor
need not be additive (`T2SlotLevelExtensivity.identity_not_pairAdditive`, PR 20033). It is the log
readout that makes it additive.

Over every commutative ring; `F` takes values in any additive commutative group. No logarithm of a
real number is used: the log readout is only the functional equation.
-/

namespace SlotLevelLogCluster

open Finset

variable {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι] {A : Type*} [AddCommGroup A]

/-- The cost of a set of levels, read from the weighted trace over the subset basis. -/
def levelCost (F : R → A) (x : R) (k : ι → R) (s : Finset ι) : A :=
  F (SlotLevelSkewExterior.skewFockTrace x k s)

/-- The cluster term of a set `T` of levels: the Möbius inversion of the cost. -/
def levelCluster (E : Finset ι → A) (T : Finset ι) : A :=
  ∑ U ∈ T.powerset, ((-1 : ℤ) ^ (T.card + U.card)) • E U

/-- **Additivity over levels, from the two inputs.** -/
theorem levelCost_union (F : R → A) (hF : ∀ a b, F (a * b) = F a + F b) (x : R) (k : ι → R)
    {s t : Finset ι} (h : Disjoint s t) :
    levelCost F x k (s ∪ t) = levelCost F x k s + levelCost F x k t := by
  unfold levelCost
  simp only [SlotLevelSkewExterior.skewFockTrace_eq_joint, prod_union h, hF]

/-- Hence the cost is the sum of the one-level costs `F (1 + x k_m)`. -/
theorem levelCost_eq_sum (F : R → A) (hF1 : F 1 = 0) (hF : ∀ a b, F (a * b) = F a + F b)
    (x : R) (k : ι → R) (s : Finset ι) :
    levelCost F x k s = ∑ m ∈ s, F (1 + x * k m) := by
  unfold levelCost
  rw [SlotLevelSkewExterior.skewFockTrace_eq_joint]
  induction s using Finset.induction_on with
  | empty => simp [hF1]
  | insert a s ha ih => rw [prod_insert ha, hF, ih, sum_insert ha]

/-- The signed sum `Σ_{U ⊆ T} (-1)^|U| E(U)` of an additive set function `E U = Σ_{m ∈ U} f m`. -/
theorem signedSum_additive (f : ι → A) (T : Finset ι) :
    ∑ U ∈ T.powerset, ((-1 : ℤ) ^ U.card) • (∑ m ∈ U, f m)
      = if T.card = 1 then -(∑ m ∈ T, f m) else 0 := by
  induction T using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [sum_powerset_insert ha]
    have hins : ∀ U ∈ s.powerset,
        ((-1 : ℤ) ^ (insert a U).card) • (∑ m ∈ insert a U, f m)
          = -(((-1 : ℤ) ^ U.card) • f a) - ((-1 : ℤ) ^ U.card) • (∑ m ∈ U, f m) := by
      intro U hU
      have haU : a ∉ U := fun h => ha (mem_powerset.1 hU h)
      rw [card_insert_of_notMem haU, sum_insert haU, pow_succ, smul_add]
      simp only [mul_neg, mul_one, neg_smul]
      abel
    rw [sum_congr rfl hins, sum_sub_distrib, sum_neg_distrib, ← sum_smul,
      sum_powerset_neg_one_pow_card, card_insert_of_notMem ha]
    by_cases hs : s = ∅
    · subst hs; simp
    · have hc : s.card ≠ 0 := fun h => hs (card_eq_zero.1 h)
      have hc1 : s.card + 1 ≠ 1 := by omega
      rw [if_neg hs, if_neg hc1, zero_smul, neg_zero]
      abel

/-- **Cluster terms of two or more levels vanish.** -/
theorem levelCluster_eq_zero (F : R → A) (hF1 : F 1 = 0) (hF : ∀ a b, F (a * b) = F a + F b)
    (x : R) (k : ι → R) {T : Finset ι} (hT : 2 ≤ T.card) :
    levelCluster (levelCost F x k) T = 0 := by
  unfold levelCluster
  simp only [levelCost_eq_sum F hF1 hF, pow_add, mul_smul]
  rw [← smul_sum, signedSum_additive, if_neg (by omega), smul_zero]

/-- **The one-level cluster term** is the one-level cost. -/
theorem levelCluster_singleton (F : R → A) (hF1 : F 1 = 0)
    (hF : ∀ a b, F (a * b) = F a + F b) (x : R) (k : ι → R) (m : ι) :
    levelCluster (levelCost F x k) {m} = F (1 + x * k m) := by
  unfold levelCluster
  simp only [levelCost_eq_sum F hF1 hF, pow_add, mul_smul]
  rw [← smul_sum, signedSum_additive, if_pos (card_singleton m)]
  simp

end SlotLevelLogCluster
