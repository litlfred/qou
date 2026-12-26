import Mathlib.Tactic

/-!
# FCC layers carry the oscillator counts

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-fcc-layer-oscillator-ladder.md`.

The corpus FCC layers about the tetrahedral hole hold, per spin–isospin coset, `1, 3, 6, 10, …` sites
(`modular-shell-ladder.witness.json`, computed for layers 0–5). This file proves the counting identities that make
those layers an oscillator ladder:

* `layer_count_eq`: the per-label degeneracy `(N+1)(N+2)/2` written division-free, `2·g = (N+1)(N+2)`, for
  `g N = C(N+2, 2)`.
* `cumulative_label_count`: `∑_{N<K} C(N+2, 2) = C(K+2, 3)` (tetrahedral numbers), so four labels close at
  `4·C(K+2,3) = 4, 16, 40, 80, 140, 224` — the corpus layer closures.
* `filled_quanta`: the total level index of `K` filled layers in one label is `∑_{N<K} N·C(N+2,2) = 3·C(K+2,4)`,
  the exponent of the ladder's lowest term (`PauliLadderVacuumScalar`) at closed layers.

Natural numbers only; no measured value. The layer quantum ħω(A) itself is the corpus shell-term value
(`conj:folded-yukawa-shell-term`), not proved here.
-/

namespace QOU.Nuclear.FccLayerOscillatorCount

open Finset

/-- Per-label degeneracy of layer `N`: `2·C(N+2,2) = (N+1)(N+2)`. -/
theorem layer_count_eq (N : ℕ) : 2 * (N + 2).choose 2 = (N + 1) * (N + 2) := by
  induction N with
  | zero => decide
  | succ N ih =>
    rw [show N + 1 + 2 = (N + 2) + 1 by ring, Nat.choose_succ_succ' (N + 2) 1, Nat.choose_one_right]
    nlinarith [ih]

/-- Cumulative per-label count: `∑_{N<K} C(N+2,2) = C(K+2,3)`. -/
theorem cumulative_label_count (K : ℕ) : ∑ N ∈ range K, (N + 2).choose 2 = (K + 2).choose 3 := by
  induction K with
  | zero => simp
  | succ K ih =>
    rw [sum_range_succ, ih, show K + 1 + 2 = (K + 2) + 1 by ring, Nat.choose_succ_succ' (K + 2) 2]
    ring

/-- The four-label closures `4·C(K+2,3)` are `4, 16, 40, 80, 140, 224` for `K = 1, …, 6`. -/
theorem closures : (List.range 6).map (fun K => 4 * (K + 3).choose 3) = [4, 16, 40, 80, 140, 224] := by
  decide

/-- Division-free tetrahedral number: `6·C(K+2,3) = K(K+1)(K+2)`. -/
theorem six_mul_choose_three (K : ℕ) : 6 * (K + 2).choose 3 = K * (K + 1) * (K + 2) := by
  induction K with
  | zero => decide
  | succ K ih =>
    rw [show K + 1 + 2 = (K + 2) + 1 by ring, Nat.choose_succ_succ' (K + 2) 2]
    nlinarith [ih, layer_count_eq K]

/-- The level-`K` shell sum step: `K·C(K+2,2) = 3·C(K+2,3)`. -/
theorem level_mul_count (K : ℕ) : K * (K + 2).choose 2 = 3 * (K + 2).choose 3 := by
  have h1 := layer_count_eq K
  have h2 := six_mul_choose_three K
  have : 2 * (K * (K + 2).choose 2) = 2 * (3 * (K + 2).choose 3) := by nlinarith
  omega

/-- Total level index of `K` filled layers in one label: `∑_{N<K} N·C(N+2,2) = 3·C(K+2,4)`. -/
theorem filled_quanta (K : ℕ) : ∑ N ∈ range K, N * (N + 2).choose 2 = 3 * (K + 2).choose 4 := by
  induction K with
  | zero => decide
  | succ K ih =>
    rw [sum_range_succ, ih, show K + 1 + 2 = (K + 2) + 1 by ring, Nat.choose_succ_succ' (K + 2) 3,
      level_mul_count K]
    ring

end QOU.Nuclear.FccLayerOscillatorCount
