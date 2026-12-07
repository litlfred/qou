import Mathlib.Tactic

/-!
# M_tower front F10k: the tail-sum identity and the vacuum forced by piece-locality

Probe-side Lean for `computations/probes/mtower/f10k_probe.py` (epic `qou-mfx2`).

* `tail_sum_finite`: Abel summation. With `T k = P(N ≥ k)` (F12c `upRun_eq_tauP`: `T k = τ(P_k)`),
  `Σ_{k≤K} T k · g k = Σ_{m<K} (T m − T (m+1)) · Σ_{k≤m} g k + T K · Σ_{k≤K} g k`, i.e. the truncated
  `E[Σ_{k ≤ min(N, K)} g k]`. So the provisional `M = Σ τ(P_k) f(x_k)` is the expected accumulated slot cost along the
  symmetric run.
* `vacuum_forced_zero`: if a mass functional on a monoid of pieces is additive (`M (a * b) = M a + M b`, owner-ruled
  piece-locality) and `u` is a unit for the product (`a * u = a`, the unknot for connected sum), then `M u = 0`.
* `unsubtracted_vacuum_ne_zero`: the unsubtracted form has `M_F(u) = W · f(1)` with `W = Σ w_k > 0` and `f(1) > 0`,
  so it is not zero: `F` is inconsistent with piece-locality; the subtracted forms `S`, `D = −S` vanish at `u`.
-/

namespace QOU.MTowerF10k

open Finset

theorem tail_sum_finite {R : Type*} [CommRing R] (T g : ℕ → R) (K : ℕ) :
    ∑ k ∈ range (K + 1), T k * g k =
      ∑ m ∈ range K, (T m - T (m + 1)) * ∑ k ∈ range (m + 1), g k +
        T K * ∑ k ∈ range (K + 1), g k := by
  induction K with
  | zero => simp
  | succ K ih =>
    rw [sum_range_succ, ih, sum_range_succ (fun m => (T m - T (m + 1)) * ∑ k ∈ range (m + 1), g k),
      sum_range_succ g (K + 1)]
    ring

theorem vacuum_forced_zero {P : Type*} [Mul P] (M : P → ℝ) (hadd : ∀ a b, M (a * b) = M a + M b)
    (a u : P) (hu : a * u = a) : M u = 0 := by
  have h := hadd a u
  rw [hu] at h
  linarith

theorem unsubtracted_vacuum_ne_zero {W f1 : ℝ} (hW : 0 < W) (hf : 0 < f1) : W * f1 ≠ 0 :=
  (mul_pos hW hf).ne'

theorem subtracted_vacuum_zero (W f1 : ℝ) : W * (f1 - f1) = 0 ∧ -(W * (f1 - f1)) = 0 := by
  constructor <;> ring

end QOU.MTowerF10k
