/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import MathlibExt.QuantumPlanePBW
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Bose statistics from the `q`-symmetric algebra (PBW)

Bean `qou-l4t2`, premise P2 of the two-loop `c₂` scoping (owner card 2026-12-22, "Bose statistics
via PBW"). The slot premise `DiracZeroModeLine` weights the `n`-fold winding sector by `1/n`: the
Bose log-trace `log Z = Σₙ cₙ tⁿ / n` with `cₙ = 1` for each mode. This file shows that the weights
`cₙ` are fixed by the graded ranks of the Fock space, and that the `q`-symmetric algebra forces the
Bose value.

Fraction-free: `Σₖ aₖ tᵏ = exp(Σₙ cₙ tⁿ / n)` is stated in log-derivative (Newton) form,
`k aₖ = Σ_{n=1}^{k} cₙ a_{k−n}` (`NewtonLog`), over `ℤ`; no `1/n` and no `log` appear.

* `newtonLog_unique` — with `a₀ = 1`, the graded ranks determine every weight `cₙ`.
* `bose_mode`, `fermi_mode` — one mode with ranks `1, 1, 1, …` has `cₙ = 1` (Bose); one mode with
  ranks `1, 1, 0, …` (an exterior algebra) has `cₙ = (−1)ⁿ⁺¹` (Fermi).
* `qplane_bose` — the `q`-symmetric algebra of a rank-2 space, the quantum plane
  `R⟨u, v⟩ / (u v − q v u)`, has graded ranks `k + 1` by its PBW basis `vᵇ uᵃ`
  (`QuantumPlane.gradedRank_eq`), and so weights `cₙ = 2 = 1 + 1`: two Bose modes.
* `qplane_weights_eq_two`, `qplane_not_fermi` — no other weights fit; in particular not the Fermi
  weights of two exterior modes.

Ring-first: any nontrivial commutative ring and any `q`; no measured value enters. What stays a
premise is that the line's Fock space *is* the `q`-symmetric algebra (the `q`-eigenspace of the
braiding), not the `q`-exterior one.
-/

namespace QOU.Transcendental.BoseFromQSymmetric

open Finset

/-- **The log-trace in Newton form.** `Σₖ aₖ tᵏ = exp(Σₙ cₙ tⁿ / n)` as formal power series with
`a₀ = 1` is equivalent to `k aₖ = Σ_{n=1}^{k} cₙ a_{k−n}` for every `k` (take `t d/dt` of the log). -/
def NewtonLog (c a : ℕ → ℤ) : Prop :=
  ∀ k : ℕ, (k : ℤ) * a k = ∑ n ∈ range k, c (n + 1) * a (k - 1 - n)

/-- **The graded ranks determine the log-trace weights.** -/
theorem newtonLog_unique {c c' a : ℕ → ℤ} (ha : a 0 = 1) (h : NewtonLog c a)
    (h' : NewtonLog c' a) : ∀ n, c (n + 1) = c' (n + 1) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    have e := (h (n + 1)).symm.trans (h' (n + 1))
    rw [sum_range_succ, sum_range_succ, show n + 1 - 1 - n = 0 by omega, ha, mul_one,
      mul_one] at e
    have hs : ∑ m ∈ range n, c (m + 1) * a (n + 1 - 1 - m) =
        ∑ m ∈ range n, c' (m + 1) * a (n + 1 - 1 - m) :=
      sum_congr rfl fun m hm => by rw [ih m (mem_range.mp hm)]
    linarith

/-- **One Bose mode.** Ranks `1, 1, 1, …` (the polynomial ring, every occupation allowed) give
weights `cₙ = 1`: `log Z = Σ tⁿ / n`. -/
theorem bose_mode : NewtonLog (fun _ => 1) (fun _ => 1) := by
  intro k; simp

/-- Ranks of one exterior (Fermi) mode: occupation `0` or `1`. -/
def fermiRank (k : ℕ) : ℤ := if k ≤ 1 then 1 else 0

/-- **One Fermi mode.** Ranks `1, 1, 0, …` give weights `cₙ = (−1)ⁿ⁺¹`: `log Z = log(1 + t)`. -/
theorem fermi_mode : NewtonLog (fun n => (-1) ^ (n + 1)) fermiRank := by
  intro k
  match k with
  | 0 => simp [fermiRank]
  | 1 => simp [fermiRank]
  | m + 2 =>
    rw [sum_range_succ, sum_range_succ, sum_eq_zero fun n hn => by
      rw [fermiRank, if_neg (by have := mem_range.mp hn; omega), mul_zero]]
    simp only [fermiRank, show m + 2 - 1 - m = 1 by omega, show m + 2 - 1 - (m + 1) = 0 by omega]
    simp [pow_succ]

variable {R : Type*} [CommRing R] [Nontrivial R] (q : R)

/-- **The quantum plane is two Bose modes.** By PBW its degree-`k` piece has rank `k + 1`, and the
weights are `cₙ = 2`. -/
theorem qplane_bose :
    NewtonLog (fun _ => 2) (fun k => (QuantumPlane.gradedRank q k : ℤ)) := by
  intro k
  simp only [QuantumPlane.gradedRank_eq]
  have hr := sum_range_reflect (fun n : ℕ => (2 : ℤ) * (((n : ℕ) : ℤ) + 1)) k
  push_cast
  rw [hr]
  clear hr
  induction k with
  | zero => simp
  | succ k ih => rw [sum_range_succ, ← ih]; push_cast; ring

/-- **Only the Bose weights fit the quantum plane.** -/
theorem qplane_weights_eq_two {c : ℕ → ℤ}
    (h : NewtonLog c (fun k => (QuantumPlane.gradedRank q k : ℤ))) (n : ℕ) : c (n + 1) = 2 :=
  newtonLog_unique (by simp [QuantumPlane.gradedRank_eq]) h (qplane_bose q) n

/-- In particular the quantum plane is not two Fermi modes, whose weights are `2 (−1)ⁿ⁺¹`. -/
theorem qplane_not_fermi :
    ¬ NewtonLog (fun n => 2 * (-1) ^ (n + 1)) (fun k => (QuantumPlane.gradedRank q k : ℤ)) :=
  fun h => by have := qplane_weights_eq_two q h 1; norm_num at this

end QOU.Transcendental.BoseFromQSymmetric
