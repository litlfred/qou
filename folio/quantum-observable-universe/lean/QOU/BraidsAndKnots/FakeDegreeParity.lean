/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Data.List.Count
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Algebra.Order.Ring.Abs

set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Both parities of the major index occur, except on `(2,2)` (bean `qou-8tjd`)

A standard Young tableau of shape `λ = (λ₀ ≥ λ₁ ≥ …)` is recorded by its *ballot word*
`w = r₁ r₂ … r_n`, where `r_i` is the row of the entry `i`. Reading the word left to right, the
letter `r` may be written when row `r` is not yet full and, for `r > 0`, row `r - 1` is strictly
longer than row `r` at that moment (`stepsOK`); at the end every row is full (`complete`). The
major index is `maj w = Σ i` over the descents `i`, the positions with `r_i < r_{i+1}`, which are
the `i` with `i + 1` in a lower row.

Results.

* `exists_completion`: every state reached by a valid prefix extends to a tableau (fill the
  remaining boxes row by row).
* `opposite_parity_tableaux`: for every partition with `λ₀ ≥ 2`, at least two rows, and
  `λ ≠ (2,2)`, there are two tableaux whose major indices have opposite parity. The two words
  share a suffix and differ in a prefix of length `4` or `5` (three cases).
* `abs_sum_sign_lt_card`: a sum of `±1` over a finite set in which both signs occur has absolute
  value below the number of terms.
* `euler_ne_concentrated`: hence the graded Euler characteristic `Σ_T (-1)^{maj T}` of the
  fake-degree object differs from `± #SYT(λ)` for all such `λ`.
* `tableaux`, `mem_tableaux`, `euler_tableaux_ne_concentrated`, `two_two_euler_tableaux`: the
  same two statements for the finite set of all tableaux of shape `λ`.
* `two_two_tableaux`, `two_two_euler`: the shape `(2,2)` has exactly the two tableaux `0011`
  and `0101`, of major index `2` and `4`, so its Euler characteristic is `2 = (-1)^{n(λ)} · 2`.

Prior art: Billey, Konvalinka and Swanson classify the values the major index takes on standard
tableaux of each shape (arXiv:1809.07386), which implies the two-parity statement. The proof here
is independent and elementary. Integer arithmetic only; no measured value enters.

-- Ref: [leitner2026] mass-habiro-plancherel, prop:fake-degree-euler-not-concentrated
-/

namespace QOU.BraidsAndKnots.FakeDegreeParity

/-- Row length `λ_r` (zero past the last row). -/
def row (lam : List ℕ) (r : ℕ) : ℕ := lam.getD r 0

/-- One letter `a` may follow the prefix `p`. -/
def stepOK (lam p : List ℕ) (a : ℕ) : Bool :=
  decide (a < lam.length) && decide (p.count a < row lam a) &&
    (decide (a = 0) || decide (p.count a < p.count (a - 1)))

/-- Every letter of `w` may follow the prefix before it. -/
def stepsOK (lam : List ℕ) : List ℕ → List ℕ → Bool
  | _, [] => true
  | p, a :: w => stepOK lam p a && stepsOK lam (p ++ [a]) w

/-- Every row is full. -/
def complete (lam w : List ℕ) : Bool :=
  (List.range lam.length).all fun r => decide (w.count r = row lam r)

/-- `w` is the ballot word of a standard tableau of shape `lam`. -/
def Tableau (lam w : List ℕ) : Prop := stepsOK lam [] w = true ∧ complete lam w = true

instance (lam w : List ℕ) : Decidable (Tableau lam w) := by unfold Tableau; infer_instance

/-- Major index with positions counted from `i`. -/
def majFrom : ℕ → List ℕ → ℕ
  | i, a :: b :: w => (if a < b then i else 0) + majFrom (i + 1) (b :: w)
  | _, _ => 0

/-- The major index. -/
def maj (w : List ℕ) : ℕ := majFrom 1 w

