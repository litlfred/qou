/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.FirstThreeLabels
import BraidKnotOctonion.jet_convergence_classical_limit
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# The share of the standard channel is at most one half in the limit

Content block:
[`prop:jet-convergence-classical-limit`](../../mass-archimedean-realisation/jet-convergence-classical-limit.md).

Give each diagram `λ ⊢ n` a weight that is not negative. The share of a channel `ν ⊢ 3` is the
weighted number of times `S^ν` occurs in the restrictions of the `S^λ` to `S_3`, divided by the same
number for all three channels. By `FirstThreeLabels.hook_le` the share of `(2, 1)` is at most
`(n - 1) / (2 n - 5)`, whatever the weights are.

The share of `(2, 1)` among the `q`-dimensions of the three channels is `[2]_q / (2 + [2]_q)`. That
number is larger than `1/2` if `q > 1`, so it is not the limit (`not_converges`).
`standard_channel_bound` is the statement of the block.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.ClassicalShare

open Finset QOU.BraidKnot QOU.BraidKnot.SpechtClassification QOU.BraidKnot.FirstThreeLabels

variable {R : Type*} [CommRing R]

/-- The weighted multiplicity of the channel `(2, 1)`. -/
noncomputable def hookSum {n : ℕ} (w : PartitionIndex n → R) : R := ∑ i, w i * hook i.1

/-- The weighted multiplicity of the channels `(3)` and `(1, 1, 1)`. -/
noncomputable def sideSum {n : ℕ} (w : PartitionIndex n → R) : R :=
  ∑ i, w i * (row i.1 + column i.1 : ℕ)

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem hookSum_le {m : ℕ} (w : PartitionIndex (m + 3) → R) (hw : ∀ i, 0 ≤ w i) :
    (m - 1) * hookSum w ≤ (m + 2) * sideSum w := by
  rw [hookSum, sideSum, mul_sum, mul_sum]
  refine sum_le_sum fun i _ => ?_
  have h := (Nat.cast_le (α := R)).2 (hook_le i)
  push_cast at h ⊢
  have h' : ((m : R) - 1) * hook i.1 ≤ (m + 2) * (row i.1 + column i.1) := by linarith
  calc ((m : R) - 1) * (w i * hook i.1) = w i * ((m - 1) * hook i.1) := by ring
    _ ≤ w i * ((m + 2) * (row i.1 + column i.1)) := mul_le_mul_of_nonneg_left h' (hw i)
    _ = _ := by ring

/-- The share `s` of the standard channel satisfies `(2 m + 1) s ≤ m + 2`, where `n = m + 3`. -/
theorem share_le {m : ℕ} (w : PartitionIndex (m + 3) → R) (hw : ∀ i, 0 ≤ w i) {s : R}
    (hZ : 0 < hookSum w + sideSum w) (hs : s * (hookSum w + sideSum w) = hookSum w) :
    (2 * m + 1) * s ≤ m + 2 := by
  refine le_of_mul_le_mul_right ?_ hZ
  have h := hookSum_le w hw
  linear_combination h + (2 * (m : R) + 1) * hs

/-- Let `t > 2` and let `L` be the number with `L (2 + t) = t`. For no
family of weights does the share of the standard channel converge to `L`. -/
theorem not_converges_of_two_lt [Archimedean R] (w : ∀ m, PartitionIndex (m + 3) → R)
    (hw : ∀ m i, 0 ≤ w m i) {s : ℕ → R} (hZ : ∀ m, 0 < hookSum (w m) + sideSum (w m))
    (hs : ∀ m, s m * (hookSum (w m) + sideSum (w m)) = hookSum (w m)) {t L : R} (ht : 2 < t)
    (hL : L * (2 + t) = t) : ¬ SeqOrderConverges s L := by
  intro h
  have hg : 0 < 2 * L - 1 := by
    refine pos_of_mul_pos_left (b := 2 + t) ?_ (by linarith)
    linear_combination ht - 2 * hL
  obtain ⟨N, hN⟩ := h 4 (by norm_num) _ hg
  obtain ⟨M, hM⟩ := Archimedean.arch (6 : R) hg
  rw [nsmul_eq_mul] at hM
  have h1 := (hN (max N M) (le_max_left _ _)).1
  have h2 := share_le (w (max N M)) (hw _) (hZ _) (hs _)
  have h3 : (M : R) ≤ (max N M : ℕ) := Nat.cast_le.2 (le_max_right _ _)
  set k : R := ((max N M : ℕ) : R)
  have hk : 0 ≤ k := Nat.cast_nonneg _
  have h4 := mul_le_mul_of_nonneg_right h3 hg.le
  push_cast at h1
  nlinarith [mul_lt_mul_of_pos_left h1 (show 0 < 2 * k + 1 by linarith)]

/-- For `q > 1` the number `d_q(2,1) / Σ_ν d_q(ν)` is not the limit of the share of the standard
channel, for the weights `d_q(λ)²` or for any other weights that are not negative. -/
theorem not_converges [Archimedean R] (q : Rˣ) (hq : 1 < (q : R))
    (w : ∀ m, PartitionIndex (m + 3) → R) (hw : ∀ m i, 0 ≤ w m i) {s : ℕ → R}
    (hZ : ∀ m, 0 < hookSum (w m) + sideSum (w m))
    (hs : ∀ m, s m * (hookSum (w m) + sideSum (w m)) = hookSum (w m)) {L : R}
    (hL : L * (dq3 q .triv + dq3 q .std + dq3 q .sign) = dq3 q .std) :
    ¬ SeqOrderConverges s L := by
  refine not_converges_of_two_lt w hw hZ hs (std_channel_strictly_enhanced_of_one_lt q hq).1 ?_
  simp only [dq3] at hL
  linear_combination hL

-- Ref: [feray-meliot2012] (the coherent weights, for which the share is constant)
/-- **A bound for the standard channel.** For `n = m + 3` the share `s` of `(2, 1)` satisfies
`(2 n - 5) s ≤ n - 1`. So it does not tend to `[2]_q / (2 + [2]_q)` if `q > 1`. -/
theorem standard_channel_bound [Archimedean R] (w : ∀ m, PartitionIndex (m + 3) → R)
    (hw : ∀ m i, 0 ≤ w m i) {s : ℕ → R} (hZ : ∀ m, 0 < hookSum (w m) + sideSum (w m))
    (hs : ∀ m, s m * (hookSum (w m) + sideSum (w m)) = hookSum (w m)) :
    (∀ m : ℕ, (2 * m + 1) * s m ≤ m + 2) ∧
      ∀ (q : Rˣ) (L : R), 1 < (q : R) →
        L * (dq3 q .triv + dq3 q .std + dq3 q .sign) = dq3 q .std → ¬ SeqOrderConverges s L :=
  ⟨fun m => share_le (w m) (hw m) (hZ m) (hs m),
    fun q _ hq hL => not_converges q hq w hw hZ hs hL⟩

end QOU.BraidKnot.ClassicalShare
