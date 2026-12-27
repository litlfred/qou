/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.RiemannHurwitz.SymmetricFiveModule
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Set.Card
import Mathlib.GroupTheory.GroupAction.Quotient

/-!
# Words of length five in a group of order four

Let `L = {0, A, B, C}` be the group of order four and exponent two. The symmetric group `S₅` permutes the letters of the words of length five
in `L` with sum zero. There are 256 such words, and they form fourteen orbits (`rep`):

* `00000`, one word; `AAAA0`, five words, for each of the three letters; `AA000`, ten words, for each letter; `AABB0`, thirty words, for each pair of
  letters. These ten orbits have a word that `(0 1)` and `(2 3)` leave invariant. Together they have 136 words.
* `AAABC`, twenty words, for each letter; `00ABC`, sixty words. Together they have 120 words.

`exists_letters` finds the three letters from words that satisfy the conditions that the tritangent planes of Bring's curve satisfy.
-/

open Equiv MulAction

set_option autoImplicit false
set_option maxRecDepth 100000

namespace SymmetricFive

/-- The group of order four and exponent two. -/
abbrev Let : Type := ZMod 2 × ZMod 2

/-- The representatives of the orbits. -/
def rep : Fin 14 → Fin 5 → Let :=
  let A : Let := (1, 0)
  let B : Let := (0, 1)
  let C : Let := (1, 1)
  ![![0, 0, 0, 0, 0], ![A, A, A, A, 0], ![B, B, B, B, 0], ![C, C, C, C, 0], ![A, A, 0, 0, 0], ![B, B, 0, 0, 0], ![C, C, 0, 0, 0],
    ![A, A, B, B, 0], ![A, A, C, C, 0], ![B, B, C, C, 0], ![A, A, A, B, C], ![B, B, B, A, C], ![C, C, C, A, B], ![0, 0, A, B, C]]

/-- The sizes of the orbits. -/
def size : Fin 14 → ℕ := ![1, 5, 5, 5, 10, 10, 10, 30, 30, 30, 20, 20, 20, 60]

theorem rep_sum : ∀ i, ∑ j, rep i j = 0 := by decide

theorem rep_invariant : ∀ i : Fin 14, i.1 < 10 → rep i ∘ swap 0 1 = rep i ∧ rep i ∘ swap 2 3 = rep i := by decide

theorem rep_unique : ∀ (i j : Fin 14) (π : S5), rep i = rep j ∘ π → i = j := by decide +kernel

/-- The words in the orbit of a representative. -/
def words (i : Fin 14) : Finset (Fin 5 → Let) := Finset.univ.image fun π : S5 => rep i ∘ π

theorem card_words : ∀ i, (words i).card = size i := by decide +kernel

theorem size_sum : ∑ i, size i = 256 := by decide

theorem card_sum_zero : (Finset.univ.filter fun w : Fin 5 → Let => ∑ i, w i = 0).card = 256 := by decide +kernel

/-- Every word with sum zero is in the orbit of a representative: the orbits have 256 words together. -/
theorem exists_rep {w : Fin 5 → Let} (hw : ∑ i, w i = 0) : ∃ (i : Fin 14) (π : S5), w = rep i ∘ π := by
  have h1 : (Finset.univ.biUnion words).card = 256 := by
    rw [Finset.card_biUnion, Finset.sum_congr rfl fun i _ => card_words i, size_sum]
    intro i _ j _ hij
    rw [Function.onFun, Finset.disjoint_left]
    intro v hv hv'
    obtain ⟨π, -, rfl⟩ := Finset.mem_image.1 hv
    obtain ⟨τ, -, h⟩ := Finset.mem_image.1 hv'
    refine hij (rep_unique i j (τ * π⁻¹) ?_)
    funext l
    have := congrFun h (π⁻¹ l)
    simpa using this.symm
  have h2 : Finset.univ.biUnion words ⊆ Finset.univ.filter fun w : Fin 5 → Let => ∑ i, w i = 0 := by
    intro v hv
    obtain ⟨i, -, hv⟩ := Finset.mem_biUnion.1 hv
    obtain ⟨π, -, rfl⟩ := Finset.mem_image.1 hv
    exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (Equiv.sum_comp π (rep i)).trans (rep_sum i)⟩
  have h3 := Finset.eq_of_subset_of_card_le h2 (by rw [h1, card_sum_zero])
  have h4 : w ∈ Finset.univ.biUnion words := h3 ▸ Finset.mem_filter.2 ⟨Finset.mem_univ _, hw⟩
  obtain ⟨i, -, hv⟩ := Finset.mem_biUnion.1 h4
  obtain ⟨π, -, h⟩ := Finset.mem_image.1 hv
  exact ⟨i, π, h.symm⟩

