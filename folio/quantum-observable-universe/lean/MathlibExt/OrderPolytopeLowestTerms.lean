/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.LinearExtensionEquality
import MathlibExt.OrderPolytopeNewtonPolygon

/-!
# The lowest exponents from the linear extensions with a descent

Let `P` be a naturally labelled poset on `m` elements. The numerator of its `q`-Ehrhart polynomial is
a sum over the linear extensions `π`, and the coefficient of `x^k` in the term of `π` starts at the
exponent `e(π) = maj π - k des π + k (k + 1) / 2` when `des π ≤ k`
(`OrderPolytopeNewtonPolygon.term_lowest`; Kim and Song, arXiv 1704.05621, Lemma 4.3).

* `exists_fewer`: a linear extension with more than `k` descents can be replaced by one with `k`
  descents, and this lowers `maj - des (des - 1) / 2`.
* `lead_descents` (Lemma 4.4): if some linear extension has a descent and `1 ≤ k ≤ m`, the sum over
  all `π` with a descent starts at the least `e(π)` with `1 ≤ des π ≤ k`.
* `exists_descent_iff`: a linear extension with a descent exists exactly when the poset is not a
  chain.
-/

set_option autoImplicit false

namespace MathlibExt.OrderPolytopeLowestTerms

open Finset Polynomial MathlibExt.PPartitionLinearExtension LinearExtensionMajorIndex
  LinearExtensionEquality OrderPolytopeNewtonPolygon

variable {m : ℕ} {r : Fin m → Fin m → Prop} [DecidableRel r]

