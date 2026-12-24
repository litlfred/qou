/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import HeckeTemperleyLieb.AistonMorton.RowStep
import HeckeTemperleyLieb.AistonMorton.YoungSum

/-!
# Adding one cell to a block of a Young sum

`youngSum_peel`: when the element `k = u + m` is alone in its block of `p` and `p'` adds it to the block
`{u, …, k - 1}`, then `youngSum 1 p' = youngSum 1 p * ∑_{j ≤ m} σ_{k-1} ⋯ σ_{u+j}`.

## References

* A. K. Aiston, H. R. Morton, *Idempotents of Hecke algebras of type A* (1998), Section 4.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AistonMorton

open QOU.BraidKnot.HeckeMurphy QOU.Hecke.TwBasis Equiv Finset
open QOU.Hecke.IwahoriHecke (σ)

variable (K : Type*) [CommRing K] (q : K) {n : ℕ}

/-- The generator `σ_i`, and `0` for `i ≥ n`. -/
def gen (n i : ℕ) : QOU.Hecke.IwahoriHecke K q n := if hi : i < n then σ K q n ⟨i, hi⟩ else 0

theorem gen_of_lt {i : ℕ} (hi : i < n) : gen K q n i = σ K q n ⟨i, hi⟩ := dif_pos hi

/-- The cycle that sends `u + k` to `u` and moves `u, …, u + k - 1` up by one. -/
def cyc (n u : ℕ) : ℕ → Perm (Fin (n + 1))
  | 0 => 1
  | k + 1 => (if hu : u < n then sw ⟨u, hu⟩ else 1) * cyc n (u + 1) k

theorem cyc_inv_of_lt (u k : ℕ) {x : Fin (n + 1)} (hx : (x : ℕ) < u) : (cyc n u k)⁻¹ x = x := by
  induction k generalizing u with
  | zero => rfl
  | succ k ih =>
    rw [cyc, mul_inv_rev, Perm.mul_apply]
    split_ifs with hu
    · rw [sw_inv, Equiv.swap_apply_of_ne_of_ne, ih (u + 1) (by omega)]
      · exact fun h => by rw [h] at hx; simp at hx
      · exact fun h => by rw [h] at hx; simp at hx
    · rw [inv_one, Perm.one_apply, ih (u + 1) (by omega)]

theorem cyc_inv_of_gt (u k : ℕ) {x : Fin (n + 1)} (hx : u + k < (x : ℕ)) : (cyc n u k)⁻¹ x = x := by
  induction k generalizing u with
  | zero => rfl
  | succ k ih =>
    rw [cyc, mul_inv_rev, Perm.mul_apply]
    split_ifs with hu
    · rw [sw_inv, Equiv.swap_apply_of_ne_of_ne, ih (u + 1) (by omega)]
      · exact fun h => by rw [h] at hx; simp at hx
      · exact fun h => by rw [h] at hx; simp at hx
    · rw [inv_one, Perm.one_apply, ih (u + 1) (by omega)]

theorem cyc_inv_start (u k : ℕ) (h : u + k < n + 1) :
    (cyc n u k)⁻¹ ⟨u, by omega⟩ = ⟨u + k, h⟩ := by
  induction k generalizing u with
  | zero => rfl
  | succ k ih =>
    have hu : u < n := by omega
    rw [cyc, dif_pos hu, mul_inv_rev, Perm.mul_apply, sw_inv]
    have h1 : sw (⟨u, hu⟩ : Fin n) ⟨u, by omega⟩ = ⟨u + 1, by omega⟩ :=
      Equiv.swap_apply_left _ _
    rw [h1, ih (u + 1) (by omega)]
    exact Fin.ext (by simp only; omega)

theorem cyc_inv_mid (u k : ℕ) (h : u + k < n + 1) {a : ℕ} (ha : u < a) (hak : a ≤ u + k) :
    (cyc n u k)⁻¹ ⟨a, by omega⟩ = ⟨a - 1, by omega⟩ := by
  induction k generalizing u with
  | zero => omega
  | succ k ih =>
    have hu : u < n := by omega
    rw [cyc, dif_pos hu, mul_inv_rev, Perm.mul_apply, sw_inv]
    rcases Nat.lt_or_ge (u + 1) a with h1 | h1
    · have h2 : sw (⟨u, hu⟩ : Fin n) ⟨a, by omega⟩ = ⟨a, by omega⟩ :=
        Equiv.swap_apply_of_ne_of_ne (fun h => by have := congrArg Fin.val h; simp at this; omega)
          (fun h => by have := congrArg Fin.val h; simp at this; omega)
      rw [h2, ih (u + 1) (by omega) h1 (by omega)]
    · obtain rfl : a = u + 1 := by omega
      have h2 : sw (⟨u, hu⟩ : Fin n) ⟨u + 1, by omega⟩ = ⟨u, by omega⟩ :=
        Equiv.swap_apply_right _ _
      rw [h2, cyc_inv_of_lt (u + 1) k (by simp)]
      exact Fin.ext (by simp)

