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

end

end QOU.Archimedean