section letters

variable {W : Type*} [AddCommGroup W] (h2 : ∀ w : W, w + w = 0)
include h2

theorem eq_of_add' {x y : W} (h : x + y = 0) : x = y := by
  rw [← add_right_cancel_iff (a := y), h, h2]

/-- A word `u u u v w` with sum zero that no two disjoint transpositions leave invariant has three different letters, none of them zero. -/
theorem letters_of_three {P : (Fin 5 → W) → Prop} (hP : ∀ f (π : S5), P f → P (f ∘ π))
    (hinv : ∀ f, f ∘ swap 0 1 = f → f ∘ swap 2 3 = f → ¬ P f) {a b c : W} (hs : a + b + c = 0) (h : P ![a, a, a, b, c]) :
    a ≠ 0 ∧ b ≠ 0 ∧ c ≠ 0 ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  have h0 : ∀ x y : W, P ![x, x, x, y, y] → False := fun x y h => by
    refine hinv _ ?_ ?_ (hP _ (swap 2 4) h) <;> funext i <;> fin_cases i <;> rfl
  have h1 : ∀ x y : W, P ![x, x, x, x, y] → False := fun x y h => by
    refine hinv _ ?_ ?_ h <;> funext i <;> fin_cases i <;> rfl
  have h3 : ∀ x y : W, P ![x, x, x, y, x] → False := fun x y h => by
    refine hinv _ ?_ ?_ (hP _ (swap 3 4) h) <;> funext i <;> fin_cases i <;> rfl
  have bc : b ≠ c := by rintro rfl; exact h0 _ _ h
  have ab : a ≠ b := by rintro rfl; exact h1 _ _ h
  have ac : a ≠ c := by rintro rfl; exact h3 _ _ h
  refine ⟨?_, ?_, ?_, ab, ac, bc⟩ <;> rintro rfl
  · exact bc (eq_of_add' h2 (by rwa [zero_add] at hs))
  · exact ac (eq_of_add' h2 (by rwa [add_zero] at hs))
  · exact ab (eq_of_add' h2 (by rwa [add_zero] at hs))

/-- **The letters.** `P` is a property of words that does not depend on the order of the letters and fails for the words that `(0 1)` and
`(2 3)` leave invariant. It holds for three words of the form `u u u v w`, different up to the order of the last two letters, and for a word
`x x p q r` where `x` is not `p, q, r`. If `W` has at most four elements, then it is `L`, and `P` holds for the last four representatives. -/
theorem exists_letters [Finite W] (hc : Nat.card W ≤ 4) {P : (Fin 5 → W) → Prop} (hP : ∀ f (π : S5), P f → P (f ∘ π))
    (hinv : ∀ f, f ∘ swap 0 1 = f → f ∘ swap 2 3 = f → ¬ P f) {a b c : Fin 3 → W} (hs : ∀ j, a j + b j + c j = 0)
    (h : ∀ j, P ![a j, a j, a j, b j, c j]) (hne : ∀ i j, i ≠ j → a i = a j → ¬ (b i = b j ∧ c i = c j) ∧ ¬ (b i = c j ∧ c i = b j))
    {x p q r : W} (hs' : p + q + r = 0) (h' : P ![x, x, p, q, r]) (hx : x ≠ p ∧ x ≠ q ∧ x ≠ r) :
    ∃ ψ : Let ≃+ W, ∀ i : Fin 14, 10 ≤ i.1 → P (ψ ∘ rep i) := by
  have key := fun j => letters_of_three h2 hP hinv (hs j) (h j)
  haveI := Fintype.ofFinite W
  rw [Nat.card_eq_fintype_card] at hc
  -- three different letters that are not zero are all of them
  have all : ∀ {u v w : W}, u ≠ 0 → v ≠ 0 → w ≠ 0 → u ≠ v → u ≠ w → v ≠ w → ∀ y, y = 0 ∨ y = u ∨ y = v ∨ y = w := by
    intro u v w hu hv hw huv huw hvw y
    by_contra hn
    push_neg at hn
    obtain ⟨n0, n1, n2, n3⟩ := hn
    have hi : [0, u, v, w, y].Nodup := by simp [hu.symm, hv.symm, hw.symm, huv, huw, hvw, Ne.symm n0, Ne.symm n1, Ne.symm n2, Ne.symm n3]
    have := hi.length_le_card
    simp only [List.length_cons, List.length_nil] at this
    omega
  -- the letters `a j` are different
  have dist : ∀ i j, i ≠ j → a i ≠ a j := by
    intro i j hij he
    obtain ⟨i1, i2, i3, i4, i5, i6⟩ := key i
    obtain ⟨j1, j2, j3, j4, j5, j6⟩ := key j
    obtain ⟨n1, n2⟩ := hne i j hij he
    rcases all i1 i2 i3 i4 i5 i6 (b j) with e | e | e | e
    · exact j2 e
    · exact j4 (he ▸ e.symm)
    · rcases all i1 i2 i3 i4 i5 i6 (c j) with e' | e' | e' | e'
      · exact j3 e'
      · exact j5 (he ▸ e'.symm)
      · exact j6 (e.trans e'.symm)
      · exact n1 ⟨e.symm, e'.symm⟩
    · rcases all i1 i2 i3 i4 i5 i6 (c j) with e' | e' | e' | e'
      · exact j3 e'
      · exact j5 (he ▸ e'.symm)
      · exact n2 ⟨e'.symm, e.symm⟩
      · exact j6 (e.trans e'.symm)
  have a0 := (key 0).1
  have a1 := (key 1).1
  have a2 := (key 2).1
  have a01 := dist 0 1 (by decide)
  have a02 := dist 0 2 (by decide)
  have a12 := dist 1 2 (by decide)
  have hall := all a0 a1 a2 a01 a02 a12
  -- the other two letters of each word
  have two : ∀ {u v w : W}, (∀ y, y = 0 ∨ y = u ∨ y = v ∨ y = w) → ∀ {v' w' : W}, u + v' + w' = 0 → v' ≠ 0 → w' ≠ 0 → u ≠ v' → u ≠ w' → v' ≠ w' →
      P ![u, u, u, v', w'] → P ![u, u, u, v, w] := by
    intro u v w hy v' w' _ n1 n2 n3 n4 n5 hp
    have hsw : P ![u, u, u, w', v'] := by
      have := hP _ (swap 3 4) hp
      convert this using 1
      funext i; fin_cases i <;> rfl
    rcases hy v' with e | e | e | e
    · exact (n1 e).elim
    · exact (n3 e.symm).elim
    · rcases hy w' with e' | e' | e' | e'
      · exact (n2 e').elim
      · exact (n4 e'.symm).elim
      · exact (n5 (e.trans e'.symm)).elim
      · rwa [e, e'] at hp
    · rcases hy w' with e' | e' | e' | e'
      · exact (n2 e').elim
      · exact (n4 e'.symm).elim
      · rwa [e, e'] at hsw
      · exact (n5 (e.trans e'.symm)).elim
  have w0 : P ![a 0, a 0, a 0, a 1, a 2] := two hall (hs 0) (key 0).2.1 (key 0).2.2.1 (key 0).2.2.2.1 (key 0).2.2.2.2.1 (key 0).2.2.2.2.2 (h 0)
  have w1 : P ![a 1, a 1, a 1, a 0, a 2] := two (fun y => by rcases hall y with e | e | e | e <;> simp [e]) (hs 1) (key 1).2.1 (key 1).2.2.1
    (key 1).2.2.2.1 (key 1).2.2.2.2.1 (key 1).2.2.2.2.2 (h 1)
  have w2 : P ![a 2, a 2, a 2, a 0, a 1] := two (fun y => by rcases hall y with e | e | e | e <;> simp [e]) (hs 2) (key 2).2.1 (key 2).2.2.1
    (key 2).2.2.2.1 (key 2).2.2.2.2.1 (key 2).2.2.2.2.2 (h 2)
  -- the sum of the letters
  have hsum : a 0 + a 1 = a 2 := by
    rcases hall (a 0 + a 1) with e | e | e | e
    · exact (a01 (eq_of_add' h2 e)).elim
    · exact (a1 (by simpa using e)).elim
    · exact (a0 (by simpa using e)).elim
    · exact e
  -- the last word
  have hv : ∀ x y z : W, P ![x, x, y, z, z] → False := fun x y z h => by
    refine hinv _ ?_ ?_ (hP _ (swap 2 4) h) <;> funext i <;> fin_cases i <;> rfl
  have hv' : ∀ x y z : W, P ![x, x, z, z, y] → False := fun x y z h => by
    refine hinv _ ?_ ?_ h <;> funext i <;> fin_cases i <;> rfl
  have hv'' : ∀ x y z : W, P ![x, x, z, y, z] → False := fun x y z h => by
    refine hinv _ ?_ ?_ (hP _ (swap 3 4) h) <;> funext i <;> fin_cases i <;> rfl
  have qr : q ≠ r := by rintro rfl; exact hv _ _ _ h'
  have pq : p ≠ q := by rintro rfl; exact hv' _ _ _ h'
  have pr : p ≠ r := by rintro rfl; exact hv'' _ _ _ h'
  have p0 : p ≠ 0 := by rintro rfl; exact qr (eq_of_add' h2 (by rwa [zero_add] at hs'))
  have q0 : q ≠ 0 := by rintro rfl; exact pr (eq_of_add' h2 (by rwa [add_zero] at hs'))
  have r0 : r ≠ 0 := by rintro rfl; exact pq (eq_of_add' h2 (by rwa [add_zero] at hs'))
  have x0 : x = 0 := by
    rcases all p0 q0 r0 pq pr qr x with e | e | e | e
    · exact e
    · exact (hx.1 e).elim
    · exact (hx.2.1 e).elim
    · exact (hx.2.2 e).elim
  subst x0
  have w3 : P ![0, 0, a 0, a 1, a 2] := by
    have per : ∀ (π : S5) (u v w : W), P ![0, 0, u, v, w] → P (![0, 0, u, v, w] ∘ π) := fun π u v w h => hP _ π h
    have e1 : ∀ u v w : W, P ![0, 0, u, v, w] → P ![0, 0, v, u, w] := fun u v w h => by
      convert per (swap 2 3) u v w h using 1; funext i; fin_cases i <;> rfl
    have e2 : ∀ u v w : W, P ![0, 0, u, v, w] → P ![0, 0, u, w, v] := fun u v w h => by
      convert per (swap 3 4) u v w h using 1; funext i; fin_cases i <;> rfl
    rcases hall p with e | e | e | e
    · exact (p0 e).elim
    all_goals
      rcases hall q with e' | e' | e' | e'
      · exact (q0 e').elim
      all_goals
        rcases hall r with e'' | e'' | e'' | e''
        · exact (r0 e'').elim
        all_goals
          first
          | exact (pq (e.trans e'.symm)).elim
          | exact (pr (e.trans e''.symm)).elim
          | exact (qr (e'.trans e''.symm)).elim
          | (rw [e, e', e''] at h'
             first
             | exact h'
             | exact e1 _ _ _ h'
             | exact e2 _ _ _ h'
             | exact e1 _ _ _ (e2 _ _ _ h')
             | exact e2 _ _ _ (e1 _ _ _ h')
             | exact e1 _ _ _ (e2 _ _ _ (e1 _ _ _ h')))
  -- the isomorphism
  let g : Let → W := fun y => (if y.1 = 0 then 0 else a 0) + (if y.2 = 0 then 0 else a 1)
  have g0 : g 0 = 0 := by simp [g]
  have gA : g (1, 0) = a 0 := by simp [g]
  have gB : g (0, 1) = a 1 := by simp [g]
  have gC : g (1, 1) = a 2 := by simp [g, hsum]
  have gi : ∀ (y : ZMod 2) (w : W), (if y + 1 = 0 then 0 else w) = (if y = 0 then 0 else w) + w := by
    intro y w
    have : y = 0 ∨ y = 1 := by revert y; decide
    rcases this with rfl | rfl
    · simp
    · rw [if_pos (by decide), if_neg (by decide), h2]
  have gadd : ∀ (y y' : ZMod 2) (w : W), (if y + y' = 0 then 0 else w) = (if y = 0 then 0 else w) + if y' = 0 then 0 else w := by
    intro y y' w
    have : y' = 0 ∨ y' = 1 := by revert y'; decide
    rcases this with rfl | rfl
    · simp
    · rw [gi, if_neg (show ¬ (1 : ZMod 2) = 0 by decide)]
  have hg : Function.Bijective g := by
    constructor
    · have hc : ∀ y : Let, y = 0 ∨ y = (1, 0) ∨ y = (0, 1) ∨ y = (1, 1) := by decide
      have := a0.symm; have := a1.symm; have := a2.symm; have := a01.symm; have := a02.symm; have := a12.symm
      intro y y' hy
      rcases hc y with rfl | rfl | rfl | rfl <;> rcases hc y' with rfl | rfl | rfl | rfl <;> simp only [g0, gA, gB, gC] at hy <;>
        first | rfl | exact absurd hy (by assumption)
    · intro w
      rcases hall w with rfl | rfl | rfl | rfl
      exacts [⟨_, g0⟩, ⟨_, gA⟩, ⟨_, gB⟩, ⟨_, gC⟩]
  let ψ : Let ≃+ W := AddEquiv.ofBijective (AddMonoidHom.mk' g fun y y' => by
    change (if y.1 + y'.1 = 0 then 0 else a 0) + (if y.2 + y'.2 = 0 then 0 else a 1) = _
    rw [gadd, gadd]
    exact add_add_add_comm _ _ _ _) hg
  refine ⟨ψ, fun i hi => ?_⟩
  have hψ : ∀ y, ψ y = g y := fun _ => rfl
  have e : ∀ v : Fin 5 → Let, ψ ∘ v = ![g (v 0), g (v 1), g (v 2), g (v 3), g (v 4)] := fun v => by
    funext j; fin_cases j <;> rfl
  rw [e]
  fin_cases i <;> first | (exact absurd hi (by decide)) | skip
  · change P ![g (1, 0), g (1, 0), g (1, 0), g (0, 1), g (1, 1)]
    rwa [gA, gB, gC]
  · change P ![g (0, 1), g (0, 1), g (0, 1), g (1, 0), g (1, 1)]
    rwa [gA, gB, gC]
  · change P ![g (1, 1), g (1, 1), g (1, 1), g (1, 0), g (0, 1)]
    rwa [gA, gB, gC]
  · change P ![g 0, g 0, g (1, 0), g (0, 1), g (1, 1)]
    rwa [g0, gA, gB, gC]

end letters

end SymmetricFive
