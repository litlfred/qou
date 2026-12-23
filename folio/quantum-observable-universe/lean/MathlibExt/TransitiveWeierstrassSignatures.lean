import Mathlib.Data.Rat.Defs
import Mathlib.Tactic

/-!
# The Riemann–Hurwitz arithmetic of a transitive action on Weierstrass points

Let a finite group `G` of order `n` act on a curve of genus `g > 2` that has `g³ - g` Weierstrass
points, and suppose that `G` permutes them transitively. If the stabiliser of one of them has order
`e`, then `n = e (g³ - g)`. The Riemann–Hurwitz formula for the quotient, of genus `h`, with branch
indices `aᵢ ≥ 2`, reads `(2g - 2) / n = 2h - 2 + Σ (1 - 1/aᵢ)`, and the left side is
`2 / (e g (g + 1))`.

`signature_table` finds all solutions in which `e` is 1 or one of the `aᵢ`: the quotient has genus
0, `g ≤ 6`, and `(g, e; aᵢ)` is one of 14 cases. Bring's curve is `(4, 2; 2, 4, 5)` and Klein's
curve is `(3, 7; 2, 3, 7)`. This is the arithmetic step of the classification. The cases
`(3, 3; 2, 3, 9)`, `(4, 1; 2, 3, 15)` and `(6, 2; 2, 3, 7)` need groups that do not exist
(`TriangleGroupsOrder60And72`, `TriangleGroupOrder420`); the other cases are not decided here.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Theorem 3.4.
-/

set_option autoImplicit false

namespace WeierstrassSignature

theorem inv_le {a m : ℕ} (hm : 0 < m) (h : m ≤ a) : (a : ℚ)⁻¹ ≤ (m : ℚ)⁻¹ :=
  inv_anti₀ (by exact_mod_cast hm) (by exact_mod_cast h)

theorem inv_pos' {a : ℕ} (h : 2 ≤ a) : 0 < (a : ℚ)⁻¹ := by
  have : (0 : ℚ) < a := by exact_mod_cast (by omega : 0 < a)
  positivity

/-- Three branch points: `M = e g (g + 1)` is at most 84. -/
theorem three_bounds {M a b c : ℕ} (hM : 12 ≤ M) (ha : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (h : (a : ℚ)⁻¹ + (b : ℚ)⁻¹ + (c : ℚ)⁻¹ = 1 - 2 * (M : ℚ)⁻¹) :
    M ≤ 84 ∧ a ≤ 3 ∧ b ≤ 6 := by
  have hM0 := inv_pos' (a := M) (by omega)
  have hM1 := inv_le (by norm_num) hM
  have hc0 := inv_pos' (a := c) (by omega)
  have i1 := inv_le (by omega) hab
  have i2 := inv_le (by omega) hbc
  norm_num at hM1
  have key : ∀ m : ℕ, 0 < m → (m : ℚ)⁻¹ ≤ (M : ℚ)⁻¹ → M ≤ m := fun m hm h1 => by
    by_contra h2
    have h3 : (m : ℚ) < M := by exact_mod_cast not_le.1 h2
    have := inv_strictAnti₀ (by exact_mod_cast hm : (0 : ℚ) < m) h3
    linarith
  have a3 : a ≤ 3 := by
    by_contra h4
    have := inv_le (a := a) (m := 4) (by norm_num) (by omega)
    norm_num at this
    linarith
  have b6 : b ≤ 6 := by
    by_contra h4
    have h7 := inv_le (a := b) (m := 7) (by norm_num) (by omega)
    have h2 := inv_le (a := a) (m := 2) (by norm_num) ha
    norm_num at h7 h2
    linarith
  refine ⟨key 84 (by norm_num) ?_, a3, b6⟩
  have c5 : ∀ m : ℕ, 0 < m → m ≤ c → (c : ℚ)⁻¹ ≤ (m : ℚ)⁻¹ := fun m h1 h2 => inv_le h1 h2
  have cle : ∀ m : ℕ, 0 < m → c ≤ m → (m : ℚ)⁻¹ ≤ (c : ℚ)⁻¹ := fun m _ h2 =>
    inv_le (by omega) h2
  interval_cases a
  · interval_cases b
    · norm_num at h; linarith
    · rcases Nat.lt_or_ge c 7 with h7 | h7
      · have := cle 6 (by norm_num) (by omega); norm_num at this h; linarith
      · have := c5 7 (by norm_num) h7; norm_num at this h ⊢; linarith
    · rcases Nat.lt_or_ge c 5 with h7 | h7
      · have := cle 4 (by norm_num) (by omega); norm_num at this h; linarith
      · have := c5 5 (by norm_num) h7; norm_num at this h ⊢; linarith
    · have := c5 5 (by norm_num) hbc; norm_num at this h ⊢; linarith
    · have := c5 6 (by norm_num) hbc; norm_num at this h ⊢; linarith
  · interval_cases b
    · rcases Nat.lt_or_ge c 4 with h7 | h7
      · have := cle 3 (by norm_num) (by omega); norm_num at this h; linarith
      · have := c5 4 (by norm_num) h7; norm_num at this h ⊢; linarith
    · have := c5 4 (by norm_num) hbc; norm_num at this h ⊢; linarith
    · have := c5 5 (by norm_num) hbc; norm_num at this h ⊢; linarith
    · have := c5 6 (by norm_num) hbc; norm_num at this h ⊢; linarith

/-- The equation without fractions. -/
theorem three_eq {M a b c : ℕ} (hM : 12 ≤ M) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c)
    (h : (a : ℚ)⁻¹ + (b : ℚ)⁻¹ + (c : ℚ)⁻¹ = 1 - 2 * (M : ℚ)⁻¹) :
    M * (b * c + a * c + a * b) + 2 * (a * b * c) = M * (a * b * c) := by
  have hM' : (M : ℚ) ≠ 0 := by exact_mod_cast (by omega : M ≠ 0)
  have ha' : (a : ℚ) ≠ 0 := by exact_mod_cast (by omega : a ≠ 0)
  have hb' : (b : ℚ) ≠ 0 := by exact_mod_cast (by omega : b ≠ 0)
  have hc' : (c : ℚ) ≠ 0 := by exact_mod_cast (by omega : c ≠ 0)
  field_simp at h
  have : (M : ℚ) * (b * c + a * c + a * b) + 2 * (a * b * c) = M * (a * b * c) := by
    linear_combination h
  exact_mod_cast this

