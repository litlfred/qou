import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Int.Cast.Lemmas
import Mathlib.Data.Finset.Card

/-!
# The PawLei dimension formula

Content block `prop:pawlowski-leitner-basis`. Adding one strand to `V_s`
gives `V_{s+1/2} ⊕ V_{s-1/2}` (Clebsch–Gordan, cited [kassel1995]), so the
copies of `V_j` in `V_{1/2}^{⊗n}` are the spin paths from `0` to `j` that never
go below `0`: ballot sequences with `a` up-steps and `b` down-steps,
`a + b = n`, `a − b = 2j`. A two-row standard Young tableau records the same
path. `ballot a b` counts them by the last step, and the theorem is the
hook-length formula `ballot a b · (a+1)! · b! = (a − b + 1) · (a+b)!`, i.e.
`dim = (2j+1) n! / ((n/2 + j + 1)! (n/2 − j)!)`.
-/

namespace QOU.PawLeiBasis

/-- Ballot paths with `a` up-steps and `b` down-steps that never go below `0`,
counted by their last step. -/
def ballot : ℕ → ℕ → ℕ
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | a + 1, b + 1 => if b + 1 ≤ a + 1 then ballot a (b + 1) + ballot (a + 1) b else 0

theorem ballot_zero_right (a : ℕ) : ballot a 0 = 1 := by cases a <;> simp [ballot]

/-- **Hook-length formula for two-row tableaux.** -/
theorem ballot_hook : ∀ a b : ℕ, b ≤ a + 1 →
    (ballot a b : ℤ) * (a + 1).factorial * b.factorial = ((a : ℤ) - b + 1) * (a + b).factorial
  | 0, 0, _ => by simp [ballot]
  | 0, 1, _ => by simp [ballot]
  | 0, b + 2, h => by omega
  | a + 1, 0, _ => by
      simp only [ballot, Nat.factorial_zero, Nat.cast_one, mul_one, add_zero, one_mul]
      rw [Nat.factorial_succ (a + 1)]; push_cast; ring
  | a + 1, b + 1, h => by
      by_cases hb : b + 1 ≤ a + 1
      · have ih1 := ballot_hook a (b + 1) (by omega)
        have ih2 := ballot_hook (a + 1) b (by omega)
        simp only [ballot, if_pos hb]
        have e1 : (a + 1 + 1).factorial = (a + 2) * (a + 1).factorial := Nat.factorial_succ _
        have e2 : (b + 1).factorial = (b + 1) * b.factorial := Nat.factorial_succ _
        have e3 : (a + 1 + (b + 1)).factorial = (a + b + 2) * (a + b + 1).factorial := by
          rw [show a + 1 + (b + 1) = (a + b + 1) + 1 by ring]; exact Nat.factorial_succ _
        have e4 : a + (b + 1) = a + b + 1 := by ring
        have e5 : a + 1 + b = a + b + 1 := by ring
        rw [e4, e2] at ih1; rw [e5, e1] at ih2
        rw [e1, e2, e3]; push_cast at ih1 ih2 ⊢
        linear_combination (a + 2 : ℤ) * ih1 + (b + 1 : ℤ) * ih2
      · have : b = a + 1 := by omega
        subst this
        simp [ballot]
  termination_by a b => a + b

/-- **PawLei dimension.** For `n = a + b` strands and spin `j` with `2j = a − b`,
the number of spin paths, equivalently of two-row standard tableaux, is
`(2j + 1) n! / ((n/2 + j + 1)! (n/2 − j)!)`. -/
theorem pawLei_dim (a b : ℕ) (h : b ≤ a) :
    ballot a b * ((a + 1).factorial * b.factorial) = (a - b + 1) * (a + b).factorial := by
  have := ballot_hook a b (by omega)
  have hc : ((a - b + 1 : ℕ) : ℤ) = (a : ℤ) - b + 1 := by push_cast [h]; ring
  exact_mod_cast (by rw [← mul_assoc]; push_cast [hc]; linarith [this] :
    ((ballot a b * ((a + 1).factorial * b.factorial) : ℕ) : ℤ) = ((a - b + 1) * (a + b).factorial : ℕ))

-- Ref: [kassel1995] Clebsch–Gordan rule for U_q(sl₂)
-- Ref: [leitner2026] quantum-observable-universe/quantum-observable-universes/pawlowski-leitner-basis.ts

