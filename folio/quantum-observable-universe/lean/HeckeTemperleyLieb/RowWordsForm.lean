import HeckeTemperleyLieb.RowWords
import Mathlib.Algebra.BigOperators.Intervals

/-!
# The invariant form on words, and when it vanishes

On functions of words of length `n` in the letters `0, …, d − 1` put
`⟨u, v⟩ = Σ_w g(w)·u(w)·v(w)`, with `g(w) = Q^{#{i < j : w_i ≤ w_j}}` (`pair`). The Hecke operators
are self-adjoint (`pair_T`).

`opE b` replaces one letter `b + 1` by `b` and `opF b` one letter `b` by `b + 1`, with signs and
powers of `Q`. They commute with the Hecke operators (`opE_T`, `opF_T`) and are adjoint to each other
(`pair_opE`).

**`pair_eq_zero`.** Let `1 + Q + ⋯ + Q^{m−1} = 0`, and let `u`, `v` be killed by the `opF b`, `opE b`
for `b, b + 1` among `m` consecutive letters, where every word in the support of `u` has one of these
letters. Then `⟨u, v⟩ = 0`.

The reason: split the sum by the first of the `m` letters that occurs in `w`. By invariance the part
where it is `b` is `Q` times the part where it is `b + 1`. So the parts are in the ratio
`Q^{m−1} : ⋯ : Q : 1`, and their sum is `1 + Q + ⋯ + Q^{m−1}` times the last one.

-- Ref: [dipper-james1986] R. Dipper, G. James, Representations of Hecke algebras of general linear
--   groups, §4
-/

set_option autoImplicit false

namespace QOU.BraidKnot.RowWords

open Finset

variable {K : Type*} [CommRing K] (Q : K)

/-! ### Sums over words -/

/-- The sum over the words of length `n` in the letters `0, …, d − 1`. -/
def sumW (d : ℕ) : ℕ → (List ℕ → K) → K
  | 0, u => u []
  | n + 1, u => ∑ a ∈ range d, sumW d n fun l => u (a :: l)

theorem sumW_congr {d : ℕ} : ∀ {n : ℕ} {u v : List ℕ → K},
    (∀ w, w.length = n → u w = v w) → sumW d n u = sumW d n v
  | 0, _, _, h => h [] rfl
  | _ + 1, _, _, h => sum_congr rfl fun a _ => sumW_congr fun w hw => h (a :: w) (by simp [hw])

theorem sumW_add (d : ℕ) : ∀ (n : ℕ) (u v : List ℕ → K),
    sumW d n (fun w => u w + v w) = sumW d n u + sumW d n v
  | 0, _, _ => rfl
  | n + 1, _, _ => by simp only [sumW, sumW_add d n, sum_add_distrib]

theorem sumW_mul (d : ℕ) (c : K) : ∀ (n : ℕ) (u : List ℕ → K),
    sumW d n (fun w => c * u w) = c * sumW d n u
  | 0, _ => rfl
  | n + 1, _ => by simp only [sumW, sumW_mul d c n, mul_sum]

theorem sumW_zero (d n : ℕ) : sumW d n (fun _ => (0 : K)) = 0 := by
  simpa using sumW_mul d (0 : K) n fun _ => 0

/-- The weight `Q^{#{i < j : w_i ≤ w_j}}`. -/
def gw : List ℕ → K
  | [] => 1
  | a :: l => Q ^ l.countP (a ≤ ·) * gw l

/-- The form `⟨u, v⟩ = Σ_w g(w) u(w) v(w)`. -/
def pair (d n : ℕ) (u v : List ℕ → K) : K := sumW d n fun w => gw Q w * u w * v w

theorem pair_succ (d n : ℕ) (u v : List ℕ → K) :
    pair Q d (n + 1) u v
      = ∑ a ∈ range d, pair Q d n (fun l => Q ^ l.countP (a ≤ ·) * u (a :: l)) fun l => v (a :: l) := by
  simp only [pair, sumW]
  refine sum_congr rfl fun a _ => sumW_congr fun w _ => ?_
  rw [gw]; ring

