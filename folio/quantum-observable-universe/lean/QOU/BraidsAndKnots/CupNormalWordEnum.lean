import QOU.BraidsAndKnots.CupNormalWordCount

/-!
# The normal words of the cup algebra, enumerated

`CupNormalWordCount` defines the counts `ext k x` and `cnt k` by the transfer recursion. This file
shows they count actual words: `NW k x` is the finite set of words of length `k + 1` that begin
with `x` and contain no factor `a b`, and

* `mem_NW`: `l ∈ NW k x ↔ l.length = k + 1 ∧ l.head? = some x ∧ ¬ [a, b] <:+: l`;
* `card_NW`: `(NW k x).card = ext k x`;
* `card_normalWords`: the words of length `k` with no factor `a b` number `cnt k`.

With the normal-form basis of a one-relation quadratic system
(`CupOneRelationBasis.normalFormBasis_one`), these are the words that index a basis of the
degree-`k` part of the cup algebra.
-/

namespace QOU.BraidsAndKnots.CupNormalWordEnum

open Finset QOU.BraidsAndKnots.CupNormalWordCount

variable {n : ℕ} (a b : Fin n)

/-- `[a, b]` is a factor of `x :: y :: l` iff it is the first two letters or a factor of `y :: l`. -/
theorem infix_cons_cons (x y : Fin n) (l : List (Fin n)) :
    [a, b] <:+: x :: y :: l ↔ (x = a ∧ y = b) ∨ [a, b] <:+: y :: l := by
  rw [List.infix_cons_iff]
  constructor
  · rintro (h | h)
    · left
      simp only [List.cons_prefix_cons, List.nil_prefix, and_true] at h
      exact ⟨h.1.symm, h.2.symm⟩
    · exact Or.inr h
  · rintro (⟨rfl, rfl⟩ | h)
    · exact Or.inl (by simp)
    · exact Or.inr h

/-- Words of length `k + 1`, beginning with `x`, with no factor `a b`. -/
def NW : ℕ → Fin n → Finset (List (Fin n))
  | 0, x => {[x]}
  | k + 1, x =>
      (univ.filter fun y => ¬ (x = a ∧ y = b)).biUnion fun y =>
        (NW k y).map ⟨List.cons x, List.cons_injective⟩

theorem mem_NW : ∀ (k : ℕ) (x : Fin n) (l : List (Fin n)),
    l ∈ NW a b k x ↔ l.length = k + 1 ∧ l.head? = some x ∧ ¬ [a, b] <:+: l
  | 0, x, l => by
    simp only [NW, mem_singleton]
    constructor
    · rintro rfl
      refine ⟨rfl, rfl, fun h => ?_⟩
      have := h.length_le
      simp at this
    · rintro ⟨hl, hh, -⟩
      match l, hl with
      | [z], _ => simp_all
  | k + 1, x, l => by
    simp only [NW, mem_biUnion, mem_filter, mem_univ, true_and, mem_map,
      Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨y, hxy, m, hm, rfl⟩
      rw [mem_NW k y m] at hm
      obtain ⟨hlen, hhead, hinf⟩ := hm
      match m, hlen, hhead with
      | z :: m', _, hz =>
        simp only [List.head?_cons, Option.some.injEq] at hz
        subst hz
        refine ⟨by simp_all, rfl, ?_⟩
        rw [infix_cons_cons]
        rintro (h | h)
        · exact hxy h
        · exact hinf h
    · rintro ⟨hlen, hhead, hinf⟩
      match l, hlen, hhead with
      | z :: y :: m, hlen, hz =>
        simp only [List.head?_cons, Option.some.injEq] at hz
        subst hz
        rw [infix_cons_cons] at hinf
        refine ⟨y, fun h => hinf (Or.inl h), y :: m, ?_, rfl⟩
        rw [mem_NW k y]
        exact ⟨by simpa using hlen, rfl, fun h => hinf (Or.inr h)⟩

theorem head_of_mem_NW {k : ℕ} {x : Fin n} {l : List (Fin n)} (h : l ∈ NW a b k x) :
    l.head? = some x :=
  ((mem_NW a b k x l).1 h).2.1

/-- **The counts count words.** -/
theorem card_NW : ∀ (k : ℕ) (x : Fin n),
    ((NW a b k x).card : ℤ) = CupNormalWordCount.ext a b k x
  | 0, x => by simp [NW, CupNormalWordCount.ext]
  | k + 1, x => by
    rw [NW, card_biUnion]
    · push_cast
      simp only [card_map, card_NW k, CupNormalWordCount.ext]
      rw [sum_filter]
      refine sum_congr rfl fun y _ => ?_
      split_ifs <;> simp_all
    · intro y _ y' _ hyy'
      rw [Function.onFun, disjoint_left]
      intro l hl hl'
      simp only [mem_map, Function.Embedding.coeFn_mk] at hl hl'
      obtain ⟨m, hm, rfl⟩ := hl
      obtain ⟨m', hm', he⟩ := hl'
      rw [List.cons_inj_right] at he
      subst he
      have h1 := head_of_mem_NW a b hm
      have h2 := head_of_mem_NW a b hm'
      rw [h1] at h2
      exact hyy' (Option.some.inj h2)

/-- The words of length `k` with no factor `a b`. -/
def normalWords : ℕ → Finset (List (Fin n))
  | 0 => {[]}
  | k + 1 => univ.biUnion (NW a b k)

theorem mem_normalWords (k : ℕ) (l : List (Fin n)) :
    l ∈ normalWords a b k ↔ l.length = k ∧ ¬ [a, b] <:+: l := by
  cases k with
  | zero =>
    simp only [normalWords, mem_singleton]
    constructor
    · rintro rfl; exact ⟨rfl, fun h => by simpa using h.length_le⟩
    · rintro ⟨h, -⟩; exact List.eq_nil_of_length_eq_zero h
  | succ k =>
    simp only [normalWords, mem_biUnion, mem_univ, true_and, mem_NW]
    constructor
    · rintro ⟨x, h1, -, h3⟩; exact ⟨h1, h3⟩
    · rintro ⟨h1, h3⟩
      match l, h1 with
      | x :: l', h1 => exact ⟨x, h1, rfl, h3⟩

/-- **The degree-`k` normal words number `cnt k`**, so their generating series is
`1/(1 − n t + t²)` when `a ≠ b` (`cnt_cupHilbert`). -/
theorem card_normalWords (k : ℕ) : ((normalWords a b k).card : ℤ) = cnt a b k := by
  cases k with
  | zero => simp [normalWords, cnt]
  | succ k =>
    rw [normalWords, card_biUnion]
    · push_cast
      simp only [card_NW, cnt]
    · intro x _ x' _ hxx'
      rw [Function.onFun, disjoint_left]
      intro l hl hl'
      exact hxx' (Option.some.inj ((head_of_mem_NW a b hl).symm.trans (head_of_mem_NW a b hl')))

end QOU.BraidsAndKnots.CupNormalWordEnum
