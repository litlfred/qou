import Mathlib.Tactic

/-!
# The Pauli ladder is linear in the transfer within a layer

Bean `qou-h1e0`. Audit `docs/audits/2026-12-18-ladder-vs-quartet-wigner.md`.

A label fills its states in order of level `ℓ i` (the FCC layer index of its `i`-th state). The ladder energy of `n`
occupied states is `E n = ∑_{i<n} ℓ i` (`PauliLadderVacuumScalar`: the lowest exponent). This file proves:

* `ladder_add_const`: while the next `m` states all lie in layer `K`, adding them costs exactly `m·K`;
* `transfer_cost`: moving `m` nucleons from a label whose top `m` states lie in layer `Kp` to a label whose next `m`
  states lie in layer `Kn` changes the total by `m·Kn − m·Kp` — linear in `m`, so linear in `|N − Z|`, not quadratic;
* `transfer_cost_closed`: across one closed layer (`Kn = Kp + 1`) each transferred nucleon costs one level.

Natural numbers only; no measured value.
-/

namespace QOU.Nuclear.LadderTransferLinear

open Finset

/-- Ladder energy of the first `n` states with levels `ℓ`. -/
def ladderE (ℓ : ℕ → ℕ) (n : ℕ) : ℕ := ∑ i ∈ range n, ℓ i

/-- Adding `m` states that all lie in layer `K` costs `m·K`. -/
theorem ladder_add_const (ℓ : ℕ → ℕ) (n m K : ℕ) (h : ∀ i, n ≤ i → i < n + m → ℓ i = K) :
    ladderE ℓ (n + m) = ladderE ℓ n + m * K := by
  induction m with
  | zero => simp
  | succ m ih =>
    have ih' := ih (fun i h1 h2 => h i h1 (by omega))
    unfold ladderE at *
    rw [show n + (m + 1) = (n + m) + 1 by ring, sum_range_succ, ih', h (n + m) (by omega) (by omega)]
    ring

/-- Transfer of `m` nucleons from a label topped in layer `Kp` to one opening in layer `Kn`. -/
theorem transfer_cost (ℓp ℓn : ℕ → ℕ) (np nn m Kp Kn : ℕ)
    (hp : ∀ i, np ≤ i → i < np + m → ℓp i = Kp) (hn : ∀ i, nn ≤ i → i < nn + m → ℓn i = Kn) :
    ladderE ℓp np + ladderE ℓn (nn + m) + m * Kp = ladderE ℓp (np + m) + ladderE ℓn nn + m * Kn := by
  rw [ladder_add_const ℓp np m Kp hp, ladder_add_const ℓn nn m Kn hn]
  ring

/-- Across one closed layer each transferred nucleon costs exactly one level. -/
theorem transfer_cost_closed (ℓp ℓn : ℕ → ℕ) (np nn m K : ℕ)
    (hp : ∀ i, np ≤ i → i < np + m → ℓp i = K) (hn : ∀ i, nn ≤ i → i < nn + m → ℓn i = K + 1) :
    ladderE ℓp np + ladderE ℓn (nn + m) = ladderE ℓp (np + m) + ladderE ℓn nn + m := by
  have := transfer_cost ℓp ℓn np nn m K (K + 1) hp hn
  linarith

end QOU.Nuclear.LadderTransferLinear
