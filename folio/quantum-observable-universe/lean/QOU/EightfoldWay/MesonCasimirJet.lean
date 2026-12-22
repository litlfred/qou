/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.EightfoldWay.MesonFusionReadingNotSelected
import Mathlib.Tactic.LinearCombination

/-!
# The Casimir jet of a product of q-integers, and why `23` matches only for adjacent pairs

Audit: `docs/audits/2026-12-18-mk-mpi-six-step-attack.md` (attack A3).

Write `t = q + q⁻¹` and `s = t − 2` (so `s = (q − 1)²/q`; for `q = e^ε`, `s = ε² + O(ε⁴)`).
The q-integer `[n]_q` is the Chebyshev value `qn t n` (`MesonFusionReadingNotSelected.qn`).

**Human statement.** Over any commutative ring, modulo `s²`,

* `6·[n]_q ≡ 6n + n(n² − 1)·s` (`six_qn_jet`): the first jet of a q-integer is its
  `sl₂` Casimir `(n² − 1)/4` times `2n/3`;
* `36·[a]_q[b]_q ≡ 36ab + 6ab((a² − 1) + (b² − 1))·s` (`thirtysix_qn_mul_jet`): the first jet
  of the fusion dimension is the summed Casimir;
* `(a² − 1) + (b² − 1) − (2ab − 1) = (a − b − 1)(a − b + 1)` (`casimir_sum_sub_gmor`), so the
  summed Casimir equals the leading-order GMOR strange ratio `2ab − 1` iff `|a − b| = 1`
  (`casimir_sum_eq_gmor_iff`).

For `(a, b) = (3, 4)` both sides are `23`. Since the corpus already imposes the adjacency
`h_K = h_π + 1`, the coincidence adds no selection information: the identity holds for every
pair, and the match with `2ab − 1` restates adjacency. No measured value enters.
-/

namespace QOU.EightfoldWay.MesonCasimirJet

open QOU.EightfoldWay.MesonFusionReadingNotSelected

variable {R : Type*} [CommRing R]

/-- The first jet in `s = t − 2` of a q-integer: `6[n] ≡ 6n + n(n²−1) s (mod s²)`. -/
theorem six_qn_jet (s : R) (n : ℕ) :
    ∃ r : R, 6 * qn (s + 2) n = 6 * (n : R) + (n : R) * ((n : R) ^ 2 - 1) * s + s ^ 2 * r := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => exact ⟨0, by simp [qn]⟩
    | 1, _ => exact ⟨0, by simp [qn]⟩
    | k + 2, ih =>
      obtain ⟨r1, h1⟩ := ih (k + 1) (by omega)
      obtain ⟨r0, h0⟩ := ih k (by omega)
      refine ⟨(s + 2) * r1 - r0 + ((k : R) + 1) * (k : R) * ((k : R) + 2), ?_⟩
      simp only [qn]
      push_cast at h1 h0 ⊢
      linear_combination (s + 2) * h1 - h0

/-- The first jet of a product of two q-integers is the summed Casimir:
`36[a][b] ≡ 36ab + 6ab((a²−1)+(b²−1)) s (mod s²)`. -/
theorem thirtysix_qn_mul_jet (s : R) (a b : ℕ) :
    ∃ r : R, 36 * (qn (s + 2) a * qn (s + 2) b) =
      36 * ((a : R) * b) + 6 * ((a : R) * b) * (((a : R) ^ 2 - 1) + ((b : R) ^ 2 - 1)) * s
        + s ^ 2 * r := by
  obtain ⟨ra, ha⟩ := six_qn_jet s a
  obtain ⟨rb, hb⟩ := six_qn_jet s b
  refine ⟨(a : R) * ((b : R) ^ 2 - 1) * ((a : R) ^ 2 - 1) * (b : R)
      + 6 * (a : R) * rb + 6 * (b : R) * ra
      + s * ((a : R) * ((a : R) ^ 2 - 1) * rb + (b : R) * ((b : R) ^ 2 - 1) * ra)
      + s ^ 2 * ra * rb, ?_⟩
  linear_combination (6 * qn (s + 2) b) * ha
    + (6 * (a : R) + (a : R) * ((a : R) ^ 2 - 1) * s + s ^ 2 * ra) * hb

/-- Summed Casimir minus the leading-order GMOR strange ratio factors through the gap. -/
theorem casimir_sum_sub_gmor (a b : ℤ) :
    ((a ^ 2 - 1) + (b ^ 2 - 1)) - (2 * a * b - 1) = (a - b - 1) * (a - b + 1) := by
  ring

/-- The summed Casimir equals `2ab − 1` exactly for adjacent labels. -/
theorem casimir_sum_eq_gmor_iff (a b : ℤ) :
    (a ^ 2 - 1) + (b ^ 2 - 1) = 2 * a * b - 1 ↔ (a - b = 1 ∨ a - b = -1) := by
  have h := casimir_sum_sub_gmor a b
  constructor
  · intro he
    have h0 : (a - b - 1) * (a - b + 1) = 0 := by rw [← h]; omega
    rcases mul_eq_zero.mp h0 with h1 | h1
    · left; omega
    · right; omega
  · rintro (h1 | h1)
    · linear_combination (a - b + 1) * h1
    · linear_combination (a - b - 1) * h1

/-- The kaon pair: both sides are `23`. -/
theorem kaon_pair_casimir_eq_gmor : ((3 : ℤ) ^ 2 - 1) + (4 ^ 2 - 1) = 23 ∧
    2 * (3 : ℤ) * 4 - 1 = 23 := by norm_num

end QOU.EightfoldWay.MesonCasimirJet