/-- `T_v σ_{u+k-1} ⋯ σ_u = T_{c v}` for the cycle `c`. -/
theorem Tw_mul_dn (v : Perm (Fin (n + 1))) (u k : ℕ) (h : u + k < n + 1)
    (hv : ∀ a : Fin (n + 1), u ≤ (a : ℕ) → (a : ℕ) < u + k → v⁻¹ a < v⁻¹ ⟨u + k, h⟩) :
    Tw K q n v * RowStep.dn (gen K q n) u k = Tw K q n (cyc n u k * v) := by
  induction k generalizing u with
  | zero => rw [RowStep.dn, cyc, mul_one, one_mul]
  | succ k ih =>
    have hu : u < n := by omega
    have e : (⟨u + 1 + k, by omega⟩ : Fin (n + 1)) = ⟨u + (k + 1), h⟩ := Fin.ext (by simp only; omega)
    rw [RowStep.dn_shift, ← mul_assoc, ih (u + 1) (by omega) fun a h1 h2 => by
      rw [e]; exact hv a (by omega) (by omega), gen_of_lt K q hu, Tw_mul_σ, cyc, dif_pos hu, mul_assoc]
    rw [mul_inv_rev, Perm.mul_apply, Perm.mul_apply]
    have h1 : (cyc n (u + 1) k)⁻¹ (Fin.castSucc ⟨u, hu⟩) = ⟨u, by omega⟩ :=
      cyc_inv_of_lt (u + 1) k (by simp)
    have h2 : (cyc n (u + 1) k)⁻¹ (Fin.succ ⟨u, hu⟩) = ⟨u + 1 + k, by omega⟩ :=
      cyc_inv_start (u + 1) k (by omega)
    rw [h1, h2, e]
    exact hv _ le_rfl (by simp)

