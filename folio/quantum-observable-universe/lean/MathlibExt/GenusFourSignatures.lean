import MathlibExt.TransitiveWeierstrassSignatures

/-!
# The Riemann–Hurwitz equation in genus 4 for at least 120 automorphisms

`large_signature`: for a group of order `n ≥ 120` of automorphisms of a curve of genus 4, the
quotient has genus 0 and there are three branch points, with `n` and the indices
`120; 2, 4, 5` or `144; 2, 3, 8` or `252; 2, 3, 7`.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Prop. 2.11.
-/

set_option autoImplicit false

namespace WeierstrassSignature

/-- Three branch points. -/
theorem large_triangle {n a b c : ℕ} (hn : 120 ≤ n) (ha : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (h : (a : ℚ)⁻¹ + (b : ℚ)⁻¹ + (c : ℚ)⁻¹ = 1 - 6 * (n : ℚ)⁻¹) :
    (n = 120 ∧ a = 2 ∧ b = 4 ∧ c = 5) ∨ (n = 144 ∧ a = 2 ∧ b = 3 ∧ c = 8) ∨
      (n = 252 ∧ a = 2 ∧ b = 3 ∧ c = 7) := by
  have n0 := inv_pos' (a := n) (by omega)
  have n1 := inv_le (by norm_num) hn
  have c0 := inv_pos' (a := c) (by omega)
  have i1 := inv_le (by omega) hab
  have i2 := inv_le (by omega) hbc
  norm_num only at n1
  have hN : (n : ℚ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  have ha2 : a = 2 := by
    by_contra hne
    have a3 := inv_le (a := a) (m := 3) (by norm_num) (by omega)
    norm_num only at a3
    rcases Nat.lt_or_ge c 4 with h4 | h4
    · obtain ⟨rfl, rfl, rfl⟩ : a = 3 ∧ b = 3 ∧ c = 3 := by omega
      norm_num only at h
      linarith
    · have c4 := inv_le (by norm_num) h4
      norm_num only at c4
      linarith
  subst ha2
  have hb5 : b < 5 := by
    by_contra hc
    have b5 := inv_le (by norm_num) (not_lt.1 hc)
    norm_num only at b5 h
    linarith
  have hfin : ∀ q : ℚ, 6 * (n : ℚ)⁻¹ = 6 * q⁻¹ → (n : ℚ) = q := fun q hq =>
    inv_injective (mul_left_cancel₀ (by norm_num) hq)
  obtain rfl | rfl | rfl : b = 2 ∨ b = 3 ∨ b = 4 := by omega
  · norm_num only at h
    linarith
  · have c9 : c < 9 := by
      by_contra hc
      have := inv_le (by norm_num) (not_lt.1 hc)
      norm_num only at this h
      linarith
    have c7 : 6 < c := by
      by_contra hc
      have := inv_le (a := 6) (by omega) (not_lt.1 hc)
      norm_num only at this h
      linarith
    obtain rfl | rfl : c = 7 ∨ c = 8 := by omega
    · refine .inr (.inr ⟨?_, rfl, rfl, rfl⟩)
      exact_mod_cast hfin 252 (by norm_num at h ⊢; linarith)
    · refine .inr (.inl ⟨?_, rfl, rfl, rfl⟩)
      exact_mod_cast hfin 144 (by norm_num at h ⊢; linarith)
  · have c6 : c < 6 := by
      by_contra hc
      have := inv_le (by norm_num) (not_lt.1 hc)
      norm_num only at this h
      linarith
    obtain rfl | rfl : c = 4 ∨ c = 5 := by omega
    · norm_num only at h
      linarith
    · refine .inl ⟨?_, rfl, rfl, rfl⟩
      exact_mod_cast hfin 120 (by norm_num at h ⊢; linarith)

/-- **Genus 4, at least 120 automorphisms**: the three possible signatures. -/
theorem large_signature {n h : ℕ} (hn : 120 ≤ n) {l : List ℕ} (hs : l.Pairwise (· ≤ ·))
    (hl : ∀ a ∈ l, 2 ≤ a)
    (hRH : 2 * (h : ℚ) - 2 + (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum = 6 * (n : ℚ)⁻¹) :
    (n = 120 ∧ l = [2, 4, 5]) ∨ (n = 144 ∧ l = [2, 3, 8]) ∨ (n = 252 ∧ l = [2, 3, 7]) := by
  have hM0 := inv_pos' (a := n) (by omega)
  have hM1 := inv_le (by norm_num) hn
  norm_num only at hM1
  obtain ⟨b1, b2⟩ := branch_bounds l hl
  have h0 : h = 0 := by
    by_contra hne
    have h1 : (1 : ℚ) ≤ h := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hne
    have hlen : l.length = 0 := by
      by_contra hl0
      have : (1 : ℚ) ≤ l.length := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hl0
      linarith
    rw [List.length_eq_zero_iff.1 hlen] at hRH
    have hh : (2 : ℚ) * h - 2 = 6 * (n : ℚ)⁻¹ := by simpa using hRH
    rcases Nat.lt_or_ge h 2 with h2 | h2
    · obtain rfl : h = 1 := by omega
      norm_num only [Nat.cast_one] at hh
      linarith
    · have : (2 : ℚ) ≤ h := by exact_mod_cast h2
      linarith
  subst h0
  rw [Nat.cast_zero] at hRH
  have l5 : l.length < 5 := by
    by_contra hc
    have : (5 : ℚ) ≤ l.length := by exact_mod_cast not_lt.1 hc
    linarith
  have l3 : 2 < l.length := by
    by_contra hc
    have : (l.length : ℚ) ≤ 2 := by exact_mod_cast not_lt.1 hc
    linarith
  match l, l3, l5, hs, hl, hRH with
  | [a, b, c], _, _, hs, hl, hRH =>
    simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
      forall_eq] at hs hl
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at hRH
    rcases large_triangle hn hl.1 hs.1.1 hs.2.1 (by linarith) with ⟨h1, rfl, rfl, rfl⟩ |
      ⟨h1, rfl, rfl, rfl⟩ | ⟨h1, rfl, rfl, rfl⟩
    · exact .inl ⟨h1, rfl⟩
    · exact .inr (.inl ⟨h1, rfl⟩)
    · exact .inr (.inr ⟨h1, rfl⟩)
  | [a, b, c, d], _, _, hs, hl, hRH =>
    exfalso
    simp only [List.pairwise_cons, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
      forall_eq] at hs hl
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at hRH
    have a2 := inv_le (by norm_num) hl.1
    have b2 := inv_le (by norm_num) hl.2.1
    have c2 := inv_le (by norm_num) hl.2.2.1
    norm_num only at a2 b2 c2
    rcases Nat.lt_or_ge d 3 with h3 | h3
    · obtain ⟨rfl, rfl, rfl, rfl⟩ : a = 2 ∧ b = 2 ∧ c = 2 ∧ d = 2 := by omega
      norm_num only at hRH
      linarith
    · have d3 := inv_le (by norm_num) h3
      norm_num only at d3
      linarith

/-- The same for the list of the ramification indices of a finite set of points. -/
theorem large_signature_of_list {n h : ℕ} (hn : 120 ≤ n) {l : List ℕ} (hl : ∀ a ∈ l, 1 ≤ a)
    (hRH : (6 : ℚ) = n * (2 * h - 2 + (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum)) :
    ∃ m : List ℕ, m.Perm (l.filter (2 ≤ ·)) ∧
      ((n = 120 ∧ m = [2, 4, 5]) ∨ (n = 144 ∧ m = [2, 3, 8]) ∨ (n = 252 ∧ m = [2, 3, 7])) := by
  let m := (l.filter (2 ≤ ·)).insertionSort (· ≤ ·)
  have hp : m.Perm (l.filter (2 ≤ ·)) := List.perm_insertionSort _ _
  refine ⟨m, hp, large_signature (h := h) hn (List.pairwise_insertionSort (· ≤ ·) _)
    (fun a ha => by simpa using (List.mem_filter.1 (hp.mem_iff.1 ha)).2) ?_⟩
  have hN : (n : ℚ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  rw [(hp.map _).sum_eq, sum_filter_two_le l hl, ← div_eq_mul_inv, eq_div_iff hN, mul_comm]
  exact hRH.symm

end WeierstrassSignature
