import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.List.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring


/-!
# QOU.Archimedean.QMomentumProperties — properties of q-momentum

The q-momentum of a braid word with crossing signs `ε₁, …, ε_k` is
`p_q = Σ_j [ε_j]_q`, `[ε]_q = (q^ε - q^{-ε}) / (q - q^{-1})`.  Since
`[±1]_q = ±1`, on words with signs `±1` it is the exponent sum.  This file
proves additivity under concatenation, invariance under conjugation by a
generator (Markov I), the shift `±1 = ±[1]_q` under stabilisation
(Markov II), and the parity `p_q(β^σ) = -p_{q^{-1}}(β)` under the mirror.

LaTeX: `\label{prop:q-momentum-properties}`
-/

namespace QOU.Archimedean

noncomputable section

/-- The `q`-integer `[ε]_q = (q^ε - q^{-ε}) / (q - q^{-1})` at an integer `ε`. -/
def qIntZ {k : Type*} [Field k] (q : k) (ε : ℤ) : k :=
  (q ^ ε - q ^ (-ε)) / (q - q⁻¹)

/-- The q-momentum of a braid, computed from its crossing signs:
    `p_q = Σ_j [ε_j]_q`. -/
def qMomentumP {k : Type*} [Field k] (q : k) (crossingSigns : List ℤ) : k :=
  (crossingSigns.map (qIntZ q)).sum

/-- `[1]_q = 1` and `[-1]_q = -1` whenever `q - q⁻¹ ≠ 0`. -/
theorem qIntZ_one {k : Type*} [Field k] {q : k} (hq : q - q⁻¹ ≠ 0) : qIntZ q 1 = 1 := by
  unfold qIntZ; rw [zpow_one, zpow_neg_one, div_self hq]

theorem qIntZ_neg_one {k : Type*} [Field k] {q : k} (hq : q - q⁻¹ ≠ 0) :
    qIntZ q (-1) = -1 := by
  unfold qIntZ
  rw [neg_neg, zpow_one, zpow_neg_one, ← neg_sub, neg_div, div_self hq]

/-- `[ε]_q` is odd in `ε`. -/
theorem qIntZ_neg {k : Type*} [Field k] (q : k) (ε : ℤ) : qIntZ q (-ε) = - qIntZ q ε := by
  unfold qIntZ; rw [neg_neg, ← neg_div, neg_sub]

/-- `[ε]_q` is invariant under `q ↦ q⁻¹`. -/
theorem qIntZ_inv {k : Type*} [Field k] (q : k) (ε : ℤ) : qIntZ q⁻¹ ε = qIntZ q ε := by
  unfold qIntZ
  rw [inv_zpow', inv_zpow', neg_neg, inv_inv, ← neg_sub, ← neg_sub q, neg_div_neg_eq]

/-- **Additivity of q-momentum under braid concatenation.**
    `p_q(β₁β₂) = p_q(β₁) + p_q(β₂)`. -/
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] climax-volume-mass/q-momentum-properties
theorem qMomentumP_additive {k : Type*} [Field k] (q : k) (s₁ s₂ : List ℤ) :
    qMomentumP q (s₁ ++ s₂) = qMomentumP q s₁ + qMomentumP q s₂ := by
  unfold qMomentumP; rw [List.map_append, List.sum_append]

/-- On words whose signs are `±1`, the q-momentum is the exponent sum. -/
theorem qMomentumP_eq_expSum {k : Type*} [Field k] {q : k} (hq : q - q⁻¹ ≠ 0)
    (s : List ℤ) (hs : ∀ ε ∈ s, ε = 1 ∨ ε = -1) :
    qMomentumP q s = ((s.sum : ℤ) : k) := by
  induction s with
  | nil => simp [qMomentumP]
  | cons a t ih =>
      have ht : ∀ ε ∈ t, ε = 1 ∨ ε = -1 := fun ε h => hs ε (List.mem_cons_of_mem a h)
      have h1 : qMomentumP q (a :: t) = qIntZ q a + qMomentumP q t := by
        simp [qMomentumP]
      rw [h1, ih ht, List.sum_cons, Int.cast_add]
      rcases hs a (List.mem_cons_self) with rfl | rfl
      · rw [qIntZ_one hq, Int.cast_one]
      · rw [qIntZ_neg_one hq, Int.cast_neg, Int.cast_one]

/-- **Markov I (conjugation by a generator).**  Conjugating by `σ^ε`
    adds the letters `ε` and `-ε`, which cancel. -/
theorem qMomentumP_conj {k : Type*} [Field k] (q : k) (ε : ℤ) (s : List ℤ) :
    qMomentumP q ([ε] ++ s ++ [-ε]) = qMomentumP q s := by
  rw [qMomentumP_additive, qMomentumP_additive]
  simp only [qMomentumP, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero,
    qIntZ_neg]
  ring

/-- **Markov II (stabilisation).**  `β ↦ β σ_n^{±1}` shifts `p_q` by `±[1]_q`. -/
theorem qMomentumP_stabilise {k : Type*} [Field k] (q : k) (s : List ℤ) (ε : ℤ) :
    qMomentumP q (s ++ [ε]) = qMomentumP q s + qIntZ q ε := by
  rw [qMomentumP_additive]; simp [qMomentumP]

/-- **Parity.**  The mirror reverses every crossing, and
    `p_q(β^σ) = -p_{q⁻¹}(β)`. -/
