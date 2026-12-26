import QOU.Nuclear.ClosedLayer.Cells
import QOU.Nuclear.ClosedLayer.Count

set_option autoImplicit false

/-!
# The edges of `L_n` in the last six directions
-/

namespace QOU.Nuclear.ClosedLayer

open Finset
variable {M : Type*} [AddCommMonoid M]

set_option maxHeartbeats 1600000 in
theorem dir_20_0 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+0+1) f (1,0,1) = ∑ x ∈ idx (2*h+0), f (tV (2*h+0) x.1 x.2.1) (oV (2*h+0) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => ((-2-((h:ℤ)-1-x.2.2)-((h:ℤ)-x.1)-((h:ℤ)-x.2.1))+((h:ℤ)-x.1)+1, (-2-((h:ℤ)-1-x.2.2)-((h:ℤ)-x.1)-((h:ℤ)-x.2.1))+(((h:ℤ)-1-x.2.2)+1)+1, (-2-((h:ℤ)-1-x.2.2)-((h:ℤ)-x.1)-((h:ℤ)-x.2.1))+((h:ℤ)-x.2.1)+1))
    (fun P => (((h:ℤ)-(P.1-1-((P.1+P.2.1+P.2.2)/2-1))).toNat, ((h:ℤ)-(P.2.2-1-((P.1+P.2.1+P.2.2)/2-1))).toNat, ((h:ℤ)-1-((P.2.1-1-((P.1+P.2.1+P.2.2)/2-1))-1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_20 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_20 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> rw [add_comm] <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_20_1 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+1+1) f (1,0,1) = ∑ x ∈ idx (2*h+1), f (tV (2*h+1) x.1 x.2.1) (oV (2*h+1) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => ((-2-((x.2.2:ℤ)-(h+1))-((x.1:ℤ)-(h+1))-((x.2.1:ℤ)-(h+1)))+((x.1:ℤ)-(h+1))+1, (-2-((x.2.2:ℤ)-(h+1))-((x.1:ℤ)-(h+1))-((x.2.1:ℤ)-(h+1)))+(((x.2.2:ℤ)-(h+1))+1)+1, (-2-((x.2.2:ℤ)-(h+1))-((x.1:ℤ)-(h+1))-((x.2.1:ℤ)-(h+1)))+((x.2.1:ℤ)-(h+1))+1))
    (fun P => (((P.1-1-((P.1+P.2.1+P.2.2)/2-1))+(h+1)).toNat, ((P.2.2-1-((P.1+P.2.1+P.2.2)/2-1))+(h+1)).toNat, (((P.2.1-1-((P.1+P.2.1+P.2.2)/2-1))-1)+(h+1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_20 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_20 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_21_0 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+0+1) f (1,-1,0) = ∑ x ∈ idx (2*h+0), f (tV (2*h+0) x.1 x.2.1) (oV (2*h+0) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => (((h:ℤ)-x.1)+(-2-((h:ℤ)-1-x.2.2)-((h:ℤ)-x.1)-((h:ℤ)-x.2.1))+1, ((h:ℤ)-x.1)+(((h:ℤ)-1-x.2.2)+1)+1, ((h:ℤ)-x.1)+((h:ℤ)-x.2.1)+1))
    (fun P => (((h:ℤ)-((P.1+P.2.1+P.2.2)/2-1)).toNat, ((h:ℤ)-(P.2.2-1-((P.1+P.2.1+P.2.2)/2-1))).toNat, ((h:ℤ)-1-((P.2.1-1-((P.1+P.2.1+P.2.2)/2-1))-1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_21 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_21 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> rw [add_comm] <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_21_1 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+1+1) f (1,-1,0) = ∑ x ∈ idx (2*h+1), f (tV (2*h+1) x.1 x.2.1) (oV (2*h+1) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => (((x.1:ℤ)-(h+1))+(-2-((x.2.2:ℤ)-(h+1))-((x.1:ℤ)-(h+1))-((x.2.1:ℤ)-(h+1)))+1, ((x.1:ℤ)-(h+1))+(((x.2.2:ℤ)-(h+1))+1)+1, ((x.1:ℤ)-(h+1))+((x.2.1:ℤ)-(h+1))+1))
    (fun P => ((((P.1+P.2.1+P.2.2)/2-1)+(h+1)).toNat, ((P.2.2-1-((P.1+P.2.1+P.2.2)/2-1))+(h+1)).toNat, (((P.2.1-1-((P.1+P.2.1+P.2.2)/2-1))-1)+(h+1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_21 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_21 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_23_0 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+0+1) f (0,-1,1) = ∑ x ∈ idx (2*h+0), f (tV (2*h+0) x.1 x.2.1) (oV (2*h+0) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => (((h:ℤ)-x.1)+((h:ℤ)-x.2.1)+1, ((h:ℤ)-x.1)+(((h:ℤ)-1-x.2.2)+1)+1, ((h:ℤ)-x.1)+(-2-((h:ℤ)-1-x.2.2)-((h:ℤ)-x.1)-((h:ℤ)-x.2.1))+1))
    (fun P => (((h:ℤ)-((P.1+P.2.1+P.2.2)/2-1)).toNat, ((h:ℤ)-(P.1-1-((P.1+P.2.1+P.2.2)/2-1))).toNat, ((h:ℤ)-1-((P.2.1-1-((P.1+P.2.1+P.2.2)/2-1))-1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_23 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_23 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> rw [add_comm] <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_23_1 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+1+1) f (0,-1,1) = ∑ x ∈ idx (2*h+1), f (tV (2*h+1) x.1 x.2.1) (oV (2*h+1) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => (((x.1:ℤ)-(h+1))+((x.2.1:ℤ)-(h+1))+1, ((x.1:ℤ)-(h+1))+(((x.2.2:ℤ)-(h+1))+1)+1, ((x.1:ℤ)-(h+1))+(-2-((x.2.2:ℤ)-(h+1))-((x.1:ℤ)-(h+1))-((x.2.1:ℤ)-(h+1)))+1))
    (fun P => ((((P.1+P.2.1+P.2.2)/2-1)+(h+1)).toNat, ((P.1-1-((P.1+P.2.1+P.2.2)/2-1))+(h+1)).toNat, (((P.2.1-1-((P.1+P.2.1+P.2.2)/2-1))-1)+(h+1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_23 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_23 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_30_0 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+0+1) f (1,1,0) = ∑ x ∈ idx (2*h+0), f (tV (2*h+0) x.1 x.2.1) (oV (2*h+0) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => ((-2-((h:ℤ)-1-x.2.2)-((h:ℤ)-x.1)-((h:ℤ)-x.2.1))+((h:ℤ)-x.1)+1, (-2-((h:ℤ)-1-x.2.2)-((h:ℤ)-x.1)-((h:ℤ)-x.2.1))+((h:ℤ)-x.2.1)+1, (-2-((h:ℤ)-1-x.2.2)-((h:ℤ)-x.1)-((h:ℤ)-x.2.1))+(((h:ℤ)-1-x.2.2)+1)+1))
    (fun P => (((h:ℤ)-(P.1-1-((P.1+P.2.1+P.2.2)/2-1))).toNat, ((h:ℤ)-(P.2.1-1-((P.1+P.2.1+P.2.2)/2-1))).toNat, ((h:ℤ)-1-((P.2.2-1-((P.1+P.2.1+P.2.2)/2-1))-1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_30 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_30 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> rw [add_comm] <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_30_1 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+1+1) f (1,1,0) = ∑ x ∈ idx (2*h+1), f (tV (2*h+1) x.1 x.2.1) (oV (2*h+1) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => ((-2-((x.2.2:ℤ)-(h+1))-((x.1:ℤ)-(h+1))-((x.2.1:ℤ)-(h+1)))+((x.1:ℤ)-(h+1))+1, (-2-((x.2.2:ℤ)-(h+1))-((x.1:ℤ)-(h+1))-((x.2.1:ℤ)-(h+1)))+((x.2.1:ℤ)-(h+1))+1, (-2-((x.2.2:ℤ)-(h+1))-((x.1:ℤ)-(h+1))-((x.2.1:ℤ)-(h+1)))+(((x.2.2:ℤ)-(h+1))+1)+1))
    (fun P => (((P.1-1-((P.1+P.2.1+P.2.2)/2-1))+(h+1)).toNat, ((P.2.1-1-((P.1+P.2.1+P.2.2)/2-1))+(h+1)).toNat, (((P.2.2-1-((P.1+P.2.1+P.2.2)/2-1))-1)+(h+1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_30 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_30 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_31_0 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+0+1) f (1,0,-1) = ∑ x ∈ idx (2*h+0), f (tV (2*h+0) x.1 x.2.1) (oV (2*h+0) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => (((h:ℤ)-x.1)+(-2-((h:ℤ)-1-x.2.2)-((h:ℤ)-x.1)-((h:ℤ)-x.2.1))+1, ((h:ℤ)-x.1)+((h:ℤ)-x.2.1)+1, ((h:ℤ)-x.1)+(((h:ℤ)-1-x.2.2)+1)+1))
    (fun P => (((h:ℤ)-((P.1+P.2.1+P.2.2)/2-1)).toNat, ((h:ℤ)-(P.2.1-1-((P.1+P.2.1+P.2.2)/2-1))).toNat, ((h:ℤ)-1-((P.2.2-1-((P.1+P.2.1+P.2.2)/2-1))-1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_31 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_31 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> rw [add_comm] <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_31_1 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+1+1) f (1,0,-1) = ∑ x ∈ idx (2*h+1), f (tV (2*h+1) x.1 x.2.1) (oV (2*h+1) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => (((x.1:ℤ)-(h+1))+(-2-((x.2.2:ℤ)-(h+1))-((x.1:ℤ)-(h+1))-((x.2.1:ℤ)-(h+1)))+1, ((x.1:ℤ)-(h+1))+((x.2.1:ℤ)-(h+1))+1, ((x.1:ℤ)-(h+1))+(((x.2.2:ℤ)-(h+1))+1)+1))
    (fun P => ((((P.1+P.2.1+P.2.2)/2-1)+(h+1)).toNat, ((P.2.1-1-((P.1+P.2.1+P.2.2)/2-1))+(h+1)).toNat, (((P.2.2-1-((P.1+P.2.1+P.2.2)/2-1))-1)+(h+1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_31 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_31 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_32_0 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+0+1) f (0,1,-1) = ∑ x ∈ idx (2*h+0), f (tV (2*h+0) x.1 x.2.1) (oV (2*h+0) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => (((h:ℤ)-x.1)+((h:ℤ)-x.2.1)+1, ((h:ℤ)-x.1)+(-2-((h:ℤ)-1-x.2.2)-((h:ℤ)-x.1)-((h:ℤ)-x.2.1))+1, ((h:ℤ)-x.1)+(((h:ℤ)-1-x.2.2)+1)+1))
    (fun P => (((h:ℤ)-((P.1+P.2.1+P.2.2)/2-1)).toNat, ((h:ℤ)-(P.1-1-((P.1+P.2.1+P.2.2)/2-1))).toNat, ((h:ℤ)-1-((P.2.2-1-((P.1+P.2.1+P.2.2)/2-1))-1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_32 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_32 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> rw [add_comm] <;> congr 1 <;> exact if_congr (by omega) rfl rfl

set_option maxHeartbeats 1600000 in
theorem dir_32_1 (h : ℕ) (f : ℕ → ℕ → M) : dirSum (2*h+1+1) f (0,1,-1) = ∑ x ∈ idx (2*h+1), f (tV (2*h+1) x.1 x.2.1) (oV (2*h+1) x.1 x.2.1) := by
  symm
  refine sum_nbij' (fun x => (((x.1:ℤ)-(h+1))+((x.2.1:ℤ)-(h+1))+1, ((x.1:ℤ)-(h+1))+(-2-((x.2.2:ℤ)-(h+1))-((x.1:ℤ)-(h+1))-((x.2.1:ℤ)-(h+1)))+1, ((x.1:ℤ)-(h+1))+(((x.2.2:ℤ)-(h+1))+1)+1))
    (fun P => ((((P.1+P.2.1+P.2.2)/2-1)+(h+1)).toNat, ((P.1-1-((P.1+P.2.1+P.2.2)/2-1))+(h+1)).toNat, (((P.2.2-1-((P.1+P.2.1+P.2.2)/2-1))-1)+(h+1)).toNat)) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff]
    omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [idx, mem_filter, mem_product, mem_range]
    omega
  · rintro ⟨a, b, s⟩ hx
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨x, y, z⟩ hP
    simp only [box, mem_filter, mem_product, mem_Icc, Prod.mk_add_mk, inL_iff] at hP
    simp only [Prod.mk.injEq]; omega
  · rintro ⟨a, b, s⟩ hx
    simp only [idx, mem_filter, mem_product, mem_range] at hx
    dsimp only
    rw [tet_32 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega),
      oct_32 _ _ _ _ _ (by omega) (by omega) (by omega) (by omega) (by omega)]
    unfold tV oV
    refine congrArg₂ f ?_ ?_ <;> congr 1 <;> exact if_congr (by omega) rfl rfl

end QOU.Nuclear.ClosedLayer