/-- The ballot sequences with `a` up-steps and `b` down-steps, written with the last step first:
`true` is an up-step, and every suffix has at least as many up-steps as down-steps. -/
def ballotSeqs : ℕ → ℕ → Finset (List Bool)
  | 0, 0 => {[]}
  | 0, _ + 1 => ∅
  | a + 1, 0 => (ballotSeqs a 0).image (true :: ·)
  | a + 1, b + 1 => if b + 1 ≤ a + 1 then
      (ballotSeqs a (b + 1)).image (true :: ·) ∪ (ballotSeqs (a + 1) b).image (false :: ·) else ∅

theorem mem_ballotSeqs : ∀ (a b : ℕ) (l : List Bool), l ∈ ballotSeqs a b ↔
    l.count true = a ∧ l.count false = b ∧ ∀ s, s <:+ l → s.count false ≤ s.count true := by
  intro a b
  induction a, b using ballotSeqs.induct with
  | case1 =>
    intro l
    simp only [ballotSeqs, Finset.mem_singleton]
    constructor
    · rintro rfl; simp
    · rintro ⟨h1, h2, -⟩
      rcases l with _ | ⟨x, l⟩
      · rfl
      · cases x <;> simp at h1 h2
  | case2 b =>
    intro l
    simp only [ballotSeqs, Finset.notMem_empty, false_iff]
    rintro ⟨h1, h2, h3⟩
    have := h3 l List.suffix_rfl
    omega
  | case3 a ih =>
    intro l
    simp only [ballotSeqs, Finset.mem_image]
    constructor
    · rintro ⟨l, hl, rfl⟩
      obtain ⟨h1, h2, h3⟩ := (ih l).1 hl
      refine ⟨by simp [h1], by simp [h2], fun s hs => ?_⟩
      rcases List.suffix_cons_iff.1 hs with rfl | hs
      · simp [h1, h2]
      · exact h3 s hs
    · rintro ⟨h1, h2, h3⟩
      rcases l with _ | ⟨x, l⟩
      · simp at h1
      · cases x
        · simp at h2
        · refine ⟨l, (ih l).2 ⟨by simpa using h1, by simpa using h2, fun s hs =>
            h3 s (hs.trans (List.suffix_cons _ _))⟩, rfl⟩
  | case4 a b hab ih1 ih2 =>
    intro l
    rw [ballotSeqs, if_pos hab, Finset.mem_union, Finset.mem_image, Finset.mem_image]
    constructor
    · rintro (⟨l, hl, rfl⟩ | ⟨l, hl, rfl⟩)
      · obtain ⟨h1, h2, h3⟩ := (ih1 l).1 hl
        refine ⟨by simp [h1], by simp [h2], fun s hs => ?_⟩
        rcases List.suffix_cons_iff.1 hs with rfl | hs
        · simp only [List.count_cons_self, h1, List.count_cons_of_ne (by decide : true ≠ false), h2]
          exact hab
        · exact h3 s hs
      · obtain ⟨h1, h2, h3⟩ := (ih2 l).1 hl
        refine ⟨by simp [h1], by simp [h2], fun s hs => ?_⟩
        rcases List.suffix_cons_iff.1 hs with rfl | hs
        · simp only [List.count_cons_self, h1, List.count_cons_of_ne (by decide : false ≠ true), h2]
          exact hab
        · exact h3 s hs
    · rintro ⟨h1, h2, h3⟩
      rcases l with _ | ⟨x, l⟩
      · simp at h1
      · have h4 : ∀ s, s <:+ l → s.count false ≤ s.count true := fun s hs =>
          h3 s (hs.trans (List.suffix_cons _ _))
        cases x
        · exact Or.inr ⟨l, (ih2 l).2 ⟨by simpa using h1, by simpa using h2, h4⟩, rfl⟩
        · exact Or.inl ⟨l, (ih1 l).2 ⟨by simpa using h1, by simpa using h2, h4⟩, rfl⟩
  | case5 a b hab =>
    intro l
    rw [ballotSeqs, if_neg hab]
    simp only [Finset.notMem_empty, false_iff]
    rintro ⟨h1, h2, h3⟩
    have := h3 l List.suffix_rfl
    omega

