import Mathlib.Tactic

/-!
# The two sides meet only in the patch, and off-patch moves commute with the patch

Bean `qou-g2ph`, owner item (b), 22:01Z. Pure combinatorics and linear algebra.

* `simplex_in_both_sides`: if two complexes `KL`, `KR` share exactly the vertex set `P`
  (`VL ∩ VR = P`), every simplex lying in both has all its vertices in `P`. So the chiral and the
  mirror side touch only inside the shared patch, and their outer shells only along its rim.
* `supported_comm`: two operators each acting as the identity off its own coordinate set, with
  the two sets disjoint, commute. Off-patch moves (supported away from the patch) therefore
  commute with any patch operator (supported on the patch), whatever the patch operator is.
-/

namespace QOU.Brings.PatchLocality

open Matrix

/-- **The two sides meet only in the patch.** -/
theorem simplex_in_both_sides {V : Type*} [DecidableEq V] (VL VR P : Finset V)
    (hP : VL ∩ VR = P) (σ : Finset V) (hL : σ ⊆ VL) (hR : σ ⊆ VR) : σ ⊆ P := by
  intro v hv; rw [← hP]; exact Finset.mem_inter.2 ⟨hL hv, hR hv⟩

variable {n R : Type*} [Fintype n] [DecidableEq n] [CommRing R]

/-- `M` acts as the identity outside `S` and does not mix `S` with its complement. -/
def SupportedOn (M : Matrix n n R) (S : Finset n) : Prop :=
  ∀ i j, (i ∉ S ∨ j ∉ S) → M i j = if i = j then 1 else 0

/-- Row `i ∉ S`: both products read off `B i j`. -/
theorem row_outside {A B : Matrix n n R} {S T : Finset n} (hST : Disjoint S T)
    (hA : SupportedOn A S) (hB : SupportedOn B T) {i : n} (hi : i ∉ S) (j : n) :
    (A * B) i j = (B * A) i j := by
  have lhs : (A * B) i j = B i j := by
    rw [mul_apply, Finset.sum_eq_single i]
    · rw [hA i i (Or.inl hi), if_pos rfl, one_mul]
    · intro k _ hk; rw [hA i k (Or.inl hi), if_neg (Ne.symm hk), zero_mul]
    · simp
  rw [lhs, mul_apply]
  by_cases hj : j ∈ S
  · -- column `j ∈ S`: `A k j` lives on `k ∈ S`, where `B i k = 0` because `k ∉ T`, `i ≠ k`
    have hjT : j ∉ T := Finset.disjoint_left.1 hST hj
    rw [hB i j (Or.inr hjT), if_neg (fun h => hi (by rw [h]; exact hj))]
    refine (Finset.sum_eq_zero fun k _ => ?_).symm
    by_cases hk : k ∈ S
    · have hkT : k ∉ T := Finset.disjoint_left.1 hST hk
      rw [hB i k (Or.inr hkT), if_neg (fun h => hi (by rw [h]; exact hk)), zero_mul]
    · rw [hA k j (Or.inl hk), if_neg (fun h => hk (by rw [h]; exact hj)), mul_zero]
  · rw [Finset.sum_eq_single j]
    · rw [hA j j (Or.inl hj), if_pos rfl, mul_one]
    · intro k _ hk; rw [hA k j (Or.inr hj), if_neg hk, mul_zero]
    · simp

/-- **Disjointly supported operators commute.** -/
theorem supported_comm {A B : Matrix n n R} {S T : Finset n} (hST : Disjoint S T)
    (hA : SupportedOn A S) (hB : SupportedOn B T) : A * B = B * A := by
  ext i j
  by_cases hi : i ∈ S
  · have hiT : i ∉ T := Finset.disjoint_left.1 hST hi
    exact (row_outside hST.symm hB hA hiT j).symm
  · exact row_outside hST hA hB hi j

end QOU.Brings.PatchLocality