/-- The removal of the last descent. -/
theorem exists_pred_des (hr : ∀ x y, r x y → x ≤ y) {π : Equiv.Perm (Fin m)}
    (hπ : π ∈ linearExtensions r) {s : ℕ} (hs : des (descent π) m = s + 1) :
    ∃ σ ∈ linearExtensions r, des (descent σ) m = s ∧
      maj (descent σ) m + (s + 1) ≤ maj (descent π) m := by
  obtain ⟨i, hi, hi0⟩ := exists_ne_zero_of_sum_ne_zero
    (show ∑ i ∈ range (m - 1), descent π i ≠ 0 by
      show des (descent π) m ≠ 0
      omega)
  obtain ⟨c, hc, hmax⟩ := exists_max_image ((range (m - 1)).filter fun i => descent π i ≠ 0) id
    ⟨i, mem_filter.2 ⟨hi, hi0⟩⟩
  obtain ⟨hcm, hc0⟩ := mem_filter.1 hc
  have hc1 : descent π c = 1 := by have := descent_le_one π c; omega
  have hlast : ∀ i, c < i → descent π i = 0 := fun i hci => by
    by_contra h
    rcases Nat.lt_or_ge i (m - 1) with h1 | h1
    · exact absurd (hmax i (mem_filter.2 ⟨mem_range.2 h1, h⟩)) (not_le.2 hci)
    · exact h (descent_eq_zero π (by omega))
  obtain ⟨σ, hσ, hσd⟩ := exists_remove hr hπ hlast
  have h1 : ∀ i, descent π i = descent σ i + if i = c then 1 else 0 := fun i => by
    rw [hσd]; split_ifs with h
    · rw [h, hc1]
    · rfl
  have h2 : des (descent π) m = des (descent σ) m + 1 := by
    rw [des, des, sum_congr rfl fun i _ => h1 i, sum_add_distrib, sum_ite_eq', if_pos hcm]
  have h3 : maj (descent π) m = maj (descent σ) m + (c + 1) := by
    rw [maj, maj, sum_congr rfl fun i _ => by rw [h1 i, mul_add, mul_ite, mul_one, mul_zero],
      sum_add_distrib, sum_ite_eq', if_pos hcm]
  have h4 := des_le_of_late (π := π) (k := c + 1) fun i hi => hlast i hi
  exact ⟨σ, hσ, by omega, by omega⟩

/-- A linear extension with at least `k` descents can be replaced by one with `k` descents. This
lowers `maj - des (des - 1) / 2` by at least the number of descents that are lost. -/
theorem exists_fewer (hr : ∀ x y, r x y → x ≤ y) {k : ℕ} (d : ℕ) :
    ∀ {π : Equiv.Perm (Fin m)}, π ∈ linearExtensions r → des (descent π) m = k + d →
      ∃ τ ∈ linearExtensions r, des (descent τ) m = k ∧
        (maj (descent τ) m : ℤ) - (k.choose 2 : ℕ) + d ≤
          maj (descent π) m - ((k + d).choose 2 : ℕ) := by
  induction d with
  | zero => intro π hπ h; exact ⟨π, hπ, h, by simp⟩
  | succ d ih =>
    intro π hπ h
    obtain ⟨σ, hσ, h1, h2⟩ := exists_pred_des hr hπ (s := k + d) h
    obtain ⟨τ, hτ, h3, h4⟩ := ih hσ h1
    refine ⟨τ, hτ, h3, ?_⟩
    have h5 := choose_two_succ (k + d)
    rw [← Nat.add_assoc, h5]
    push_cast at h4 ⊢
    omega

/-- **Kim and Song, Lemma 4.4.** If some linear extension has a descent and `1 ≤ k ≤ m`, the
coefficient of `x^k` in the sum over the linear extensions with a descent starts at the least value
of `maj π - k des π + k (k + 1) / 2` over those with `1 ≤ des π ≤ k`, with a positive
coefficient. -/
theorem lead_descents (hr : ∀ x y, r x y → x ≤ y)
    (hne : ∃ π ∈ linearExtensions r, 1 ≤ des (descent π) m) {k : ℕ} (hk1 : 1 ≤ k) (hk : k ≤ m) :
    ∃ M c, 0 < c ∧ IsLeast {e | ∃ π ∈ linearExtensions r,
        1 ≤ des (descent π) m ∧ des (descent π) m ≤ k ∧ lowExp π k = e} M ∧
      Lead 1 ((∑ π ∈ linearExtensions r with 1 ≤ des (descent π) m, term π).coeff k) M c := by
  have hfew : ∀ π ∈ linearExtensions r, k < des (descent π) m → ∃ τ ∈ linearExtensions r,
      des (descent τ) m = k ∧
        lowExp τ k < maj (descent π) m - ((des (descent π) m).choose 2 : ℕ) := fun π hπ h => by
    obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_lt h
    obtain ⟨τ, hτ, h1, h2⟩ := exists_fewer hr (d + 1) hπ hd
    refine ⟨τ, hτ, h1, ?_⟩
    have h3 := two_mul_choose k
    have h4 := two_mul_choose (k + 1)
    rw [lowExp, h1, hd]
    rw [← Nat.add_assoc] at h2
    push_cast at h2 h4 ⊢
    nlinarith
  let F := (linearExtensions r).filter fun π =>
    1 ≤ des (descent π) m ∧ des (descent π) m ≤ k
  have hF : F.Nonempty := by
    obtain ⟨π, hπ, h1⟩ := hne
    rcases Nat.lt_or_ge k (des (descent π) m) with h2 | h2
    · obtain ⟨τ, hτ, h3, -⟩ := hfew π hπ h2
      exact ⟨τ, mem_filter.2 ⟨hτ, h3 ▸ hk1, h3.le⟩⟩
    · exact ⟨π, mem_filter.2 ⟨hπ, h1, h2⟩⟩
  obtain ⟨ω, hω, hmin⟩ := exists_min_image F (fun π => lowExp π k) hF
  obtain ⟨hωL, hω1, hωk⟩ := mem_filter.1 hω
  have hmin : ∀ π ∈ linearExtensions r, 1 ≤ des (descent π) m → des (descent π) m ≤ k →
      lowExp ω k ≤ lowExp π k := fun π h1 h2 h3 => hmin π (mem_filter.2 ⟨h1, h2, h3⟩)
  refine ⟨lowExp ω k, ∑ π ∈ linearExtensions r with 1 ≤ des (descent π) m,
    if des (descent π) m ≤ k ∧ lowExp π k = lowExp ω k then 1 else 0, ?_,
    ⟨⟨ω, hωL, hω1, hωk, rfl⟩, fun e ⟨π, h1, h2, h3, h4⟩ => h4 ▸ hmin π h1 h2 h3⟩, ?_⟩
  · refine sum_pos' (fun _ _ => by split_ifs <;> simp) ⟨ω, mem_filter.2 ⟨hωL, hω1⟩, ?_⟩
    rw [if_pos ⟨hωk, rfl⟩]; exact one_pos
  · rw [finset_sum_coeff]
    refine lead_sum _ _ _ _ fun π hπ => ?_
    obtain ⟨hπL, hπ1⟩ := mem_filter.1 hπ
    rcases Nat.lt_or_ge k (des (descent π) m) with h1 | h1
    · rw [if_neg fun h => absurd h.1 (not_le.2 h1)]
      obtain ⟨c, hc⟩ := term_lowest' π hk
      obtain ⟨τ, hτ, h2, h3⟩ := hfew π hπL h1
      exact hc.weaken_low ((hmin τ hτ (h2 ▸ hk1) h2.le).trans_lt h3)
    · have h2 := term_lowest π h1 hk
      split_ifs with h
      · rwa [h.2] at h2
      · exact h2.weaken_low (lt_of_le_of_ne (hmin π hπL hπ1 h1) fun h' => h ⟨h1, h'.symm⟩)

/-- A linear extension with a descent exists exactly when two elements are not comparable. -/
theorem exists_descent_iff (hr : ∀ x y, r x y → x ≤ y) (hrefl : ∀ x, r x x)
    (htrans : ∀ x y z, r x y → r y z → r x z) :
    (∃ π ∈ linearExtensions r, 1 ≤ des (descent π) m) ↔ ∃ x y, ¬ r x y ∧ ¬ r y x := by
  constructor
  · rintro ⟨π, hπ, h⟩
    obtain ⟨i, -, hi⟩ := exists_ne_zero_of_sum_ne_zero (Nat.one_le_iff_ne_zero.1 h)
    obtain ⟨h1, h2⟩ := descent_eq_one_iff.1
      (show descent π i = 1 by have := descent_le_one π i; omega)
    refine ⟨_, _, fun h3 => absurd (hr _ _ h3) (not_le.2 h2), fun h3 => ?_⟩
    have := Fin.le_def.1 (mem_linearExtensions.1 hπ _ _ h3)
    simp at this
  · rintro ⟨x, y, hxy, hyx⟩
    obtain ⟨j, hj, hrj⟩ : ∃ (j : ℕ) (h : j + 1 < m), ¬ r ⟨j, by omega⟩ ⟨j + 1, h⟩ := by
      by_contra hcon
      push_neg at hcon
      have h1 : ∀ (i : Fin m) (l : ℕ) (hl : l < m), (i : ℕ) ≤ l → r i ⟨l, hl⟩ := by
        intro i l hl h
        induction l, h using Nat.le_induction with
        | base => exact hrefl i
        | succ l h ih => exact htrans _ _ _ (ih (by omega)) (hcon l hl)
      rcases le_total x y with h | h
      · exact hxy (h1 x y y.2 h)
      · exact hyx (h1 y x x.2 h)
    let a : Fin m := ⟨j, by omega⟩
    let b : Fin m := ⟨j + 1, hj⟩
    have hsa : Equiv.swap a b a = b := Equiv.swap_apply_left a b
    have hsb : Equiv.swap a b b = a := Equiv.swap_apply_right a b
    refine ⟨Equiv.swap a b, mem_linearExtensions.2 fun u v huv => ?_, ?_⟩
    · have h1 := Fin.le_def.1 (hr _ _ huv)
      have hval : ∀ w, w ≠ a → w ≠ b → Equiv.swap a b w = w := fun w =>
        Equiv.swap_apply_of_ne_of_ne
      refine Fin.le_def.2 ?_
      have ha : (a : ℕ) = j := rfl
      have hb : (b : ℕ) = j + 1 := rfl
      have hne : ∀ w c : Fin m, w ≠ c → (w : ℕ) ≠ c := fun w c h h' => h (Fin.ext h')
      by_cases hua : u = a
      · subst hua
        by_cases hvb : v = b
        · rw [hvb]; omega
        · by_cases hva : v = a
          · rw [hva]
          · rw [hsa, hval v hva hvb] at h1; omega
      · by_cases hub : u = b
        · subst hub
          by_cases hva : v = a
          · rw [hva, hsa, hsb] at huv; exact absurd huv hrj
          · by_cases hvb : v = b
            · rw [hvb]
            · rw [hsb, hval v hva hvb] at h1
              have := hne v a hva; omega
        · rw [hval u hua hub] at h1
          by_cases hva : v = a
          · rw [hva, hsa] at h1; have := hne u b hub; rw [hva]; omega
          · by_cases hvb : v = b
            · rw [hvb, hsb] at h1; rw [hvb]; omega
            · rwa [hval v hva hvb] at h1
    · refine Nat.one_le_iff_ne_zero.2 fun h => ?_
      have h1 := sum_eq_zero_iff.1 h j (mem_range.2 (by omega))
      have h2 := descent_eq_zero_iff.1 h1 hj
      have h2 : Equiv.swap a b a < Equiv.swap a b b := h2
      rw [hsa, hsb] at h2
      exact absurd (Fin.lt_def.1 h2) (by simp [a, b])

end MathlibExt.OrderPolytopeLowestTerms
