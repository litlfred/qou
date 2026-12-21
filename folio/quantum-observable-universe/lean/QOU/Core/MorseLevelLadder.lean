import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Cast
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# QOU.Core.MorseLevelLadder — the Morse ladder as a ring polynomial, and its order

The certified lower bounds for the H₂⁺ rovibrational levels (issue 14736,
`computations/probes/h2plus/certify_c3_lower.py`) compare the Born–Oppenheimer curve with a
Morse potential `c + D (1 − e^{−a(R − Rₑ)})²` lying below it. The Morse levels on the line are
(Morse 1929, cited, not proved here)

    E_k = c + (a² / 2μ) · (2L (k + ½) − (k + ½)²),     D = L² a² / (2μ),

so with `ℓ = 2L` and the odd number `m = 2k + 1`,

    4 (E_k − c) = (a² / 2μ) · ε_k,      ε_k = m (2ℓ − m).

The certificate uses only the ladder `ε` and its order. Both are stated here over a
commutative ring (ordered where signs are needed), with no fraction: the ½ is cleared
into `m` and `ℓ`.

## Results (no axiom, no `sorry`)

* `eps_succ_sub` — `ε_{k+1} − ε_k = 4 (ℓ − 2k − 2)`.
* `eps_lt_succ` — the ladder rises while `2k + 2 < ℓ` (the bound-state range `k + 1 < L`).
* `eps_strictMonoOn` — hence `ε_j < ε_k` for `j < k` with `2k < ℓ`.
-/

namespace QOU.Core.MorseLevelLadder

variable {R : Type*} [CommRing R]

/-- The Morse ladder `ε_k = (2k + 1)(2ℓ − (2k + 1))`, with `ℓ = 2L`. -/
def eps (ℓ : R) (k : ℕ) : R := (2 * (k : R) + 1) * (2 * ℓ - (2 * (k : R) + 1))

theorem eps_succ_sub (ℓ : R) (k : ℕ) : eps ℓ (k + 1) - eps ℓ k = 4 * (ℓ - 2 * (k : R) - 2) := by
  simp only [eps]; push_cast; ring

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem eps_lt_succ {ℓ : R} {k : ℕ} (hk : 2 * (k : R) + 2 < ℓ) : eps ℓ k < eps ℓ (k + 1) := by
  have := eps_succ_sub ℓ k
  linarith

theorem eps_strictMonoOn {ℓ : R} {j k : ℕ} (hjk : j < k) (hk : 2 * (k : R) < ℓ) :
    eps ℓ j < eps ℓ k := by
  induction k with
  | zero => exact absurd hjk (Nat.not_lt_zero _)
  | succ n ih =>
    have hn : 2 * (n : R) + 2 < ℓ := by push_cast at hk; linarith
    rcases Nat.lt_succ_iff_lt_or_eq.mp hjk with h | h
    · exact (ih h (by linarith)).trans (eps_lt_succ hn)
    · subst h; exact eps_lt_succ hn

end QOU.Core.MorseLevelLadder
