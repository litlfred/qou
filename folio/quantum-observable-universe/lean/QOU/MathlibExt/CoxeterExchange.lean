import Mathlib.GroupTheory.Coxeter.Inversion
import Mathlib.Data.ZMod.Basic

/-!
# The exchange condition for Coxeter systems

Let `cs : CoxeterSystem M W`. Mathlib proves that every element of the right
inversion sequence of a reduced word is a right inversion
(`CoxeterSystem.isRightInversion_of_mem_rightInvSeq`). This file proves the converse,
which is the strong exchange condition, and derives the exchange condition for simple
reflections.

## Main results

* `CoxeterSystem.mem_rightInvSeq_of_isRightInversion`: for any word `ω`, every right
  inversion of `π ω` occurs in the right inversion sequence of `ω`.
* `CoxeterSystem.isRightInversion_iff_mem_rightInvSeq`: for a reduced word `ω`, a
  reflection `t` satisfies `ℓ (π ω * t) < ℓ (π ω)` exactly when `t` occurs in the
  right inversion sequence of `ω`.
* `CoxeterSystem.exchange`: if `s i` is a right descent of `π ω` (for any word `ω`),
  then `π ω * s i` is the product of `ω` with one letter deleted.
* `CoxeterSystem.simple_mul_mul_simple_of_length`: if `s i` is not a left descent and
  `s j` is not a right descent of `w`, then either `s i * w * s j = w` or
  `ℓ (s i * w * s j) = ℓ w + 2`. This is the lemma used to show that the Iwahori–Hecke
  multiplication is associative (Humphreys, *Reflection groups and Coxeter groups*,
  §7.2).

## Method

Every simple reflection `s i` acts on `W × ZMod 2` by
`(t, b) ↦ (s i * t * s i, b + [t = s i])`. These actions satisfy the Coxeter
relations, so they extend to a homomorphism `W →* Equiv.Perm (W × ZMod 2)`. For a word
`ω`, the second coordinate of the action records the parity of the number of times `t`
occurs in the right inversion sequence of `ω`. This parity therefore depends only on
`π ω`. Combined with the identity `n(t, t) = 1` for a reflection `t`, this gives the
strong exchange condition. This is the argument of Björner–Brenti, *Combinatorics of
Coxeter groups*, Theorem 1.4.3, transcribed to right inversion sequences. The same
method appears in the unmerged Mathlib pull request leanprover-community/mathlib4#46496
(J. K. Armstrong, 2026); the proofs here were written independently against the Mathlib
version this project pins.
-/

namespace CoxeterSystem

open List

variable {B : Type*} {W : Type*} [Group W] {M : CoxeterMatrix B} (cs : CoxeterSystem M W)

local prefix:100 "s" => cs.simple
local prefix:100 "π" => cs.wordProd
local prefix:100 "ℓ" => cs.length
local prefix:100 "ris" => cs.rightInvSeq
local prefix:100 "lis" => cs.leftInvSeq

open scoped Classical

private lemma two_eq_zero : (2 : ZMod 2) = 0 := rfl

private lemma one_add_one : (1 : ZMod 2) + 1 = 0 := rfl

private lemma conj_conj_simple (i : B) (t : W) : s i * (s i * t * s i) * s i = t := by
  calc s i * (s i * t * s i) * s i = (s i * s i) * t * (s i * s i) := by
        simp only [mul_assoc]
    _ = t := by rw [cs.simple_mul_simple_self]; simp

private lemma conj_simple_eq_iff (i : B) (t : W) : s i * t * s i = s i ↔ t = s i := by
  constructor
  · intro h
    rw [← cs.conj_conj_simple i t, h, cs.simple_mul_simple_self, one_mul]
  · rintro rfl
    rw [cs.simple_mul_simple_self, one_mul]

open Classical in
/-- The action of a simple reflection on `W × ZMod 2`: conjugate the first coordinate
and flip the second exactly when the first coordinate is that simple reflection. -/
noncomputable def parityStep (i : B) : Equiv.Perm (W × ZMod 2) :=
  Function.Involutive.toPerm
    (fun p => (s i * p.1 * s i, p.2 + if p.1 = s i then 1 else 0)) (by
      rintro ⟨t, b⟩
      simp only [cs.conj_conj_simple, cs.conj_simple_eq_iff, Prod.mk.injEq, true_and]
      split_ifs <;> simp [add_assoc, one_add_one])

open Classical in
theorem parityStep_apply (i : B) (t : W) (b : ZMod 2) :
    cs.parityStep i (t, b) = (s i * t * s i, b + if t = s i then 1 else 0) := rfl

/-- The action of a word: the product of the actions of its letters. -/
noncomputable def parityWord (ω : List B) : Equiv.Perm (W × ZMod 2) :=
  (ω.map cs.parityStep).prod