set_option maxHeartbeats 1600000 in
-- 252 linear problems
/-- The finite search, after the bounds. -/
theorem row_table {g e a b c : ℕ} (hg : 3 ≤ g) (hg8 : g ≤ 8) (he : 1 ≤ e) (he7 : e ≤ 7)
    (ha : 2 ≤ a) (ha3 : a ≤ 3) (hab : a ≤ b) (hb6 : b ≤ 6) (hbc : b ≤ c)
    (hmem : e = 1 ∨ e = a ∨ e = b ∨ e = c)
    (h : e * (g * (g + 1)) * (b * c + a * c + a * b) + 2 * (a * b * c) =
      e * (g * (g + 1)) * (a * b * c)) :
    (g = 3 ∧ e = 1 ∧ a = 2 ∧ b = 4 ∧ c = 12) ∨ (g = 3 ∧ e = 1 ∧ a = 2 ∧ b = 6 ∧ c = 6) ∨
      (g = 3 ∧ e = 1 ∧ a = 3 ∧ b = 3 ∧ c = 6) ∨ (g = 3 ∧ e = 1 ∧ a = 3 ∧ b = 4 ∧ c = 4) ∨
      (g = 3 ∧ e = 2 ∧ a = 2 ∧ b = 3 ∧ c = 12) ∨ (g = 3 ∧ e = 2 ∧ a = 2 ∧ b = 4 ∧ c = 6) ∨
      (g = 3 ∧ e = 3 ∧ a = 2 ∧ b = 3 ∧ c = 9) ∨ (g = 3 ∧ e = 7 ∧ a = 2 ∧ b = 3 ∧ c = 7) ∨
      (g = 4 ∧ e = 1 ∧ a = 2 ∧ b = 3 ∧ c = 15) ∨ (g = 4 ∧ e = 1 ∧ a = 2 ∧ b = 5 ∧ c = 5) ∨
      (g = 4 ∧ e = 2 ∧ a = 2 ∧ b = 4 ∧ c = 5) ∨ (g = 5 ∧ e = 1 ∧ a = 2 ∧ b = 3 ∧ c = 10) ∨
      (g = 6 ∧ e = 2 ∧ a = 2 ∧ b = 3 ∧ c = 7) := by
  interval_cases a <;> interval_cases b <;> interval_cases g <;> interval_cases e <;>
    first
    | (exfalso; omega)
    | (have hc : c = 12 := by omega
       subst hc; simp)
    | (have hc : c = 6 := by omega
       subst hc; simp)
    | (have hc : c = 4 := by omega
       subst hc; simp)
    | (have hc : c = 5 := by omega
       subst hc; simp)
    | (have hc : c = 7 := by omega
       subst hc; simp)
    | (have hc : c = 9 := by omega
       subst hc; simp)
    | (have hc : c = 10 := by omega
       subst hc; simp)
    | (have hc : c = 15 := by omega
       subst hc; simp)

