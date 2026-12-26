import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Group.Multiset.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Zify
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push
import Mathlib.Tactic.Linarith

/-!
# The signature inequality behind Hurwitz's bound

For a genus `h` and ramification indices `e₁, …, e_r ≥ 2`, the number
`s = 2h - 2 + Σ (1 - 1/eᵢ)` is either `≤ 0` or `≥ 1/42` (`signature_ge`), with `1/42` reached
only by `h = 0`, `(e) = (2, 3, 7)`.

* `le_84_of_signature`: **Hurwitz's bound** `N ≤ 84 (g - 1)` from `2g - 2 = N s`, `g ≥ 2`.
* `triple_ge`: `1 - (1/a + 1/b + 1/c) ≥ 1/42` whenever it is positive, for `a, b, c ≥ 2`.
-/

set_option autoImplicit false

namespace RiemannRoch

/-- The three-index case, with `a ≤ b ≤ c`: `42 (abc - bc - ca - ab) ≥ abc` when the left side is
positive. -/
theorem triple_ge_of_le {a b c : ℕ} (ha : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c)
    (hpos : a * b + b * c + c * a < a * b * c) :
    a * b * c ≤ 42 * (a * b * c - (a * b + b * c + c * a)) := by
  have key : (a * b * c : ℤ) ≤ 42 * ((a * b * c : ℤ) - (a * b + b * c + c * a)) := by
    have hpos' : (a * b + b * c + c * a : ℤ) < a * b * c := by exact_mod_cast hpos
    have ha' : (2 : ℤ) ≤ a := by exact_mod_cast ha
    have hab' : (a : ℤ) ≤ b := by exact_mod_cast hab
    have hbc' : (b : ℤ) ≤ c := by exact_mod_cast hbc
    rcases (show a = 2 ∨ a = 3 ∨ 4 ≤ a by omega) with h2 | h3 | h4
    · subst h2
      rcases (show b ≤ 4 ∨ 5 ≤ b by omega) with hb | hb
      · interval_cases b
        · push_cast at hpos' ⊢; nlinarith
        · push_cast at hpos' ⊢
          have : (7 : ℤ) ≤ c := by
            by_contra h; push_neg at h
            have : c ≤ 6 := by omega
            interval_cases c; all_goals norm_num at hpos'
          nlinarith
        · push_cast at hpos' ⊢
          have : (5 : ℤ) ≤ c := by
            by_contra h; push_neg at h
            have : c ≤ 4 := by omega
            interval_cases c; all_goals norm_num at hpos'
          nlinarith
      · have hb' : (5 : ℤ) ≤ b := by exact_mod_cast hb
        push_cast at hpos' ⊢; nlinarith
    · subst h3
      rcases (show b = 3 ∨ 4 ≤ b by omega) with hb | hb
      · subst hb
        push_cast at hpos' ⊢
        have : (4 : ℤ) ≤ c := by
          by_contra h; push_neg at h
          have : c ≤ 3 := by omega
          interval_cases c; all_goals norm_num at hpos'
        nlinarith
      · have hb' : (4 : ℤ) ≤ b := by exact_mod_cast hb
        push_cast at hpos' ⊢; nlinarith
    · have ha4 : (4 : ℤ) ≤ a := by exact_mod_cast h4
      nlinarith [mul_le_mul_of_nonneg_left hbc' (by positivity : (0 : ℤ) ≤ a),
        mul_le_mul_of_nonneg_left hab' (by positivity : (0 : ℤ) ≤ c)]
  have : a * b + b * c + c * a ≤ a * b * c := hpos.le
  zify [this]
  exact key

/-- **Three indices.** `1 - (1/a + 1/b + 1/c) ≥ 1/42` whenever it is positive. -/
theorem triple_ge {a b c : ℕ} (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c)
    (hpos : 0 < 1 - ((a : ℚ)⁻¹ + (b : ℚ)⁻¹ + (c : ℚ)⁻¹)) :
    1 / 42 ≤ 1 - ((a : ℚ)⁻¹ + (b : ℚ)⁻¹ + (c : ℚ)⁻¹) := by
  have key : ∀ x y z : ℕ, 2 ≤ x → x ≤ y → y ≤ z →
      0 < 1 - ((x : ℚ)⁻¹ + (y : ℚ)⁻¹ + (z : ℚ)⁻¹) →
      1 / 42 ≤ 1 - ((x : ℚ)⁻¹ + (y : ℚ)⁻¹ + (z : ℚ)⁻¹) := by
    intro x y z hx hxy hyz hp
    have hx0 : (0 : ℚ) < x := by exact_mod_cast (show 0 < x by omega)
    have hy0 : (0 : ℚ) < y := by exact_mod_cast (show 0 < y by omega)
    have hz0 : (0 : ℚ) < z := by exact_mod_cast (show 0 < z by omega)
    have e : 1 - ((x : ℚ)⁻¹ + (y : ℚ)⁻¹ + (z : ℚ)⁻¹) =
        ((x * y * z : ℚ) - (x * y + y * z + z * x)) / (x * y * z) := by
      rw [eq_div_iff (by positivity)]
      linear_combination (-((y : ℚ) * z)) * mul_inv_cancel₀ hx0.ne' +
        (-((x : ℚ) * z)) * mul_inv_cancel₀ hy0.ne' + (-((x : ℚ) * y)) * mul_inv_cancel₀ hz0.ne'
    rw [e] at hp ⊢
    have hxyz : (0 : ℚ) < x * y * z := by positivity
    have hlt : (x * y + y * z + z * x : ℚ) < x * y * z := by
      have := (div_pos_iff_of_pos_right hxyz).1 hp; linarith
    have hltN : x * y + y * z + z * x < x * y * z := by exact_mod_cast hlt
    have h42 := triple_ge_of_le hx hxy hyz hltN
    have h42' : (x * y * z : ℚ) ≤ 42 * ((x * y * z : ℚ) - (x * y + y * z + z * x)) := by
      have : ((x * y * z : ℕ) : ℚ) ≤ ((42 * (x * y * z - (x * y + y * z + z * x)) : ℕ) : ℚ) := by
        exact_mod_cast h42
      push_cast [Nat.cast_sub hltN.le] at this
      linarith
    rw [le_div_iff₀ hxyz]
    linarith
  rcases le_total a b with h1 | h1 <;> rcases le_total b c with h2 | h2 <;>
    rcases le_total a c with h3 | h3
  all_goals first
    | (have := key a b c (by omega) h1 h2 (by linarith); linarith)
    | (have := key a c b (by omega) h3 h2 (by linarith); linarith)
    | (have := key b a c (by omega) h1 h3 (by linarith); linarith)
    | (have := key b c a (by omega) h2 h3 (by linarith); linarith)
    | (have := key c a b (by omega) h3 h1 (by linarith); linarith)
    | (have := key c b a (by omega) h2 h1 (by linarith); linarith)

theorem term_nonneg {a : ℕ} (ha : 1 ≤ a) : 0 ≤ 1 - (a : ℚ)⁻¹ := by
  have : (1 : ℚ) ≤ a := by exact_mod_cast ha
  have : (a : ℚ)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ this
  linarith

theorem half_le_term {a : ℕ} (ha : 2 ≤ a) : 1 / 2 ≤ 1 - (a : ℚ)⁻¹ := by
  have : (2 : ℚ) ≤ a := by exact_mod_cast ha
  have : (a : ℚ)⁻¹ ≤ 1 / 2 := by rw [one_div]; exact inv_anti₀ (by norm_num) this
  linarith

theorem term_lt_one (a : ℕ) : 1 - (a : ℚ)⁻¹ ≤ 1 := by
  have : (0 : ℚ) ≤ (a : ℚ)⁻¹ := by positivity
  linarith

theorem sum_filter_two (l : List ℕ) (hl : ∀ a ∈ l, 1 ≤ a) :
    (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum =
      ((l.filter fun a => 2 ≤ a).map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have ih' := ih fun b hb => hl b (List.mem_cons_of_mem a hb)
    by_cases h : 2 ≤ a
    · rw [List.filter_cons_of_pos (by simpa using h), List.map_cons, List.map_cons, List.sum_cons,
        List.sum_cons, ih']
    · rw [List.filter_cons_of_neg (by simpa using h), List.map_cons, List.sum_cons, ih']
      have : a = 1 := by have := hl a (List.mem_cons_self); omega
      subst this; norm_num

theorem sum_terms_nonneg (l : List ℕ) (hl : ∀ a ∈ l, 1 ≤ a) :
    0 ≤ (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum :=
  List.sum_nonneg fun x hx => by
    obtain ⟨a, ha, rfl⟩ := List.mem_map.1 hx
    exact term_nonneg (hl a ha)

/-- **The signature inequality.** If `s = 2h - 2 + Σ (1 - 1/eᵢ)` is positive, with all `eᵢ ≥ 1`,
then `s ≥ 1/42`. -/
theorem signature_ge (h : ℕ) (l : List ℕ) (hl : ∀ a ∈ l, 1 ≤ a)
    (hpos : 0 < (2 * h - 2 : ℚ) + (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum) :
    1 / 42 ≤ (2 * h - 2 : ℚ) + (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum := by
  rw [sum_filter_two l hl] at hpos ⊢
  set m := l.filter fun a => 2 ≤ a
  have hm : ∀ a ∈ m, 2 ≤ a := fun a ha => by simpa using (List.mem_filter.1 ha).2
  have hm1 : ∀ a ∈ m, 1 ≤ a := fun a ha => by have := hm a ha; omega
  have hS := sum_terms_nonneg m hm1
  rcases Nat.lt_or_ge h 1 with h0 | h1
  · have h0 : h = 0 := by omega
    subst h0
    push_cast at hpos ⊢
    match m, hm, hm1 with
    | [], _, _ => simp at hpos; linarith
    | [a], _, _ =>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at hpos
      have := term_lt_one a; linarith
    | [a, b], _, _ =>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at hpos
      have := term_lt_one a; have := term_lt_one b; linarith
    | [a, b, c], hm, _ =>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at hpos ⊢
      have := triple_ge (hm a (by simp)) (hm b (by simp)) (hm c (by simp)) (by linarith)
      linarith
    | [a, b, c, d], hm, _ =>
      simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil] at hpos ⊢
      have key : ∀ x : ℕ, 2 ≤ x → (1 - (x : ℚ)⁻¹ = 1 / 2 ∧ x = 2) ∨ 2 / 3 ≤ 1 - (x : ℚ)⁻¹ := by
        intro x hx
        rcases (show x = 2 ∨ 3 ≤ x by omega) with h2 | h3
        · left; subst h2; norm_num
        · right
          have : (3 : ℚ) ≤ x := by exact_mod_cast h3
          have : (x : ℚ)⁻¹ ≤ 1 / 3 := by rw [one_div]; exact inv_anti₀ (by norm_num) this
          linarith
      have ha := half_le_term (hm a (by simp))
      have hb := half_le_term (hm b (by simp))
      have hc := half_le_term (hm c (by simp))
      have hd := half_le_term (hm d (by simp))
      rcases key a (hm a (by simp)) with ⟨ea, -⟩ | ea <;>
        rcases key b (hm b (by simp)) with ⟨eb, -⟩ | eb <;>
        rcases key c (hm c (by simp)) with ⟨ec, -⟩ | ec <;>
        rcases key d (hm d (by simp)) with ⟨ed, -⟩ | ed <;>
        linarith
    | a :: b :: c :: d :: e :: rest, hm, hm1 =>
      simp only [List.map_cons, List.sum_cons] at hpos ⊢
      have ha := half_le_term (hm a (by simp))
      have hb := half_le_term (hm b (by simp))
      have hc := half_le_term (hm c (by simp))
      have hd := half_le_term (hm d (by simp))
      have he := half_le_term (hm e (by simp))
      have hr := sum_terms_nonneg rest fun x hx => hm1 x (by simp [hx])
      linarith
  · rcases Nat.lt_or_ge h 2 with h2 | h2
    · have h1' : h = 1 := by omega
      subst h1'
      push_cast at hpos ⊢
      match m, hm, hm1 with
      | [], _, _ => simp at hpos
      | a :: rest, hm, hm1 =>
        simp only [List.map_cons, List.sum_cons] at hpos ⊢
        have ha := half_le_term (hm a (by simp))
        have hr := sum_terms_nonneg rest fun x hx => hm1 x (by simp [hx])
        linarith
    · have : (2 : ℚ) ≤ h := by exact_mod_cast h2
      linarith

/-- **Hurwitz's bound, from a signature.** If `2g - 2 = N (2h - 2 + Σ (1 - 1/eᵢ))` with `g ≥ 2`
and all `eᵢ ≥ 1`, then `N ≤ 84 (g - 1)`. -/
theorem le_84_of_signature {g h N : ℕ} (hg : 2 ≤ g) (l : List ℕ) (hl : ∀ a ∈ l, 1 ≤ a)
    (heq : (2 * g - 2 : ℚ) = N * ((2 * h - 2 : ℚ) + (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum)) :
    N ≤ 84 * (g - 1) := by
  set s := (2 * h - 2 : ℚ) + (l.map fun a : ℕ => 1 - (a : ℚ)⁻¹).sum
  have hg' : (2 : ℚ) ≤ g := by exact_mod_cast hg
  have hN0 : (0 : ℚ) ≤ N := Nat.cast_nonneg N
  have hs : 0 < s := by
    by_contra hle
    push_neg at hle
    have : (N : ℚ) * s ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hN0 hle
    linarith
  have h42 := signature_ge h l hl hs
  have : (N : ℚ) ≤ 84 * ((g : ℚ) - 1) := by nlinarith
  have hc : ((84 * (g - 1) : ℕ) : ℚ) = 84 * ((g : ℚ) - 1) := by
    push_cast [Nat.cast_sub (show 1 ≤ g by omega)]; ring
  exact_mod_cast (hc ▸ this : (N : ℚ) ≤ ((84 * (g - 1) : ℕ) : ℚ))

end RiemannRoch