theorem parityWord_cons (i : B) (ω : List B) :
    cs.parityWord (i :: ω) = cs.parityStep i * cs.parityWord ω := by
  simp [parityWord]

/-- The action of a word conjugates by its product and adds the number of occurrences of
`t` in its right inversion sequence. -/
theorem parityWord_apply (ω : List B) (t : W) (b : ZMod 2) :
    cs.parityWord ω (t, b) = (π ω * t * (π ω)⁻¹, b + ((ris ω).count t : ZMod 2)) := by
  induction ω generalizing t b with
  | nil => simp [parityWord]
  | cons i ω ih =>
    rw [parityWord_cons, Equiv.Perm.mul_apply, ih, parityStep_apply, wordProd_cons]
    have hr : ris (i :: ω) = (π ω)⁻¹ * s i * π ω :: ris ω := rfl
    have hiff : π ω * t * (π ω)⁻¹ = s i ↔ (π ω)⁻¹ * s i * π ω = t := by
      constructor
      · intro h; rw [← h]; group
      · intro h; rw [← h]; group
    rw [hr, List.count_cons]
    simp only [Prod.mk.injEq, inv_simple, mul_inv_rev]
    refine ⟨by group, ?_⟩
    by_cases h : (π ω)⁻¹ * s i * π ω = t
    · rw [if_pos (hiff.mpr h)]
      simp [h, add_assoc]
    · rw [if_neg (fun h' => h (hiff.mp h'))]
      simp [h]