variable {p p' : Fin (n + 1) → ℕ} {u m r : ℕ}

/-- **Adding a cell to a block.** -/
theorem youngSum_peel (hk : u + m < n + 1) (h1 : ∀ x : Fin (n + 1), (x : ℕ) ≠ u + m → p' x = p x)
    (h2 : p' ⟨u + m, hk⟩ = r) (h3 : ∀ x : Fin (n + 1), (x : ℕ) ≠ u + m → p x ≠ p ⟨u + m, hk⟩)
    (h4 : ∀ x : Fin (n + 1), (x : ℕ) ≠ u + m → (p x = r ↔ u ≤ (x : ℕ) ∧ (x : ℕ) < u + m)) :
    youngSum K q 1 p' = youngSum K q 1 p
      * ∑ j ∈ range (m + 1), RowStep.dn (gen K q n) (u + j) (m - j) := by
  set k : Fin (n + 1) := ⟨u + m, hk⟩ with hkdef
  have hne : ∀ x : Fin (n + 1), x ≠ k → (x : ℕ) ≠ u + m := fun x hx h => hx (Fin.ext h)
  have hfix : ∀ v ∈ blockPerms p, v k = k := fun v hv => by
    by_contra h
    exact h3 _ (hne _ h) (mem_blockPerms.mp hv k)
  have hr : ∀ x : Fin (n + 1), p' x = r ↔ u ≤ (x : ℕ) ∧ (x : ℕ) ≤ u + m := fun x => by
    by_cases hx : x = k
    · rw [hx, h2]; simp [hkdef]
    · rw [h1 x (hne x hx), h4 x (hne x hx)]
      have := hne x hx
      omega
  -- the cycles preserve the blocks of `p'`
  have hcyc : ∀ j ≤ m, cyc n (u + j) (m - j) ∈ blockPerms p' := fun j hj => by
    have : (cyc n (u + j) (m - j))⁻¹ ∈ blockPerms p' := by
      rw [mem_blockPerms]
      intro x
      rcases Nat.lt_or_ge (x : ℕ) (u + j) with h5 | h5
      · rw [cyc_inv_of_lt _ _ h5]
      rcases Nat.lt_or_ge (u + m) (x : ℕ) with h6 | h6
      · rw [cyc_inv_of_gt _ _ (by omega)]
      have hx : p' x = r := (hr x).mpr ⟨by omega, h6⟩
      rw [hx, hr]
      rcases h5.eq_or_lt with h7 | h7
      · have : (cyc n (u + j) (m - j))⁻¹ x = ⟨u + j + (m - j), by omega⟩ := by
          rw [← cyc_inv_start (u + j) (m - j) (by omega)]
          congr 1
          exact Fin.ext h7.symm
        rw [this]
        exact ⟨by simp only; omega, by simp only; omega⟩
      · have : (cyc n (u + j) (m - j))⁻¹ x = ⟨(x : ℕ) - 1, by omega⟩ :=
          cyc_inv_mid (u + j) (m - j) (by omega) h7 (by omega)
        rw [this]
        exact ⟨by simp only; omega, by simp only; omega⟩
    have h5 := inv_mem_blockPerms this
    rwa [inv_inv] at h5
  have hmem : ∀ v ∈ blockPerms p, v ∈ blockPerms p' := fun v hv => by
    rw [mem_blockPerms]
    intro x
    by_cases hx : x = k
    · rw [hx, hfix v hv]
    · have h5 : v x ≠ k := fun h => hx (v.injective (h.trans (hfix v hv).symm))
      rw [h1 _ (hne _ h5), h1 _ (hne _ hx), mem_blockPerms.mp hv]
  have hcyck : ∀ j ≤ m, ((cyc n (u + j) (m - j) k : Fin (n + 1)) : ℕ) = u + j := fun j hj => by
    have h5 := cyc_inv_start (n := n) (u + j) (m - j) (by omega)
    have h6 : (⟨u + j + (m - j), by omega⟩ : Fin (n + 1)) = k := Fin.ext (by simp only [hkdef]; omega)
    rw [h6, Perm.inv_eq_iff_eq] at h5
    rw [← h5]
  have hprod : ∀ v ∈ blockPerms p, ∀ j ∈ range (m + 1),
      Tw K q n v * RowStep.dn (gen K q n) (u + j) (m - j) = Tw K q n (cyc n (u + j) (m - j) * v) := by
    intro v hv j hj
    have hj' := mem_range.mp hj
    have h6 : (⟨u + j + (m - j), by omega⟩ : Fin (n + 1)) = k := Fin.ext (by simp only [hkdef]; omega)
    refine Tw_mul_dn K q v (u + j) (m - j) (by omega) fun a h7 h8 => ?_
    have hv' := inv_mem_blockPerms hv
    rw [h6, hfix _ hv']
    have ha : a ≠ k := fun h => by rw [h] at h8; simp only [hkdef] at h8; omega
    have h9 : v⁻¹ a ≠ k := fun h => ha (v⁻¹.injective (h.trans (hfix _ hv').symm))
    have h10 : p (v⁻¹ a) = r := by
      rw [mem_blockPerms.mp hv' a, h4 a (hne a ha)]
      omega
    exact ((h4 _ (hne _ h9)).mp h10).2
  have hE : ∀ f : Fin (n + 1) → ℕ, youngSum K q 1 f = ∑ w ∈ blockPerms f, Tw K q n w := fun f =>
    sum_congr rfl fun w _ => by rw [one_pow, one_smul]
  rw [hE, hE, Finset.sum_mul_sum, ← Finset.sum_product']
  symm
  refine Finset.sum_bij (fun x _ => cyc n (u + x.2) (m - x.2) * x.1) (fun x hx => ?_)
    (fun x hx y hy hxy => ?_) (fun w hw => ?_) fun x hx => ?_
  · obtain ⟨hx1, hx2⟩ := mem_product.mp hx
    have h5 := mem_blockPerms.mp (hcyc x.2 (by have := mem_range.mp hx2; omega))
    have h6 := mem_blockPerms.mp (hmem _ hx1)
    rw [mem_blockPerms]
    intro l
    rw [Perm.mul_apply, h5, h6]
  · obtain ⟨hx1, hx2⟩ := mem_product.mp hx
    obtain ⟨hy1, hy2⟩ := mem_product.mp hy
    have h5 := congrArg (fun w : Perm (Fin (n + 1)) => ((w k : Fin (n + 1)) : ℕ)) hxy
    simp only [Perm.mul_apply] at h5
    rw [hfix _ hx1, hfix _ hy1, hcyck _ (by have := mem_range.mp hx2; omega),
      hcyck _ (by have := mem_range.mp hy2; omega)] at h5
    have h6 : x.2 = y.2 := by omega
    simp only [h6] at hxy
    exact Prod.ext (mul_left_cancel hxy) h6
  · have h5 : p' (w k) = r := by rw [mem_blockPerms.mp hw, h2]
    rw [hr] at h5
    set j := ((w k : Fin (n + 1)) : ℕ) - u with hj
    have hjm : j ≤ m := by omega
    set v := (cyc n (u + j) (m - j))⁻¹ * w with hv
    have h6 := mem_blockPerms.mp (inv_mem_blockPerms (hcyc j hjm))
    have h7 : v k = k := by
      rw [hv, Perm.mul_apply, Perm.inv_eq_iff_eq]
      exact Fin.ext (by rw [hcyck j hjm]; omega)
    refine ⟨(v, j), mem_product.mpr ⟨?_, mem_range.mpr (by omega)⟩, ?_⟩
    · rw [mem_blockPerms]
      intro x
      by_cases hx : x = k
      · rw [hx, h7]
      · have h8 : v x ≠ k := fun h => hx (v.injective (h.trans h7.symm))
        rw [← h1 _ (hne _ h8), ← h1 _ (hne _ hx), hv, Perm.mul_apply, h6, mem_blockPerms.mp hw]
    · simp only [hv]
      rw [← mul_assoc, mul_inv_cancel, one_mul]
  · obtain ⟨hx1, hx2⟩ := mem_product.mp hx
    exact hprod _ hx1 _ hx2

end QOU.BraidKnot.AistonMorton