/-- The Hecke operators are self-adjoint. -/
theorem pair_T (d i : ℕ) : ∀ (n : ℕ) (u v : List ℕ → K),
    pair Q d n (T Q i u) v = pair Q d n u (T Q i v) := by
  induction i with
  | zero =>
    intro n u v
    match n with
    | 0 => simp [pair, sumW, T, tau]
    | 1 => simp [pair, sumW, T, tau]
    | n + 2 =>
      set c : ℕ → ℕ → List ℕ → K := fun a b l =>
        if a = b then 0 else if a < b then gw Q (a :: b :: l) else Q * gw Q (a :: b :: l) with hc
      have hsymm : ∀ a b l, c a b l = c b a l := by
        intro a b l
        rcases lt_trichotomy a b with h | rfl | h
        · simp only [hc, h.ne, h.ne', h, not_lt_of_gt h, if_true, if_false, gw, List.countP_cons,
            not_le_of_gt h, h.le, decide_true, decide_false]
          simp; ring
        · rfl
        · simp only [hc, h.ne, h.ne', h, not_lt_of_gt h, if_true, if_false, gw, List.countP_cons,
            not_le_of_gt h, h.le, decide_true, decide_false]
          simp; ring
      set s : ℕ → ℕ → List ℕ → K := fun a b l =>
        if a = b then -(gw Q (a :: b :: l) * u (a :: b :: l) * v (a :: b :: l))
        else if a < b then (Q - 1) * (gw Q (a :: b :: l) * u (a :: b :: l) * v (a :: b :: l)) else 0
      have h1 : pair Q d (n + 2) (T Q 0 u) v
          = ∑ a ∈ range d, ∑ b ∈ range d, (sumW d n (s a b)
              + sumW d n fun l => c a b l * u (b :: a :: l) * v (a :: b :: l)) := by
        simp only [pair, sumW]
        refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
        rw [← sumW_add]
        refine sumW_congr fun l _ => ?_
        simp only [T, tau, s, c]; split_ifs <;> ring
      have h2 : pair Q d (n + 2) u (T Q 0 v)
          = ∑ a ∈ range d, ∑ b ∈ range d, (sumW d n (s a b)
              + sumW d n fun l => c a b l * u (a :: b :: l) * v (b :: a :: l)) := by
        simp only [pair, sumW]
        refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
        rw [← sumW_add]
        refine sumW_congr fun l _ => ?_
        simp only [T, tau, s, c]; split_ifs <;> ring
      rw [h1, h2]
      simp only [sum_add_distrib]
      congr 1
      rw [sum_comm]
      exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => sumW_congr fun l _ => by
        rw [hsymm]
  | succ i ih =>
    intro n u v
    match n with
    | 0 => simp [pair, sumW, T, sh]
    | n + 1 =>
      rw [pair_succ, pair_succ]
      refine sum_congr rfl fun a _ => ?_
      show pair Q d n (fun l => _ * T Q i (fun l' => u (a :: l')) l) _
        = pair Q d n _ (T Q i fun l' => v (a :: l'))
      rw [← ih]
      refine sumW_congr fun l _ => ?_
      rw [T_mul Q i (fun l => Q ^ l.countP (a ≤ ·)) _ l fun l' hl' => by simp only [hl'.countP_eq]]

/-! ### The operators that change one letter -/

/-- Replace one letter `b + 1` by `b`. -/
def opE (b : ℕ) (v : List ℕ → K) : List ℕ → K
  | [] => 0
  | j :: w => (if j = b + 1 then (-1) ^ w.count (b + 1) * (-Q) ^ w.count b * v (b :: w) else 0)
      + opE b (fun w' => v (j :: w')) w

/-- Replace one letter `b` by `b + 1`. -/
def opF (b : ℕ) (u : List ℕ → K) : List ℕ → K
  | [] => 0
  | j :: w => (if j = b then (-1) ^ (w.count (b + 1) + w.count b) * u ((b + 1) :: w) else 0)
      + (if j = b + 1 then Q else 1) * opF b (fun w' => u (j :: w')) w

variable (b : ℕ)

theorem opE_cons (v : List ℕ → K) (j : ℕ) (w : List ℕ) : opE Q b v (j :: w)
    = (if j = b + 1 then (-1) ^ w.count (b + 1) * (-Q) ^ w.count b * v (b :: w) else 0)
      + opE Q b (fun w' => v (j :: w')) w := rfl