theorem card_ballotSeqs (a b : ℕ) : (ballotSeqs a b).card = ballot a b := by
  have inj : ∀ x : Bool, Function.Injective (x :: · : List Bool → List Bool) := fun x l m h => by
    simpa using h
  induction a, b using ballotSeqs.induct with
  | case1 => simp [ballotSeqs, ballot]
  | case2 b => simp [ballotSeqs, ballot]
  | case3 a ih =>
    rw [ballotSeqs, Finset.card_image_of_injective _ (inj true), ih, ballot_zero_right,
      ballot_zero_right]
  | case4 a b hab ih1 ih2 =>
    rw [ballotSeqs, if_pos hab, Finset.card_union_of_disjoint, Finset.card_image_of_injective _ (inj _),
      Finset.card_image_of_injective _ (inj _), ih1, ih2, ballot, if_pos hab]
    rw [Finset.disjoint_left]
    intro l h1 h2
    obtain ⟨_, _, rfl⟩ := Finset.mem_image.1 h1
    obtain ⟨_, _, h⟩ := Finset.mem_image.1 h2
    simp at h
  | case5 a b hab => rw [ballotSeqs, if_neg hab, ballot, if_neg hab]; rfl

/-- **Every item of the page.** `ballot a b` counts the sequences of `a` up-steps and `b` down-steps
whose running height never goes below `0` (each prefix has at least as many up-steps as
down-steps); it satisfies the recursion by the last step; and for `b ≤ a` the hook-length formula,
also as a quotient with `n = a + b` strands and spin `2j = a - b`. -/
theorem ballot_every_item :
    (∀ a b : ℕ, ∃ S : Finset (List Bool), S.card = ballot a b ∧ ∀ l, l ∈ S ↔
      l.count true = a ∧ l.count false = b ∧ ∀ p, p <+: l → p.count false ≤ p.count true) ∧
    (∀ a b : ℕ, ballot a 0 = 1 ∧ ballot 0 (b + 1) = 0 ∧ ballot (a + 1) (b + 1) =
      if b ≤ a then ballot a (b + 1) + ballot (a + 1) b else 0) ∧
    (∀ a b : ℕ, b ≤ a →
      ballot a b * ((a + 1).factorial * b.factorial) = (a - b + 1) * (a + b).factorial) ∧
    ∀ n d k : ℕ, n = d + 2 * k → (ballot (k + d) k : ℚ) =
      (d + 1) * n.factorial / ((k + d + 1).factorial * k.factorial) := by
  refine ⟨fun a b => ⟨(ballotSeqs a b).image List.reverse, ?_, fun l => ?_⟩, fun a b =>
    ⟨ballot_zero_right a, by rw [ballot], ?_⟩, fun a b h => pawLei_dim a b h, ?_⟩
  · rw [Finset.card_image_of_injective _ List.reverse_injective, card_ballotSeqs]
  · rw [Finset.mem_image]
    constructor
    · rintro ⟨m, hm, rfl⟩
      obtain ⟨h1, h2, h3⟩ := (mem_ballotSeqs a b m).1 hm
      refine ⟨by rw [List.count_reverse, h1], by rw [List.count_reverse, h2], fun p hp => ?_⟩
      have := h3 p.reverse (by rw [← List.reverse_prefix, List.reverse_reverse]; exact hp)
      rwa [List.count_reverse, List.count_reverse] at this
    · rintro ⟨h1, h2, h3⟩
      refine ⟨l.reverse, (mem_ballotSeqs a b _).2 ⟨by rw [List.count_reverse, h1],
        by rw [List.count_reverse, h2], fun s hs => ?_⟩, List.reverse_reverse l⟩
      have := h3 s.reverse (by rw [← List.reverse_suffix, List.reverse_reverse]; exact hs)
      rwa [List.count_reverse, List.count_reverse] at this
  · rw [ballot]; simp only [Nat.add_le_add_iff_right]
  · rintro n d k rfl
    have h := pawLei_dim (k + d) k (by omega)
    have e1 : k + d - k + 1 = d + 1 := by omega
    have e2 : k + d + k = d + 2 * k := by ring
    rw [e1, e2] at h
    have h' : (ballot (k + d) k : ℚ) * ((k + d + 1).factorial * k.factorial) =
        (d + 1) * (d + 2 * k).factorial := by exact_mod_cast h
    have hne : (((k + d + 1).factorial * k.factorial : ℕ) : ℚ) ≠ 0 := by
      exact_mod_cast (Nat.mul_pos (Nat.factorial_pos _) (Nat.factorial_pos _)).ne'
    rw [eq_div_iff (by exact_mod_cast hne), h']

end QOU.PawLeiBasis