/-! ## Words and prefixes -/

theorem stepsOK_append (lam : List ℕ) :
    ∀ (p u v : List ℕ), stepsOK lam p (u ++ v) = (stepsOK lam p u && stepsOK lam (p ++ u) v) := by
  intro p u
  induction u generalizing p with
  | nil => intro v; simp [stepsOK]
  | cons a u ih =>
    intro v
    simp only [List.cons_append, stepsOK, ih, List.append_assoc, List.singleton_append,
      List.nil_append, Bool.and_assoc]

/-- The major index of `p ++ [a] ++ s` splits at the letter `a`, which both sides share. -/
theorem majFrom_append (i : ℕ) :
    ∀ (p : List ℕ) (a : ℕ) (s : List ℕ),
      majFrom i (p ++ a :: s) = majFrom i (p ++ [a]) + majFrom (i + p.length) (a :: s) := by
  intro p
  induction p generalizing i with
  | nil => intro a s; simp [majFrom]
  | cons b p ih =>
    intro a s
    cases p with
    | nil => simp [majFrom, add_comm]
    | cons c p =>
      have := ih (i + 1) a s
      simp only [List.cons_append, majFrom] at this ⊢
      rw [this]; simp only [List.length_cons]; ring_nf

/-! ## Completion: fill the remaining boxes row by row -/

/-- Fill rows `0 … j-1` up to their lengths, starting from the prefix `p`. -/
def fillRows (lam p : List ℕ) : ℕ → List ℕ
  | 0 => []
  | j + 1 => fillRows lam p j ++ List.replicate (row lam j - p.count j) j

theorem count_replicate_self (m r : ℕ) : (List.replicate m r).count r = m := by
  simp [List.count_replicate]

theorem count_replicate_ne (m r s : ℕ) (h : s ≠ r) : (List.replicate m r).count s = 0 := by
  simp [List.count_replicate, Ne.symm h]

theorem count_fillRows (lam p : List ℕ) (hp : ∀ r, p.count r ≤ row lam r) :
    ∀ j s, (fillRows lam p j).count s = if s < j then row lam s - p.count s else 0 := by
  intro j
  induction j with
  | zero => intro s; simp [fillRows]
  | succ j ih =>
    intro s
    simp only [fillRows, List.count_append, ih]
    by_cases hs : s = j
    · subst hs; simp [count_replicate_self]
    · rw [count_replicate_ne _ _ _ hs]
      by_cases hlt : s < j
      · simp [hlt, show s < j + 1 by omega]
      · simp [hlt, show ¬ s < j + 1 by omega]

/-- Writing `m` copies of `r` is valid when the rows above `r` are full and `r` has room. -/
theorem stepsOK_replicate (lam : List ℕ) (hanti : ∀ r, row lam (r + 1) ≤ row lam r)
    (r : ℕ) (hr : r < lam.length) :
    ∀ (m : ℕ) (q : List ℕ), q.count r + m ≤ row lam r →
      (r = 0 ∨ q.count (r - 1) = row lam (r - 1)) →
      stepsOK lam q (List.replicate m r) = true := by
  intro m
  induction m with
  | zero => intro q _ _; simp [stepsOK]
  | succ m ih =>
    intro q hroom habove
    rw [List.replicate_succ, stepsOK, Bool.and_eq_true]
    refine ⟨?_, ?_⟩
    · simp only [stepOK, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq]
      refine ⟨⟨hr, by omega⟩, ?_⟩
      by_cases hz : r = 0
      · exact Or.inl hz
      · right
        rcases habove with h0 | h1
        · exact absurd h0 hz
        · have ha : row lam r ≤ row lam (r - 1) := by
            have := hanti (r - 1); rwa [Nat.sub_add_cancel (Nat.pos_of_ne_zero hz)] at this
          omega
    · apply ih
      · simp only [List.count_append, List.count_singleton_self]; omega
      · by_cases hz : r = 0
        · exact Or.inl hz
        · right
          rcases habove with h0 | h1
          · exact absurd h0 hz
          · have hq : (q ++ [r]).count (r - 1) = q.count (r - 1) := by
              rw [List.count_append, List.count_singleton]
              have : ¬ (r == r - 1) = true := by simp; omega
              simp [this]
            rw [hq]; exact h1