theorem opF_cons (u : List ℕ → K) (j : ℕ) (w : List ℕ) : opF Q b u (j :: w)
    = (if j = b then (-1) ^ (w.count (b + 1) + w.count b) * u ((b + 1) :: w) else 0)
      + (if j = b + 1 then Q else 1) * opF Q b (fun w' => u (j :: w')) w := rfl

theorem opE_add : ∀ (u v : List ℕ → K) (l : List ℕ),
    opE Q b (fun w => u w + v w) l = opE Q b u l + opE Q b v l
  | _, _, [] => by simp [opE]
  | u, v, j :: l => by simp only [opE, opE_add _ _ l]; split_ifs <;> ring

theorem opE_smul (c : K) : ∀ (u : List ℕ → K) (l : List ℕ),
    opE Q b (fun w => c * u w) l = c * opE Q b u l
  | _, [] => by simp [opE]
  | u, j :: l => by simp only [opE, opE_smul c _ l]; split_ifs <;> ring

theorem opF_add : ∀ (u v : List ℕ → K) (l : List ℕ),
    opF Q b (fun w => u w + v w) l = opF Q b u l + opF Q b v l
  | _, _, [] => by simp [opF]
  | u, v, j :: l => by simp only [opF, opF_add _ _ l]; split_ifs <;> ring

theorem opF_smul (c : K) : ∀ (u : List ℕ → K) (l : List ℕ),
    opF Q b (fun w => c * u w) l = c * opF Q b u l
  | _, [] => by simp [opF]
  | u, j :: l => by simp only [opF, opF_smul c _ l]; split_ifs <;> ring

