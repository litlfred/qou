/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# The single-strand reading-3 polynomial is a Chebyshev sequence; period three at `s = 1`

Owner question (2026-12-04): Ehrhart dilation and the `q^k` tower. The single-strand reading-3 character
of the γγ power `V^k` (`computations/probes/photon_pair_chain_hadic_probe.py`, `cheb2`) equals
`c k` below with `s = q² − 1 + q⁻²` (checked symbolically for `k ≤ 30` in
`computations/probes/q_ilp/cheb2_closed_form_check.py`). `c` is the Chebyshev sequence
`c k = λ^k + λ^{-k}`, `λ + λ⁻¹ = −s`.

* `cheb_period_three_at_one`: at `s = 1` (that is `q = 1`) the sequence has period three, and
  `c k = 2` when `3 ∣ k`, `c k = −1` otherwise. This is the exact origin of "reading 3".
* At `q₀` the period drifts (`θ − 2π/3 ≈ 0.0254`), so the sign pattern is quasi-periodic; that is
  a statement about a real angle and is recorded only in the audit, not here.

Pure `[CommRing R]`, no `sorry`, no axiom.
-/

namespace QOU.MassTheory.ReadingThreeChebyshev

variable {R : Type*} [CommRing R]

/-- `c 0 = 2`, `c 1 = −s`, `c (k+2) = −s · c (k+1) − c k`. -/
def cheb (s : R) : ℕ → R
  | 0 => 2
  | 1 => -s
  | k + 2 => -s * cheb s (k + 1) - cheb s k

theorem cheb_succ_succ (s : R) (k : ℕ) : cheb s (k + 2) = -s * cheb s (k + 1) - cheb s k := rfl

/-- At `s = 1` the Chebyshev sequence is `2, −1, −1, 2, −1, −1, …`. -/
theorem cheb_one_mod_three : ∀ k : ℕ,
    cheb (1 : R) (3 * k) = 2 ∧ cheb (1 : R) (3 * k + 1) = -1 ∧ cheb (1 : R) (3 * k + 2) = -1
  | 0 => by refine ⟨rfl, rfl, ?_⟩; simp [cheb]; ring
  | k + 1 => by
    obtain ⟨h0, h1, h2⟩ := cheb_one_mod_three k
    have e0 : cheb (1 : R) (3 * (k + 1)) = 2 := by
      rw [show 3 * (k + 1) = (3 * k + 1) + 2 by ring, cheb_succ_succ, h2, h1]; ring
    have e1 : cheb (1 : R) (3 * (k + 1) + 1) = -1 := by
      rw [show 3 * (k + 1) + 1 = (3 * k + 2) + 2 by ring, cheb_succ_succ,
        show 3 * k + 2 + 1 = 3 * (k + 1) by ring, e0, h2]; ring
    have e2 : cheb (1 : R) (3 * (k + 1) + 2) = -1 := by
      rw [cheb_succ_succ, e1, e0]; ring
    exact ⟨e0, e1, e2⟩

/-- Period three at `s = 1`. -/
theorem cheb_period_three_at_one (k : ℕ) : cheb (1 : R) (k + 3) = cheb (1 : R) k := by
  obtain ⟨j, rfl | rfl | rfl⟩ : ∃ j, k = 3 * j ∨ k = 3 * j + 1 ∨ k = 3 * j + 2 := by
    refine ⟨k / 3, ?_⟩; omega
  · rw [show 3 * j + 3 = 3 * (j + 1) by ring, (cheb_one_mod_three (j + 1)).1, (cheb_one_mod_three j).1]
  · rw [show 3 * j + 1 + 3 = 3 * (j + 1) + 1 by ring, (cheb_one_mod_three (j + 1)).2.1,
      (cheb_one_mod_three j).2.1]
  · rw [show 3 * j + 2 + 3 = 3 * (j + 1) + 2 by ring, (cheb_one_mod_three (j + 1)).2.2,
      (cheb_one_mod_three j).2.2]

/-! ## The probe's three-term transfer equals the Chebyshev sequence

`photon_pair_chain_hadic_probe.py` computes the single-strand character by the transfer
`(A, B, C) ↦ (C, A + X C, B − X C)` from `(1, 0, 0)`, with `X = (q − q⁻¹)²`, and reads off
`2A − (1 + X) B + ((1 + X)² − 2) C`. We prove this equals `cheb (1 + X) k`; note
`1 + X = q² − 1 + q⁻²`.
-/

/-- One step of the probe's transfer. -/
def step (X : R) (v : R × R × R) : R × R × R := (v.2.2, v.1 + X * v.2.2, v.2.1 - X * v.2.2)

/-- The transfer orbit of `(1, 0, 0)`. -/
def orbit (X : R) : ℕ → R × R × R
  | 0 => (1, 0, 0)
  | k + 1 => step X (orbit X k)

/-- The probe's read-off functional. -/
def readOff (X : R) (v : R × R × R) : R := 2 * v.1 - (1 + X) * v.2.1 + ((1 + X) ^ 2 - 2) * v.2.2

/-- The probe's single-strand character `cheb2(k)`. -/
def probeCheb (X : R) (k : ℕ) : R := readOff X (orbit X k)

/-- Cayley–Hamilton for the transfer: the read-off obeys the cubic recurrence of `(t − 1)(t² + s t + 1)`. -/
theorem probeCheb_cubic (X : R) (k : ℕ) :
    probeCheb X (k + 3) = -X * probeCheb X (k + 2) + X * probeCheb X (k + 1) + probeCheb X k := by
  simp only [probeCheb, orbit, readOff, step]
  ring

/-- The Chebyshev sequence obeys the same cubic recurrence (with `s = 1 + X`). -/
theorem cheb_cubic (X : R) (k : ℕ) :
    cheb (1 + X) (k + 3) = -X * cheb (1 + X) (k + 2) + X * cheb (1 + X) (k + 1) + cheb (1 + X) k := by
  rw [cheb_succ_succ (1 + X) (k + 1), cheb_succ_succ (1 + X) k]
  ring

/-- **Closed form.** The probe's single-strand reading-3 character is the Chebyshev sequence
`cheb (1 + X) k = 2 T_k(−(1 + X)/2)`, for every `k`. -/
theorem probeCheb_eq_cheb (X : R) : ∀ k : ℕ, probeCheb X k = cheb (1 + X) k
  | 0 => by simp [probeCheb, orbit, readOff, cheb]
  | 1 => by simp [probeCheb, orbit, readOff, step, cheb]
  | 2 => by simp [probeCheb, orbit, readOff, step, cheb]; ring
  | k + 3 => by
    rw [probeCheb_cubic, cheb_cubic, probeCheb_eq_cheb X (k + 2), probeCheb_eq_cheb X (k + 1),
      probeCheb_eq_cheb X k]

/-- Hence at `X = 0` (`q = 1`) the probe's single-strand test has period three: it reads `2`
exactly when `3 ∣ k` and `−1` otherwise. -/
theorem probeCheb_period_three_at_q_one (k : ℕ) : probeCheb (0 : R) (k + 3) = probeCheb (0 : R) k := by
  have h := cheb_period_three_at_one (R := R) k
  rw [probeCheb_eq_cheb, probeCheb_eq_cheb, add_zero]
  exact h

end QOU.MassTheory.ReadingThreeChebyshev