theorem qMomentumP_mirror {k : Type*} [Field k] (q : k) (s : List ℤ) :
    qMomentumP q (s.map Neg.neg) = - qMomentumP q⁻¹ s := by
  induction s with
  | nil => simp [qMomentumP]
  | cons a t ih =>
      simp only [qMomentumP, List.map_cons, List.sum_cons] at ih ⊢
      rw [ih, qIntZ_neg, qIntZ_inv]
      ring

/-- Reversing a word does not change its q-momentum. -/
theorem qMomentumP_reverse {k : Type*} [Field k] (q : k) (s : List ℤ) :
    qMomentumP q s.reverse = qMomentumP q s := by
  unfold qMomentumP; rw [List.map_reverse, List.sum_reverse]

/-- Negating every sign negates the q-momentum, at the same `q`. -/
theorem qMomentumP_map_neg {k : Type*} [Field k] (q : k) (s : List ℤ) :
    qMomentumP q (s.map Neg.neg) = - qMomentumP q s := by
  induction s with
  | nil => simp [qMomentumP]
  | cons a t ih =>
      simp only [qMomentumP, List.map_cons, List.sum_cons] at ih ⊢
      rw [ih, qIntZ_neg]
      ring

/-- **Markov I (conjugation by a whole word).**  The signs of `w β w⁻¹` are those of `w`,
    then of `β`, then of `w` reversed and negated; the first and last parts cancel. -/
theorem qMomentumP_conj_word {k : Type*} [Field k] (q : k) (w s : List ℤ) :
    qMomentumP q (w ++ s ++ (w.reverse.map Neg.neg)) = qMomentumP q s := by
  rw [qMomentumP_additive, qMomentumP_additive, qMomentumP_map_neg, qMomentumP_reverse]
  ring

/-- A braid word: letters `(i, ε)` for `σ_i^ε`. -/
abbrev BraidWord := List (ℕ × ℤ)

/-- One step of the Artin presentation of the braid groups, applied inside a word:
    the braid relation `σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}`, far commutation
    `σ_i σ_j = σ_j σ_i` for `|i - j| ≥ 2`, and free cancellation `σ_i^ε σ_i^{-ε} = 1`. -/
inductive BraidStep : BraidWord → BraidWord → Prop
  | braid (u v : BraidWord) (i : ℕ) :
      BraidStep (u ++ [(i, 1), (i + 1, 1), (i, 1)] ++ v) (u ++ [(i + 1, 1), (i, 1), (i + 1, 1)] ++ v)
  | far (u v : BraidWord) (i j : ℕ) (h : i + 2 ≤ j ∨ j + 2 ≤ i) :
      BraidStep (u ++ [(i, 1), (j, 1)] ++ v) (u ++ [(j, 1), (i, 1)] ++ v)
  | cancel (u v : BraidWord) (i : ℕ) (ε : ℤ) :
      BraidStep (u ++ [(i, ε), (i, -ε)] ++ v) (u ++ v)

/-- **Well defined on the braid group.**  Two words related by the Artin relations and free
    cancellation (the equivalence relation generated by `BraidStep`, whose classes are the
    elements of `B_n`) have the same q-momentum of their sign lists. -/
theorem qMomentumP_braid_invariant {k : Type*} [Field k] (q : k) {w w' : BraidWord}
    (h : Relation.EqvGen BraidStep w w') :
    qMomentumP q (w.map Prod.snd) = qMomentumP q (w'.map Prod.snd) := by
  induction h with
  | rel a b hab =>
      cases hab with
      | braid u v i => simp
      | far u v i j _ =>
          simp only [List.map_append, List.map_cons, List.map_nil, qMomentumP_additive]
      | cancel u v i ε =>
          simp only [List.map_append, List.map_cons, List.map_nil, qMomentumP_additive]
          simp only [qMomentumP, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
            qIntZ_neg]
          ring
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂

/-- The left-fold form of the sum, as the definition block writes it, agrees with `qMomentumP`. -/
theorem qMomentumP_eq_foldl {k : Type*} [Field k] (q : k) (s : List ℤ) :
    s.foldl (fun acc ε => acc + qIntZ q ε) 0 = qMomentumP q s := by
  unfold qMomentumP
  rw [List.sum_eq_foldl, List.foldl_map]

/-- **The four properties together** (`prop:q-momentum-properties`): additivity, invariance
    under conjugation by any word and under the braid relations, the Markov II shift, and the
    mirror parity. -/
theorem qMomentumP_properties {k : Type*} [Field k] (q : k) :
    (∀ s₁ s₂ : List ℤ, qMomentumP q (s₁ ++ s₂) = qMomentumP q s₁ + qMomentumP q s₂) ∧
    (∀ w s : List ℤ, qMomentumP q (w ++ s ++ (w.reverse.map Neg.neg)) = qMomentumP q s) ∧
    (∀ w w' : BraidWord, Relation.EqvGen BraidStep w w' →
      qMomentumP q (w.map Prod.snd) = qMomentumP q (w'.map Prod.snd)) ∧
    (∀ (s : List ℤ) (ε : ℤ), qMomentumP q (s ++ [ε]) = qMomentumP q s + qIntZ q ε) ∧
    (∀ s : List ℤ, qMomentumP q (s.map Neg.neg) = - qMomentumP q⁻¹ s) :=
  ⟨qMomentumP_additive q, qMomentumP_conj_word q, fun _ _ h => qMomentumP_braid_invariant q h,
    qMomentumP_stabilise q, qMomentumP_mirror q⟩

end

end QOU.Archimedean