/-- `opE` commutes with the Hecke operators. -/
theorem opE_T (i : ℕ) : ∀ (v : List ℕ → K) (l : List ℕ),
    opE Q b (T Q i v) l = T Q i (opE Q b v) l := by
  induction i with
  | zero =>
    intro v l
    match l with
    | [] => rfl
    | [x] => simp [opE, T, tau]
    | x :: y :: l =>
      have hn := opE_smul Q b (-1) (fun w => v (x :: y :: w)) l
      simp only [neg_one_mul] at hn
      rcases lt_trichotomy x y with h | rfl | h
      · have e : (fun w => tau Q v (x :: y :: w))
            = fun w => (Q - 1) * v (x :: y :: w) + v (y :: x :: w) := by
          funext w; simp only [tau, h.ne, h, if_true, if_false]
        simp only [T, opE, e, opE_add, opE_smul]
        simp only [tau, h.ne, h, if_true, if_false, opE]
        by_cases hx : x = b + 1
        · subst hx
          simp [h.ne', show ¬ y = b by omega, show ¬ y < b by omega,
            show b < y by omega, show ¬ b = y by omega]
          ring_nf
        · by_cases hy : y = b + 1
          · subst hy
            by_cases hb : x = b
            · subst hb; simp [List.count_cons]; ring
            · simp [hx, hb, List.count_cons, show x < b by omega, show ¬ b = x by omega,
                show ¬ b < x by omega]
              ring
          · simp [hx, hy]
      · have e : (fun w => tau Q v (x :: x :: w)) = fun w => -v (x :: x :: w) := by
          funext w; simp only [tau, if_true]
        simp only [T, opE, e, hn]
        simp only [tau, if_true, opE]
        by_cases hx : x = b + 1
        · subst hx; simp [List.count_cons]; ring
        · simp [hx]
      · have e : (fun w => tau Q v (x :: y :: w)) = fun w => Q * v (y :: x :: w) := by
          funext w; simp only [tau, h.ne', not_lt_of_gt h, if_false]
        simp only [T, opE, e, opE_smul]
        simp only [tau, h.ne, h.ne', h, not_lt_of_gt h, if_true, if_false, opE]
        by_cases hx : x = b + 1
        · subst hx
          by_cases hb : y = b
          · subst hb; simp [List.count_cons]; ring
          · simp [h.ne, List.count_cons, hb, show y < b by omega, show ¬ b = y by omega,
              show ¬ b < y by omega]
            ring
        · by_cases hy : y = b + 1
          · subst hy
            simp [hx, List.count_cons, show ¬ x = b by omega, show ¬ x < b by omega]
            ring
          · simp [hx, hy]
  | succ i ih =>
    intro v l
    match l with
    | [] => rfl
    | j :: l =>
      show (if j = b + 1 then _ * T Q i (fun w => v (b :: w)) l else 0)
          + opE Q b (T Q i fun w => v (j :: w)) l
        = T Q i (fun w => (if j = b + 1 then _ else 0) + opE Q b (fun w' => v (j :: w')) w) l
      rw [ih, T_add]
      congr 1
      split_ifs
      · rw [T_mul Q i (fun w => (-1) ^ w.count (b + 1) * (-Q) ^ w.count b) _ l fun l' hl' => by
          simp only [hl'.count_eq]]
      · exact (T_eq_zero Q i _ l fun _ _ => rfl).symm

/-- `opF` commutes with the Hecke operators. -/
theorem opF_T (i : ℕ) : ∀ (v : List ℕ → K) (l : List ℕ),
    opF Q b (T Q i v) l = T Q i (opF Q b v) l := by
  induction i with
  | zero =>
    intro v l
    match l with
    | [] => rfl
    | [x] => simp [opF, T, tau]
    | x :: y :: l =>
      have hn := opF_smul Q b (-1) (fun w => v (x :: y :: w)) l
      simp only [neg_one_mul] at hn
      rcases lt_trichotomy x y with h | rfl | h
      · have e : (fun w => tau Q v (x :: y :: w))
            = fun w => (Q - 1) * v (x :: y :: w) + v (y :: x :: w) := by
          funext w; simp only [tau, h.ne, h, if_true, if_false]
        simp only [T, opF, e, opF_add, opF_smul]
        simp only [tau, h.ne, h.ne', h, not_lt_of_gt h, if_true, if_false, opF]
        by_cases hx : x = b
        · subst hx
          by_cases hb : y = x + 1
          · subst hb; simp [List.count_cons]; ring
          · simp [h.ne', hb, List.count_cons, show ¬ y < x + 1 by omega,
              show x + 1 < y by omega, show ¬ x + 1 = y by omega]
            ring
        · by_cases hy : y = b
          · subst hy
            simp [hx, List.count_cons, show ¬ x = y + 1 by omega, show x < y + 1 by omega,
              show ¬ y + 1 < x by omega, show ¬ y + 1 = x by omega]
            ring
          · simp [hx, hy]; split_ifs <;> first | (exfalso; omega) | ring
      · have e : (fun w => tau Q v (x :: x :: w)) = fun w => -v (x :: x :: w) := by
          funext w; simp only [tau, if_true]
        simp only [T, opF, e, hn]
        simp only [tau, if_true, opF]
        by_cases hx : x = b
        · subst hx; simp [List.count_cons]; ring
        · simp [hx]
      · have e : (fun w => tau Q v (x :: y :: w)) = fun w => Q * v (y :: x :: w) := by
          funext w; simp only [tau, h.ne', not_lt_of_gt h, if_false]
        simp only [T, opF, e, opF_smul]
        simp only [tau, h.ne, h.ne', h, not_lt_of_gt h, if_true, if_false, opF]
        by_cases hx : x = b
        · subst hx
          simp [h.ne, List.count_cons, show ¬ y = x + 1 by omega, show y < x + 1 by omega,
            show ¬ x + 1 < y by omega, show ¬ x + 1 = y by omega]
          ring
        · by_cases hy : y = b
          · subst hy
            by_cases hb : x = y + 1
            · subst hb; simp [List.count_cons]; ring
            · simp [hx, hb, List.count_cons, show ¬ x < y + 1 by omega,
                show y + 1 < x by omega, show ¬ y + 1 = x by omega]
              ring
          · simp [hx, hy]; split_ifs <;> first | (exfalso; omega) | ring
  | succ i ih =>
    intro v l
    match l with
    | [] => rfl
    | j :: l =>
      show (if j = b then _ * T Q i (fun w => v ((b + 1) :: w)) l else 0)
          + (if j = b + 1 then Q else 1) * opF Q b (T Q i fun w => v (j :: w)) l
        = T Q i (fun w => (if j = b then _ else 0)
            + (if j = b + 1 then Q else 1) * opF Q b (fun w' => v (j :: w')) w) l
      rw [ih, T_add, T_smul]
      congr 1
      split_ifs
      · rw [T_mul Q i (fun w => (-1) ^ (w.count (b + 1) + w.count b)) _ l fun l' hl' => by
          simp only [hl'.count_eq]]
      · exact (T_eq_zero Q i _ l fun _ _ => rfl).symm

/-- `opF` and multiplication by `Q^{#{letters ≥ j}}`. -/
theorem opF_count (j : ℕ) : ∀ (u : List ℕ → K) (l : List ℕ),
    opF Q b (fun w => Q ^ w.countP (j ≤ ·) * u w) l
      = (if j = b + 1 then Q else 1) * (Q ^ l.countP (j ≤ ·) * opF Q b u l)
  | _, [] => by simp [opF]
  | u, k :: l => by
    have ih := opF_count j (fun w => u (k :: w)) l
    have e : (fun w' => Q ^ (k :: w').countP (j ≤ ·) * u (k :: w'))
        = fun w' => (if j ≤ k then Q else 1) * (Q ^ w'.countP (j ≤ ·) * u (k :: w')) := by
      funext w'; rw [List.countP_cons]; split_ifs <;> simp_all [pow_succ] <;> ring
    rw [opF_cons, opF_cons, e, opF_smul, ih]
    simp only [List.countP_cons]
    by_cases hk : k = b
    · subst hk
      rcases lt_trichotomy j (k + 1) with h | h | h
      · simp [h.ne, show j ≤ k by omega, show j ≤ k + 1 by omega, pow_succ]; ring
      · subst h; simp [pow_succ]; ring
      · simp [h.ne', show ¬ j ≤ k by omega, show ¬ j ≤ k + 1 by omega]; ring
    · simp only [hk, if_false, zero_add]
      by_cases hj : j ≤ k
      · simp only [hj, decide_true, if_true, pow_succ]; ring
      · simp only [hj, decide_false, if_false, Bool.false_eq_true]; ring

/-- `opF` and the sign `(−1)^{#(b) + #(b + 1)}`. -/
theorem opF_sign : ∀ (u : List ℕ → K) (l : List ℕ),
    opF Q b (fun w => (-1) ^ (w.count (b + 1) + w.count b) * u w) l
      = (-1) ^ (l.count (b + 1) + l.count b) * opF Q b u l
  | _, [] => by simp [opF]
  | u, k :: l => by
    have ih := opF_sign (fun w => u (k :: w)) l
    have e : (fun w' => (-1 : K) ^ ((k :: w').count (b + 1) + (k :: w').count b) * u (k :: w'))
        = fun w' => (-1) ^ (if k = b + 1 ∨ k = b then 1 else 0)
            * ((-1) ^ (w'.count (b + 1) + w'.count b) * u (k :: w')) := by
      funext w'
      by_cases h1 : k = b + 1
      · subst h1; simp [List.count_cons, pow_succ, pow_add]
      · by_cases h2 : k = b
        · subst h2; simp [List.count_cons, pow_succ, pow_add]
        · simp [h1, h2, List.count_cons]
    rw [opF_cons, opF_cons, e, opF_smul, ih]
    by_cases h1 : k = b + 1
    · subst h1; simp [List.count_cons, pow_succ, pow_add]; ring
    · by_cases h2 : k = b
      · subst h2; simp [List.count_cons, pow_succ, pow_add]; ring
      · simp [h1, h2, List.count_cons]

theorem countP_succ_add_count (b : ℕ) (l : List ℕ) :
    l.countP (b ≤ ·) = l.countP (b + 1 ≤ ·) + l.count b := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [List.countP_cons, List.count_cons, ih]
    rcases lt_trichotomy a b with h | rfl | h
    · simp [h.ne, show ¬ b ≤ a by omega, show ¬ b + 1 ≤ a by omega]
    · simp; ring
    · simp [h.ne', h.le, show b + 1 ≤ a by omega]; ring

/-- `opE` and `opF` are adjoint. -/
theorem pair_opE {d : ℕ} (hd : b + 1 < d) : ∀ (n : ℕ) (u v : List ℕ → K),
    pair Q d n u (opE Q b v) = pair Q d n (opF Q b u) v
  | 0, _, _ => by simp [pair, sumW, opE, opF]
  | n + 1, u, v => by
    rw [pair_succ, pair_succ]
    have hL : ∀ j, pair Q d n (fun l => Q ^ l.countP (j ≤ ·) * u (j :: l)) (fun l => opE Q b v (j :: l))
        = (if j = b + 1 then sumW d n (fun w => gw Q w * (Q ^ w.countP (b ≤ ·)
            * (-1) ^ (w.count (b + 1) + w.count b)) * u ((b + 1) :: w) * v (b :: w)) else 0)
          + pair Q d n (fun l => (if j = b + 1 then Q else 1) * (Q ^ l.countP (j ≤ ·)
              * opF Q b (fun w => u (j :: w)) l)) fun l => v (j :: l) := by
      intro j
      have h1 : pair Q d n (fun l => Q ^ l.countP (j ≤ ·) * u (j :: l))
            (opE Q b fun l => v (j :: l))
          = pair Q d n (fun l => (if j = b + 1 then Q else 1) * (Q ^ l.countP (j ≤ ·)
              * opF Q b (fun w => u (j :: w)) l)) fun l => v (j :: l) := by
        rw [pair_opE hd]
        exact sumW_congr fun w _ => by rw [opF_count]
      rw [← h1]
      by_cases hj : j = b + 1
      · subst hj
        rw [if_pos rfl, pair, pair, ← sumW_add]
        refine sumW_congr fun w _ => ?_
        rw [opE_cons, if_pos rfl, countP_succ_add_count b w, neg_pow Q]; ring
      · rw [if_neg hj, zero_add]
        refine sumW_congr fun w _ => ?_
        beta_reduce
        rw [opE_cons, if_neg hj, zero_add]
    have hR : ∀ j, pair Q d n (fun l => Q ^ l.countP (j ≤ ·) * opF Q b u (j :: l)) (fun l => v (j :: l))
        = (if j = b then sumW d n (fun w => gw Q w * (Q ^ w.countP (b ≤ ·)
            * (-1) ^ (w.count (b + 1) + w.count b)) * u ((b + 1) :: w) * v (b :: w)) else 0)
          + pair Q d n (fun l => (if j = b + 1 then Q else 1) * (Q ^ l.countP (j ≤ ·)
              * opF Q b (fun w => u (j :: w)) l)) fun l => v (j :: l) := by
      intro j
      by_cases hj : j = b
      · subst hj
        rw [if_pos rfl, pair, pair, ← sumW_add]
        refine sumW_congr fun w _ => ?_
        rw [opF_cons, if_pos rfl]; ring
      · rw [if_neg hj, zero_add]
        refine sumW_congr fun w _ => ?_
        beta_reduce
        rw [opF_cons, if_neg hj, zero_add]; ring
    simp only [hL, hR, sum_add_distrib]
    congr 1
    rw [sum_ite_eq', sum_ite_eq', if_pos (mem_range.2 hd), if_pos (mem_range.2 (by omega))]

/-! ### The vanishing theorem -/

/-- The part of the form with the first letter `j`. -/
def headPair (d n : ℕ) (u v : List ℕ → K) (j : ℕ) : K :=
  pair Q d n (fun l => Q ^ l.countP (j ≤ ·) * u (j :: l)) fun l => v (j :: l)

/-- The part with first letter `b` is `Q` times the part with first letter `b + 1`. -/
theorem headPair_eq {d : ℕ} (hd : b + 1 < d) (n : ℕ) (u v : List ℕ → K)
    (hv : ∀ w, opE Q b v w = 0) (hu : ∀ w, opF Q b u w = 0) :
    headPair Q d n u v b = Q * headPair Q d n u v (b + 1) := by
  have hv' : ∀ w : List ℕ, Q ^ w.count b * v (b :: w)
      = -((-1) ^ (w.count (b + 1) + w.count b) * opE Q b (fun l => v ((b + 1) :: l)) w) := by
    intro w
    have h := hv ((b + 1) :: w)
    rw [opE_cons, if_pos rfl, neg_pow Q] at h
    have h2 : ((-1 : K) ^ (w.count (b + 1) + w.count b)) * (-1) ^ (w.count (b + 1) + w.count b) = 1 := by
      rw [← mul_pow]; simp
    rw [pow_add] at h2 ⊢
    linear_combination (-1) ^ w.count (b + 1) * (-1) ^ w.count b * h
      - Q ^ w.count b * v (b :: w) * h2
  have hu' : ∀ w : List ℕ, opF Q b (fun l => u (b :: l)) w
      = -((-1) ^ (w.count (b + 1) + w.count b) * u ((b + 1) :: w)) := by
    intro w
    have h := hu (b :: w)
    rw [opF_cons, if_pos rfl, if_neg (by omega), one_mul] at h
    linear_combination h
  have h1 : headPair Q d n u v b
      = -pair Q d n (fun w => Q ^ w.countP (b + 1 ≤ ·) * ((-1) ^ (w.count (b + 1) + w.count b)
          * u (b :: w))) (opE Q b fun l => v ((b + 1) :: l)) := by
    rw [headPair, pair, pair, ← neg_one_mul, ← sumW_mul]
    refine sumW_congr fun w _ => ?_
    rw [countP_succ_add_count b w, pow_add]
    linear_combination gw Q w * Q ^ w.countP (b + 1 ≤ ·) * u (b :: w) * hv' w
  rw [h1, pair_opE Q b hd, headPair, pair, pair, ← neg_one_mul, ← sumW_mul, ← sumW_mul]
  refine sumW_congr fun w _ => ?_
  rw [opF_count, if_pos rfl, opF_sign, hu']
  have h2 : ((-1 : K) ^ (w.count (b + 1) + w.count b)) * (-1) ^ (w.count (b + 1) + w.count b) = 1 := by
    rw [← mul_pow]; simp
  linear_combination gw Q w * Q * Q ^ w.countP (b + 1 ≤ ·) * u ((b + 1) :: w) * v ((b + 1) :: w) * h2

/-- **The form vanishes** on functions that are invariant for `m` consecutive letters when
`1 + Q + ⋯ + Q^{m−1} = 0`. -/
theorem pair_eq_zero {d c m : ℕ} (hd : c + m ≤ d) (hm : ∑ i ∈ range m, Q ^ i = 0) :
    ∀ (n : ℕ) (u v : List ℕ → K),
      (∀ b, c ≤ b → b + 1 < c + m → ∀ w, opE Q b v w = 0) →
      (∀ b, c ≤ b → b + 1 < c + m → ∀ w, opF Q b u w = 0) →
      (∀ w : List ℕ, (∀ x ∈ w, ¬ (c ≤ x ∧ x < c + m)) → u w = 0) → pair Q d n u v = 0
  | 0, u, v, _, _, h0 => by simp [pair, sumW, h0 [] (by simp)]
  | n + 1, u, v, hv, hu, h0 => by
    rw [pair_succ, ← sum_subset (s₁ := Ico c (c + m))
      (fun x hx => mem_range.2 (by have := mem_Ico.1 hx; omega))]
    · -- the letters of the group
      rcases Nat.eq_zero_or_pos m with rfl | hpos
      · simp
      have hstep : ∀ k, k < m → headPair Q d n u v (c + (m - 1 - k))
          = Q ^ k * headPair Q d n u v (c + (m - 1)) := by
        intro k
        induction k with
        | zero => intro _; simp
        | succ k ih =>
          intro hk
          have e : c + (m - 1 - k) = c + (m - 1 - (k + 1)) + 1 := by omega
          have h := headPair_eq Q (c + (m - 1 - (k + 1))) (d := d) (by omega) n u v
            (hv _ (by omega) (by omega)) (hu _ (by omega) (by omega))
          rw [h, ← e, ih (by omega), pow_succ]; ring
      show ∑ x ∈ Ico c (c + m), headPair Q d n u v x = 0
      rw [sum_Ico_eq_sum_range, show c + m - c = m by omega, ← sum_range_reflect,
        sum_congr rfl fun k hk => hstep k (mem_range.1 hk), ← sum_mul, hm, zero_mul]
    · -- the other letters
      intro j _ hj
      have hj' : ¬ (c ≤ j ∧ j < c + m) := fun h => hj (mem_Ico.2 h)
      refine pair_eq_zero hd hm n _ _ (fun b h1 h2 w => ?_) (fun b h1 h2 w => ?_) fun w hw => ?_
      · have h := hv b h1 h2 (j :: w)
        rwa [opE_cons, if_neg (by omega), zero_add] at h
      · have h := hu b h1 h2 (j :: w)
        rw [opF_cons, if_neg (by omega), if_neg (by omega), zero_add, one_mul] at h
        rw [opF_count, h, mul_zero, mul_zero]
      · rw [h0 (j :: w) (by
          intro x hx
          rcases List.mem_cons.1 hx with rfl | hx
          · exact hj'
          · exact hw x hx), mul_zero]

end QOU.BraidKnot.RowWords