/-- The 13 cases with three branch points, as `(g, e, a, b, c)`. -/
def triangleCases : List (ℕ × ℕ × ℕ × ℕ × ℕ) :=
  [(3, 1, 2, 4, 12), (3, 1, 2, 6, 6), (3, 1, 3, 3, 6), (3, 1, 3, 4, 4), (3, 2, 2, 3, 12),
    (3, 2, 2, 4, 6), (3, 3, 2, 3, 9), (3, 7, 2, 3, 7), (4, 1, 2, 3, 15), (4, 1, 2, 5, 5),
    (4, 2, 2, 4, 5), (5, 1, 2, 3, 10), (6, 2, 2, 3, 7)]

/-- **The solutions with three branch points.** -/
theorem triangle_table {g e a b c : ℕ} (hg : 3 ≤ g) (he : 1 ≤ e) (ha : 2 ≤ a) (hab : a ≤ b)
    (hbc : b ≤ c) (hmem : e = 1 ∨ e = a ∨ e = b ∨ e = c)
    (h : (a : ℚ)⁻¹ + (b : ℚ)⁻¹ + (c : ℚ)⁻¹ = 1 - 2 * ((e * (g * (g + 1)) : ℕ) : ℚ)⁻¹) :
    (g, e, a, b, c) ∈ triangleCases := by
  have hG : 12 ≤ g * (g + 1) := by nlinarith
  have hM : 12 ≤ e * (g * (g + 1)) := by nlinarith
  obtain ⟨hM84, ha3, hb6⟩ := three_bounds hM ha hab hbc h
  have heq := three_eq hM ha (by omega) (by omega) h
  have hg8 : g ≤ 8 := by
    by_contra h9
    have : 90 ≤ g * (g + 1) := by nlinarith
    nlinarith
  have he7 : e ≤ 7 := by nlinarith
  clear h
  have hr := row_table hg hg8 he he7 ha ha3 hab hb6 hbc hmem heq
  simpa only [triangleCases, List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] using hr