theorem stepsOK_fillRows (lam p : List ℕ) (hanti : ∀ r, row lam (r + 1) ≤ row lam r)
    (hp : ∀ r, p.count r ≤ row lam r) :
    ∀ j, j ≤ lam.length → stepsOK lam p (fillRows lam p j) = true := by
  intro j
  induction j with
  | zero => intro _; simp [fillRows, stepsOK]
  | succ j ih =>
    intro hj
    rw [fillRows, stepsOK_append, Bool.and_eq_true]
    refine ⟨ih (by omega), ?_⟩
    have hc := count_fillRows lam p hp j
    apply stepsOK_replicate lam hanti j (by omega)
    · rw [List.count_append, hc j]; simp; have := hp j; omega
    · rcases Nat.eq_zero_or_pos j with hz | hz
      · exact Or.inl hz
      · right
        rw [List.count_append, hc (j - 1), if_pos (by omega)]
        have := hp (j - 1); omega

/-- **Completion (standard).** A prefix whose rows do not overflow, with letters below the
number of rows, extends to a tableau. -/
theorem exists_completion (lam p : List ℕ) (hanti : ∀ r, row lam (r + 1) ≤ row lam r)
    (hp : ∀ r, p.count r ≤ row lam r) (hstep : stepsOK lam [] p = true) :
    ∃ s, Tableau lam (p ++ s) := by
  refine ⟨fillRows lam p lam.length, ?_, ?_⟩
  · rw [stepsOK_append, Bool.and_eq_true]
    exact ⟨hstep, by simpa using stepsOK_fillRows lam p hanti hp lam.length le_rfl⟩
  · simp only [complete, List.all_eq_true, List.mem_range, decide_eq_true_eq]
    intro r hr
    rw [List.count_append, count_fillRows lam p hp, if_pos hr]
    have := hp r; omega

/-! ## Two tableaux of opposite parity -/

theorem majFrom_shift_parity (u v : List ℕ) (a : ℕ) (s : List ℕ) (hl : u.length = v.length)
    (h : (majFrom 1 (u ++ [a]) + majFrom 1 (v ++ [a])) % 2 = 1) :
    (maj (u ++ a :: s) + maj (v ++ a :: s)) % 2 = 1 := by
  rw [maj, maj, majFrom_append 1 u, majFrom_append 1 v, hl]
  omega

/-- A word with letters `≤ 2` fits in the rows when it fits in rows `0, 1, 2`. -/
theorem count_le_row_of (lam w : List ℕ) (hw : ∀ a ∈ w, a ≤ 2) (h0 : w.count 0 ≤ row lam 0)
    (h1 : w.count 1 ≤ row lam 1) (h2 : w.count 2 ≤ row lam 2) : ∀ r, w.count r ≤ row lam r := by
  intro r
  rcases (by omega : r = 0 ∨ r = 1 ∨ r = 2 ∨ 3 ≤ r) with rfl | rfl | rfl | h
  · exact h0
  · exact h1
  · exact h2
  · rw [List.count_eq_zero.mpr (fun hm => by have := hw r hm; omega)]; exact Nat.zero_le _