private lemma alternatingWord_two_mul_succ (i j : B) (m : ℕ) :
    alternatingWord i j (2 * (m + 1)) = i :: j :: alternatingWord i j (2 * m) := by
  rw [show 2 * (m + 1) = (2 * m + 1) + 1 by ring, alternatingWord_succ',
    alternatingWord_succ']
  have h1 : ¬ Even (2 * m + 1) := by simp [parity_simps]
  have h2 : Even (2 * m) := even_two_mul m
  simp [h1, h2]

private lemma alternatingWord_two_mul_append (i j : B) (m : ℕ) :
    alternatingWord i j (2 * (m + 1)) = alternatingWord i j (2 * m) ++ [i, j] := by
  rw [show 2 * (m + 1) = (2 * m + 1) + 1 by ring, alternatingWord_succ,
    alternatingWord_succ]
  simp

private lemma reverse_alternatingWord_two_mul (i j : B) (m : ℕ) :
    (alternatingWord i j (2 * m)).reverse = alternatingWord j i (2 * m) := by
  induction m with
  | zero => simp [alternatingWord]
  | succ m ih =>
    rw [alternatingWord_two_mul_append, reverse_append, ih, alternatingWord_two_mul_succ]
    simp

private lemma parityWord_alternatingWord (i j : B) (m : ℕ) :
    cs.parityWord (alternatingWord i j (2 * m)) = (cs.parityStep i * cs.parityStep j) ^ m := by
  induction m with
  | zero => simp [alternatingWord, parityWord]
  | succ m ih =>
    rw [alternatingWord_two_mul_succ, parityWord_cons, parityWord_cons, ih, pow_succ']
    simp only [mul_assoc]

private lemma wordProd_alternatingWord_odd (i j : B) (k : ℕ) :
    π (alternatingWord i j (2 * k + 1)) = s j * (s i * s j) ^ k := by
  rw [prod_alternatingWord_eq_mul_pow]
  have h1 : ¬ Even (2 * k + 1) := by simp [parity_simps]
  have h2 : (2 * k + 1) / 2 = k := by omega
  simp [h1, h2]

/-- A list of length `2 p` that is periodic with period `p` is two copies of its first
half. -/
private lemma eq_take_append_take {α : Type*} (L : List α) (p : ℕ) (hlen : L.length = 2 * p)
    (hper : ∀ (k : ℕ) (hk : k + p < L.length), L[k + p] = L[k]) :
    L = L.take p ++ L.take p := by
  apply List.ext_getElem
  · simp; omega
  · intro k h1 h2
    by_cases hk : k < p
    · rw [List.getElem_append_left (by simp; omega), List.getElem_take]
    · rw [List.getElem_append_right (by simp; omega), List.getElem_take]
      have hmin : (L.take p).length = p := by simp; omega
      simp only [hmin]
      have := hper (k - p) (by omega)
      simp only [show k - p + p = k by omega] at this
      exact this

/-- The left inversion sequence of the alternating word of length `2 · M i j` is the
concatenation of two copies of its first half. -/
private lemma leftInvSeq_braid_halves (i j : B) :
    lis (alternatingWord j i (2 * M i j)) =
      (lis (alternatingWord j i (2 * M i j))).take (M i j) ++
        (lis (alternatingWord j i (2 * M i j))).take (M i j) := by
  apply eq_take_append_take _ _ (by simp)
  intro k hk
  have hk' : k + M i j < 2 * M i j := by simpa using hk
  rw [cs.getElem_leftInvSeq_alternatingWord j i (M i j) (k + M i j) hk',
    cs.getElem_leftInvSeq_alternatingWord j i (M i j) k (by omega),
    wordProd_alternatingWord_odd, wordProd_alternatingWord_odd, pow_add,
    cs.simple_mul_simple_pow i j, mul_one]

private lemma count_rightInvSeq_braid (i j : B) (t : W) :
    (((ris (alternatingWord i j (2 * M i j))).count t : ℕ) : ZMod 2) = 0 := by
  rw [← reverse_alternatingWord_two_mul j i, rightInvSeq_reverse, count_reverse,
    cs.leftInvSeq_braid_halves, count_append, ← two_mul]
  push_cast
  rw [two_eq_zero, zero_mul]

theorem parityStep_isLiftable : M.IsLiftable cs.parityStep := by
  intro i j
  rw [← parityWord_alternatingWord]
  ext ⟨t, b⟩ : 1
  rw [parityWord_apply, cs.count_rightInvSeq_braid]
  have h1 : π (alternatingWord i j (2 * M i j)) = 1 := by
    rw [prod_alternatingWord_eq_mul_pow]
    simp [cs.simple_mul_simple_pow]
  simp [h1]

/-- The parity action of `W` on `W × ZMod 2`. -/
noncomputable def parityHom : W →* Equiv.Perm (W × ZMod 2) :=
  cs.lift ⟨cs.parityStep, cs.parityStep_isLiftable⟩

theorem parityHom_wordProd (ω : List B) : cs.parityHom (π ω) = cs.parityWord ω := by
  induction ω with
  | nil => simp [parityWord]
  | cons i ω ih =>
    rw [wordProd_cons, map_mul, ih, parityWord_cons, parityHom, lift_apply_simple]

/-- The inversion parity `n(w, t)`: the parity of the number of occurrences of `t` in the
right inversion sequence of any word for `w`. -/
noncomputable def invParity (w t : W) : ZMod 2 := (cs.parityHom w (t, 0)).2

theorem invParity_wordProd (ω : List B) (t : W) :
    cs.invParity (π ω) t = ((ris ω).count t : ZMod 2) := by
  simp [invParity, parityHom_wordProd, parityWord_apply]

theorem parityHom_apply (w t : W) (b : ZMod 2) :
    cs.parityHom w (t, b) = (w * t * w⁻¹, b + cs.invParity w t) := by
  obtain ⟨ω, -, rfl⟩ := cs.exists_reduced_word w
  rw [parityHom_wordProd, parityWord_apply, invParity_wordProd]

theorem invParity_one (t : W) : cs.invParity 1 t = 0 := by
  simp [invParity]

theorem invParity_mul (x y t : W) :
    cs.invParity (x * y) t = cs.invParity y t + cs.invParity x (y * t * y⁻¹) := by
  have h := congrArg Prod.snd (show cs.parityHom (x * y) (t, 0) =
      cs.parityHom x (cs.parityHom y (t, 0)) by rw [map_mul, Equiv.Perm.mul_apply])
  rw [parityHom_apply, parityHom_apply, parityHom_apply] at h
  simpa using h

theorem invParity_simple_self (i : B) : cs.invParity (s i) (s i) = 1 := by
  have := cs.invParity_wordProd [i] (s i)
  simpa using this

theorem invParity_self {t : W} (ht : cs.IsReflection t) : cs.invParity t t = 1 := by
  obtain ⟨x, i, rfl⟩ := ht
  have hc : x⁻¹ * (x * s i * x⁻¹) * x = s i := by group
  have hs : s i * s i * (s i)⁻¹ = s i := by simp
  have h0 : cs.invParity x⁻¹ (x * s i * x⁻¹) + cs.invParity x (s i) = 0 := by
    have := cs.invParity_mul x x⁻¹ (x * s i * x⁻¹)
    rw [mul_inv_cancel, invParity_one, inv_inv, hc] at this
    exact this.symm
  have h1 := cs.invParity_mul (x * s i) x⁻¹ (x * s i * x⁻¹)
  rw [show x * s i * x⁻¹ = x * s i * x⁻¹ from rfl, inv_inv, hc,
    cs.invParity_mul x (s i) (s i), hs, invParity_simple_self] at h1
  rw [h1]
  calc cs.invParity x⁻¹ (x * s i * x⁻¹) + (1 + cs.invParity x (s i))
      = (cs.invParity x⁻¹ (x * s i * x⁻¹) + cs.invParity x (s i)) + 1 := by ring
    _ = 1 := by rw [h0, zero_add]

private lemma zmod_two_cases (a : ZMod 2) : a = 0 ∨ a = 1 := by
  fin_cases a <;> simp

/-- An odd inversion parity at a reduced word forces membership in its right inversion
sequence. -/
private lemma mem_rightInvSeq_of_invParity {ω : List B} {t : W}
    (h : cs.invParity (π ω) t = 1) : t ∈ ris ω := by
  rw [invParity_wordProd] at h
  by_contra hm
  rw [List.count_eq_zero_of_not_mem hm] at h
  exact absurd h (by decide)

/-- **Strong exchange condition.** For any word `ω`, reduced or not, every right
inversion of `π ω` occurs in the right inversion sequence of `ω`. -/
theorem mem_rightInvSeq_of_isRightInversion {ω : List B} {t : W}
    (ht : cs.IsRightInversion (π ω) t) : t ∈ ris ω := by
  apply cs.mem_rightInvSeq_of_invParity
  rcases zmod_two_cases (cs.invParity (π ω) t) with h0 | h1
  · exfalso
    have htt : t * t * t⁻¹ = t := by simp
    have hwt : cs.invParity (π ω * t) t = 1 := by
      rw [invParity_mul, invParity_self cs ht.1, htt, h0, add_zero]
    obtain ⟨ν, rν, hν⟩ := cs.exists_reduced_word' (π ω * t)
    rw [hν] at hwt
    have hmem := cs.mem_rightInvSeq_of_invParity hwt
    have hinv := cs.isRightInversion_of_mem_rightInvSeq rν hmem
    have h2 := hinv.2
    rw [← hν, mul_assoc, ht.1.mul_self, mul_one] at h2
    exact absurd ht.2 (not_lt.mpr h2.le)
  · exact h1

theorem isRightInversion_iff_mem_rightInvSeq {ω : List B} (rω : cs.IsReduced ω) {t : W} :
    cs.IsRightInversion (π ω) t ↔ t ∈ ris ω :=
  ⟨cs.mem_rightInvSeq_of_isRightInversion, cs.isRightInversion_of_mem_rightInvSeq rω⟩

/-- **Exchange condition.** If `s i` is a right descent of `π ω`, then `π ω * s i` is the
product of `ω` with one letter deleted. The word `ω` need not be reduced. -/
theorem exchange {ω : List B} {i : B}
    (hi : cs.IsRightDescent (π ω) i) :
    ∃ j < ω.length, π ω * s i = π (ω.eraseIdx j) := by
  have hinv : cs.IsRightInversion (π ω) (s i) :=
    (cs.isRightInversion_simple_iff_isRightDescent _ i).mpr hi
  obtain ⟨j, hj, hjeq⟩ := List.getElem_of_mem (cs.mem_rightInvSeq_of_isRightInversion hinv)
  have hjl : j < ω.length := by simpa using hj
  refine ⟨j, hjl, ?_⟩
  rw [← cs.wordProd_mul_getD_rightInvSeq ω j, List.getD_eq_getElem _ _ hj, hjeq]

/-- If `s i` is not a left descent and `s j` is not a right descent of `w`, then either
`s i * w * s j = w` or the length goes up by two (Humphreys §7.2). -/
theorem simple_mul_mul_simple_of_length {w : W} {i j : B}
    (hi : ℓ w < ℓ (s i * w)) (hj : ℓ w < ℓ (w * s j)) :
    s i * w * s j = w ∨ ℓ (s i * w * s j) = ℓ w + 2 := by
  have hiw : ℓ (s i * w) = ℓ w + 1 := by
    rcases cs.length_simple_mul w i with h | h <;> omega
  rcases cs.length_mul_simple (s i * w) j with h | h
  · exact Or.inr (by omega)
  · left
    obtain ⟨ω, hlen, rfl⟩ := cs.exists_reduced_word w
    have hdesc : cs.IsRightDescent (π (i :: ω)) j := by
      unfold IsRightDescent; rw [wordProd_cons]; omega
    obtain ⟨k, hk, hkeq⟩ := cs.exchange hdesc
    rw [wordProd_cons] at hkeq
    rcases k with _ | k
    · simpa using hkeq
    · exfalso
      rw [List.eraseIdx_cons_succ, wordProd_cons, mul_assoc] at hkeq
      have hwj : π ω * s j = π (ω.eraseIdx k) := mul_left_cancel hkeq
      have hle := cs.length_wordProd_le (ω.eraseIdx k)
      rw [← hwj, List.length_eraseIdx] at hle
      simp at hk
      have : k < ω.length := by omega
      simp [this] at hle
      omega

end CoxeterSystem