/-- Four branch points: only `(2, 2, 2, 3)`, with `M = 12`. -/
theorem four_eq {M a b c d : ℕ} (hM : 12 ≤ M) (ha : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (hcd : c ≤ d) (h : (a : ℚ)⁻¹ + (b : ℚ)⁻¹ + (c : ℚ)⁻¹ + (d : ℚ)⁻¹ = 2 - 2 * (M : ℚ)⁻¹) :
    M = 12 ∧ a = 2 ∧ b = 2 ∧ c = 2 ∧ d = 3 := by
  have hM0 := inv_pos' (a := M) (by omega)
  have hM1 := inv_le (by norm_num) hM
  have a2 := inv_le (by norm_num) ha
  have b2 := inv_le (a := b) (m := 2) (by norm_num) (by omega)
  have c2 := inv_le (a := c) (m := 2) (by norm_num) (by omega)
  have d2 := inv_le (a := d) (m := 2) (by norm_num) (by omega)
  norm_num at hM1 a2 b2 c2 d2
  have hc : c = 2 := by
    by_contra hc
    have h1 := inv_le (a := c) (m := 3) (by norm_num) (by omega)
    have h2 := inv_le (a := d) (m := 3) (by norm_num) (by omega)
    norm_num at h1 h2
    linarith
  obtain rfl : b = 2 := by omega
  obtain rfl : a = 2 := by omega
  subst hc
  have hd : d = 3 := by
    by_contra hd
    rcases Nat.lt_or_ge d 3 with h3 | h3
    · obtain rfl : d = 2 := by omega
      norm_num at h
      linarith
    · have h2 := inv_le (a := d) (m := 4) (by norm_num) (by omega)
      norm_num at h2 h
      linarith
  subst hd
  have : (M : ℚ)⁻¹ = (12 : ℚ)⁻¹ := by norm_num at h ⊢; linarith
  exact ⟨by exact_mod_cast inv_injective this, rfl, rfl, rfl, rfl⟩

/-- The contribution of the branch points lies between half their number and their number. -/
theorem branch_bounds (l : List ℕ) (hl : ∀ a ∈ l, 2 ≤ a) :
    (l.length : ℚ) / 2 ≤ (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum ∧
      (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum ≤ l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    obtain ⟨h1, h2⟩ := ih fun b hb => hl b (List.mem_cons_of_mem a hb)
    have ha := hl a List.mem_cons_self
    have h3 := inv_le (by norm_num) ha
    have h4 := inv_pos' ha
    norm_num at h3
    rw [List.map_cons, List.sum_cons, List.length_cons]
    push_cast
    constructor <;> linarith

/-- **The solutions of the Riemann–Hurwitz equation for a transitive action on `g³ - g` Weierstrass
points**, with the branch indices in increasing order.

Cited result: s40879-023-00706-0#theorem:3.4 (part; missing: the Riemann–Hurwitz formula for the
quotient by a group, and which of the 14 cases come from a curve other than the cases with a group
of order 60 and signature 2, 3, 15, of order 72 and of order 420) -/
theorem signature_table {g e h : ℕ} (hg : 3 ≤ g) (he : 1 ≤ e) {l : List ℕ}
    (hs : l.Sorted (· ≤ ·)) (hl : ∀ a ∈ l, 2 ≤ a) (hmem : e = 1 ∨ e ∈ l)
    (hRH : 2 * (h : ℚ) - 2 + (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum =
      2 * ((e * (g * (g + 1)) : ℕ) : ℚ)⁻¹) :
    h = 0 ∧ ((g = 3 ∧ e = 1 ∧ l = [2, 2, 2, 3]) ∨
      ∃ a b c, l = [a, b, c] ∧ (g, e, a, b, c) ∈ triangleCases) := by
  have hG : 12 ≤ g * (g + 1) := by nlinarith
  have hM : 12 ≤ e * (g * (g + 1)) := by nlinarith
  have hM0 := inv_pos' (a := e * (g * (g + 1))) (by omega)
  have hM1 := inv_le (by norm_num) hM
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
    have hh : (2 : ℚ) * h - 2 = 2 * ((e * (g * (g + 1)) : ℕ) : ℚ)⁻¹ := by simpa using hRH
    rcases Nat.lt_or_ge h 2 with h2 | h2
    · obtain rfl : h = 1 := by omega
      norm_num only [Nat.cast_one] at hh
      linarith
    · have : (2 : ℚ) ≤ h := by exact_mod_cast h2
      linarith
  subst h0
  refine ⟨rfl, ?_⟩
  rw [Nat.cast_zero] at hRH
  have l5 : l.length < 5 := by
    by_contra hc
    have : (5 : ℚ) ≤ l.length := by exact_mod_cast not_lt.1 hc
    linarith
  have l3 : 2 < l.length := by
    by_contra hc
    have : (l.length : ℚ) ≤ 2 := by exact_mod_cast not_lt.1 hc
    linarith
  match l, l3, l5, hs, hl, hmem, hRH with
  | [a, b, c], _, _, hs, hl, hmem, hRH =>
    simp only [List.sorted_cons, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
      forall_eq] at hs hl hmem
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at hRH
    exact .inr ⟨a, b, c, rfl, triangle_table hg he hl.1 hs.1.1 hs.2.1 hmem (by linarith)⟩
  | [a, b, c, d], _, _, hs, hl, hmem, hRH =>
    simp only [List.sorted_cons, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
      forall_eq] at hs hl hmem
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at hRH
    obtain ⟨m, rfl, rfl, rfl, rfl⟩ := four_eq hM hl.1 hs.1.1 hs.2.1.1 hs.2.2.1 (by linarith)
    refine .inl ⟨?_, ?_, rfl⟩ <;> nlinarith

end WeierstrassSignature