/-- **Both parities occur (standard).** For a partition with `λ₀ ≥ 2`, at least two rows and
`λ ≠ (2,2)`, two tableaux have major indices of opposite parity. -/
theorem opposite_parity_tableaux (lam : List ℕ) (hpos : ∀ a ∈ lam, 0 < a)
    (hanti : ∀ r, row lam (r + 1) ≤ row lam r) (h0 : 2 ≤ row lam 0) (h1 : 1 ≤ row lam 1)
    (hne : lam ≠ [2, 2]) :
    ∃ w₁ w₂, Tableau lam w₁ ∧ Tableau lam w₂ ∧ (maj w₁ + maj w₂) % 2 = 1 := by
  have hlen : ∀ r, 1 ≤ row lam r → r < lam.length := by
    intro r hr; by_contra h
    simp only [row, List.getD_eq_getElem?_getD] at hr
    rw [show lam[r]? = none from List.getElem?_eq_none (by omega)] at hr
    simp at hr
  -- a generic finishing step: prefixes `u ++ [a]`, `v ++ [a]` with the same letter counts
  have finish : ∀ u v : List ℕ, ∀ a : ℕ, u.length = v.length →
      (∀ r, (u ++ [a]).count r = (v ++ [a]).count r) →
      (∀ r, (u ++ [a]).count r ≤ row lam r) →
      stepsOK lam [] (u ++ [a]) = true → stepsOK lam [] (v ++ [a]) = true →
      (majFrom 1 (u ++ [a]) + majFrom 1 (v ++ [a])) % 2 = 1 →
      ∃ w₁ w₂, Tableau lam w₁ ∧ Tableau lam w₂ ∧ (maj w₁ + maj w₂) % 2 = 1 := by
    intro u v a hl hcnt hrow hsu hsv hpar
    obtain ⟨s, hs⟩ := exists_completion lam (u ++ [a]) hanti hrow hsu
    have hv : Tableau lam (v ++ [a] ++ s) := by
      refine ⟨?_, ?_⟩
      · rw [stepsOK_append, Bool.and_eq_true]
        refine ⟨hsv, ?_⟩
        have := hs.1
        rw [stepsOK_append, Bool.and_eq_true] at this
        -- `stepsOK` depends on the prefix only through its counts
        have key : ∀ (p q w : List ℕ), (∀ r, p.count r = q.count r) →
            stepsOK lam p w = stepsOK lam q w := by
          intro p q w hpq
          induction w generalizing p q with
          | nil => rfl
          | cons b w ih =>
            simp only [stepsOK, stepOK, hpq]
            rw [ih (p ++ [b]) (q ++ [b]) (fun r => by simp [List.count_append, hpq])]
        rw [List.nil_append, ← key _ _ s hcnt]; simpa using this.2
      · have hc := hs.2
        simp only [complete, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hc ⊢
        intro r hr
        have e : ∀ l : List ℕ, (l ++ s).count r = l.count r + s.count r := fun l => by
          rw [List.count_append]
        rw [e, ← hcnt r, ← e]; exact hc r hr
    refine ⟨u ++ [a] ++ s, v ++ [a] ++ s, hs, hv, ?_⟩
    simpa using majFrom_shift_parity u v a s hl hpar
  -- the three cases
  have shape : ∀ a b, row lam 0 = a → row lam 1 = b → row lam 2 = 0 → lam = [a, b] := by
    intro a b ha hb hc
    match lam, hpos, ha, hb, hc with
    | [x, y], _, ha, hb, _ => simp [row] at ha hb; simp [ha, hb]
    | [], _, _, _, _ => simp [row] at h0
    | [_], _, _, _, _ => simp [row] at h1
    | _ :: _ :: z :: _, hp, _, _, hc =>
      simp [row] at hc; have := hp z (by simp); omega
  by_cases hA : 3 ≤ row lam 0
  · -- `0010 …` against `0100 …`
    refine finish [0, 0, 1] [0, 1, 0] 0 rfl
      (fun r => by simp [List.count_cons]; split_ifs <;> omega)
      (count_le_row_of lam _ (by decide)
        (by rw [show List.count 0 ([0, 0, 1] ++ [0]) = 3 from rfl]; omega)
        (by rw [show List.count 1 ([0, 0, 1] ++ [0]) = 1 from rfl]; omega)
        (by rw [show List.count 2 ([0, 0, 1] ++ [0]) = 0 from rfl]; omega)) ?_ ?_ (by decide)
    · simp [stepsOK, stepOK, hlen 0 (by omega), hlen 1 h1]; omega
    · simp [stepsOK, stepOK, hlen 0 (by omega), hlen 1 h1]; omega
  · have h02 : row lam 0 = 2 := by omega
    by_cases hB : row lam 1 = 1
    · by_cases hC : 1 ≤ row lam 2
      · -- `0012 …` against `0102 …`
        refine finish [0, 0, 1] [0, 1, 0] 2 rfl
          (fun r => by simp [List.count_cons]; split_ifs <;> omega)
          (count_le_row_of lam _ (by decide)
            (by rw [show List.count 0 ([0, 0, 1] ++ [2]) = 2 from rfl]; omega)
            (by rw [show List.count 1 ([0, 0, 1] ++ [2]) = 1 from rfl]; omega)
            (by rw [show List.count 2 ([0, 0, 1] ++ [2]) = 1 from rfl]; omega)) ?_ ?_ (by decide)
        · simp [stepsOK, stepOK, hlen 0 (by omega), hlen 1 h1, hlen 2 hC]; omega
        · simp [stepsOK, stepOK, hlen 0 (by omega), hlen 1 h1, hlen 2 hC]; omega
      · -- the shape `(2,1)`: `001` against `010`
        have hlam : lam = [2, 1] := shape 2 1 h02 hB (by omega)
        subst hlam
        exact ⟨[0, 0, 1], [0, 1, 0], by decide, by decide, by decide⟩
    · have h12 : row lam 1 = 2 := by have : row lam 1 ≤ row lam 0 := hanti 0; omega
      by_cases hC : 1 ≤ row lam 2
      · -- `01201 …` against `01021 …`
        refine finish [0, 1, 2, 0] [0, 1, 0, 2] 1 rfl
          (fun r => by simp [List.count_cons]; split_ifs <;> omega)
          (count_le_row_of lam _ (by decide)
            (by rw [show List.count 0 ([0, 1, 2, 0] ++ [1]) = 2 from rfl]; omega)
            (by rw [show List.count 1 ([0, 1, 2, 0] ++ [1]) = 2 from rfl]; omega)
            (by rw [show List.count 2 ([0, 1, 2, 0] ++ [1]) = 1 from rfl]; omega)) ?_ ?_ (by decide)
        · simp [stepsOK, stepOK, hlen 0 (by omega), hlen 1 h1, hlen 2 hC]; omega
        · simp [stepsOK, stepOK, hlen 0 (by omega), hlen 1 h1, hlen 2 hC]; omega
      · exact absurd (shape 2 2 h02 h12 (by omega)) hne

/-! ## The Euler characteristic -/

/-- **Cancellation (standard).** If a finite family of signs `±1` contains both signs, its sum
has absolute value below the number of terms. -/
theorem abs_sum_sign_lt_card {α : Type*} [DecidableEq α] (S : Finset α) (m : α → ℕ)
    (x y : α) (hx : x ∈ S) (hy : y ∈ S) (hxy : (m x + m y) % 2 = 1) :
    |∑ z ∈ S, (-1 : ℤ) ^ m z| < S.card := by
  have hne : x ≠ y := by rintro rfl; omega
  have hsx : (-1 : ℤ) ^ m x + (-1) ^ m y = 0 := by
    rcases Nat.even_or_odd (m x) with h | h
    · have : Odd (m y) := by
        rcases Nat.even_or_odd (m y) with h' | h'
        · exfalso; obtain ⟨a, ha⟩ := h; obtain ⟨b, hb⟩ := h'; omega
        · exact h'
      rw [h.neg_one_pow, this.neg_one_pow]; ring
    · have : Even (m y) := by
        rcases Nat.even_or_odd (m y) with h' | h'
        · exact h'
        · exfalso; obtain ⟨a, ha⟩ := h; obtain ⟨b, hb⟩ := h'; omega
      rw [h.neg_one_pow, this.neg_one_pow]; ring
  have hy' : y ∈ S.erase x := Finset.mem_erase.mpr ⟨hne.symm, hy⟩
  rw [← Finset.add_sum_erase S _ hx, ← Finset.add_sum_erase _ _ hy', ← add_assoc, hsx, zero_add]
  have hb : |∑ z ∈ (S.erase x).erase y, (-1 : ℤ) ^ m z| ≤ ((S.erase x).erase y).card := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    rw [Finset.sum_congr rfl (fun z _ => by rw [abs_pow, abs_neg, abs_one, one_pow])]
    simp
  have hc : (((S.erase x).erase y).card : ℤ) + 2 = S.card := by
    have h1 := Finset.card_erase_add_one hy'
    have h2 := Finset.card_erase_add_one hx
    omega
  linarith

/-- **The fake-degree Euler characteristic is not concentrated (standard).** For every
partition with `λ₀ ≥ 2`, at least two rows and `λ ≠ (2,2)`, and any finite set `S` of words
containing two tableaux of opposite parity (by `opposite_parity_tableaux`, the set of all
tableaux of shape `λ` does), `|Σ_{T ∈ S} (-1)^{maj T}| < #S`, so the sum is not `± #S`. -/
theorem euler_ne_concentrated (lam : List ℕ) (hpos : ∀ a ∈ lam, 0 < a)
    (hanti : ∀ r, row lam (r + 1) ≤ row lam r)
    (h0 : 2 ≤ row lam 0) (h1 : 1 ≤ row lam 1) (hne : lam ≠ [2, 2]) (S : Finset (List ℕ))
    (hS : ∀ w, Tableau lam w → w ∈ S) (N : ℕ) :
    ∑ w ∈ S, (-1 : ℤ) ^ maj w ≠ (-1) ^ N * S.card := by
  obtain ⟨w₁, w₂, h₁, h₂, hp⟩ := opposite_parity_tableaux lam hpos hanti h0 h1 hne
  have hlt := abs_sum_sign_lt_card S maj w₁ w₂ (hS _ h₁) (hS _ h₂) hp
  intro heq
  rw [heq, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul, Nat.abs_cast] at hlt
  exact lt_irrefl _ hlt

/-! ## The shape `(2,2)` -/

/-- All words of length `n` over the letters `0 … k-1`. -/
def allWords (k : ℕ) : ℕ → List (List ℕ)
  | 0 => [[]]
  | n + 1 => (allWords k n).flatMap fun w => (List.range k).map fun a => w ++ [a]

/-- **The shape `(2,2)` has exactly two tableaux (standard, `decide`).** -/
theorem two_two_tableaux :
    (allWords 2 4).filter (fun w => decide (Tableau [2, 2] w)) = [[0, 0, 1, 1], [0, 1, 0, 1]] ∧
      maj [0, 0, 1, 1] = 2 ∧ maj [0, 1, 0, 1] = 4 := by
  decide

/-- **On `(2,2)` the two Euler characteristics agree (standard, `decide`).** With
`n((2,2)) = 0·2 + 1·2 = 2`, the fake-degree Euler characteristic `(-1)^2 + (-1)^4 = 2` equals the
concentrated value `(-1)^2 · 2`. -/
theorem two_two_euler :
    ((-1 : ℤ) ^ maj [0, 0, 1, 1] + (-1) ^ maj [0, 1, 0, 1] = (-1) ^ 2 * 2) := by
  decide

/-! ## The set of all tableaux of a shape -/

theorem mem_allWords (k : ℕ) : ∀ (n : ℕ) (w : List ℕ), w.length = n → (∀ a ∈ w, a < k) →
    w ∈ allWords k n := by
  intro n
  induction n with
  | zero => intro w hw _; simp [allWords, List.length_eq_zero_iff.mp hw]
  | succ n ih =>
    intro w hw hk
    rcases List.eq_nil_or_concat w with h | ⟨L, b, rfl⟩
    · subst h; simp at hw
    · simp only [allWords, List.mem_flatMap, List.mem_map, List.mem_range]
      refine ⟨L, ih L (by simpa using hw) (fun a ha => hk a (by simp [ha])), b,
        hk b (by simp), by simp⟩

theorem length_eq_sum_count (k : ℕ) :
    ∀ w : List ℕ, (∀ a ∈ w, a < k) → w.length = ∑ r ∈ Finset.range k, w.count r := by
  intro w
  induction w with
  | nil => simp
  | cons a w ih =>
    intro hk
    have ha := hk a (by simp)
    rw [List.length_cons, ih (fun b hb => hk b (by simp [hb]))]
    simp only [List.count_cons, Finset.sum_add_distrib]
    congr 1
    rw [Finset.sum_eq_single a]
    · simp
    · intro b _ hb; simp [Ne.symm hb]
    · intro h; exact absurd (Finset.mem_range.mpr ha) h

theorem stepsOK_letters (lam : List ℕ) :
    ∀ (p w : List ℕ), stepsOK lam p w = true → ∀ a ∈ w, a < lam.length := by
  intro p w
  induction w generalizing p with
  | nil => simp
  | cons b w ih =>
    intro h a ha
    simp only [stepsOK, Bool.and_eq_true, stepOK, decide_eq_true_eq] at h
    rcases List.mem_cons.mp ha with rfl | ha
    · exact h.1.1.1
    · exact ih _ h.2 a ha

/-- The finite set of all tableaux of shape `lam`. -/
def tableaux (lam : List ℕ) : Finset (List ℕ) :=
  ((allWords lam.length (∑ r ∈ Finset.range lam.length, row lam r)).filter
    (fun w => decide (Tableau lam w))).toFinset

theorem mem_tableaux (lam w : List ℕ) : w ∈ tableaux lam ↔ Tableau lam w := by
  constructor
  · intro h; simpa [tableaux] using (List.mem_filter.mp (List.mem_toFinset.mp h)).2
  · intro h
    have hk := stepsOK_letters lam [] w h.1
    have hc := h.2
    simp only [complete, List.all_eq_true, List.mem_range, decide_eq_true_eq] at hc
    refine List.mem_toFinset.mpr (List.mem_filter.mpr ⟨mem_allWords _ _ w ?_ hk, by simpa using h⟩)
    rw [length_eq_sum_count _ w hk]
    exact Finset.sum_congr rfl fun r hr => hc r (Finset.mem_range.mp hr)

/-- **The fake-degree Euler characteristic is never concentrated off `(2,2)` (standard).**
Summing `(-1)^{maj T}` over all tableaux of a partition `λ` with `λ₀ ≥ 2`, at least two rows and
`λ ≠ (2,2)` never gives `± #SYT(λ)`. -/
theorem euler_tableaux_ne_concentrated (lam : List ℕ) (hpos : ∀ a ∈ lam, 0 < a)
    (hanti : ∀ r, row lam (r + 1) ≤ row lam r) (h0 : 2 ≤ row lam 0) (h1 : 1 ≤ row lam 1)
    (hne : lam ≠ [2, 2]) (N : ℕ) :
    ∑ w ∈ tableaux lam, (-1 : ℤ) ^ maj w ≠ (-1) ^ N * (tableaux lam).card :=
  euler_ne_concentrated lam hpos hanti h0 h1 hne _ (fun w hw => (mem_tableaux lam w).mpr hw) N

/-- **On `(2,2)` the two agree (standard, `decide`).** The Euler characteristic over all
tableaux of `(2,2)` is `2 = (-1)^{n(λ)} · #SYT` with `n((2,2)) = 2`. -/
theorem two_two_euler_tableaux :
    ∑ w ∈ tableaux [2, 2], (-1 : ℤ) ^ maj w = (-1) ^ 2 * (tableaux [2, 2]).card := by
  decide

end QOU.BraidsAndKnots.FakeDegreeParity
