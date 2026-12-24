import QOU.Transcendental.FluidDynamics.levi_pair_channel_branch_b.ExistsLargeRpow

/-!
# `levi_pair_channel_branch_b`, step 2 of 3: `linear_seq_forces_beta_one`

Split from `QOU.Transcendental.FluidDynamics.levi_pair_channel_branch_b` so that each module carries one archimedean step
(issue #12834). The file's overview is in `levi_pair_channel_branch_b.lean`.

Archimedean step: T3 linear_seq_forces_beta_one
-/

namespace QOU.FluidDynamics
open Real

/-- **A linearly growing sequence has exponent `1`.**

    The dual of `bounded_seq_forces_beta_zero`.  If `a_κ ≥ A·κ` eventually
    with `A > 0`, then no exponent below `1` can be an upper exponent:
    `beta_upper` at `ε = (1 - β)/2` would give `A·κ ≤ κ^s` with
    `s = (1+β)/2 < 1`, i.e. `A·κ^(1-s) ≤ 1` — but `κ^(1-s)` is unbounded.
    No fit and no precision claim enters.  (Its former reading as "branch B
    for the pair channel" is withdrawn; file docstring.) -/
-- Ref: [leitner2026] fluid-dynamics/hyperbolic-overlap-saturation (the lock)
theorem linear_seq_forces_beta_one (T : GrowthExponent)
    (A : ℝ) (hA : 0 < A) (N₀ : ℕ)
    (hlin : ∀ κ : ℕ, N₀ ≤ κ → A * κ ≤ T.seq κ) :
    T.beta = 1 := by
  by_contra hne
  have hlt : T.beta < 1 := lt_of_le_of_ne T.beta_mem.2 hne
  set s : ℝ := (1 + T.beta) / 2 with hs
  have hs_lt_one : s < 1 := by rw [hs]; linarith
  have hε : 0 < s - T.beta := by rw [hs]; linarith
  obtain ⟨N, hN⟩ := T.beta_upper (s - T.beta) hε
  have hsum : T.beta + (s - T.beta) = s := by ring
  -- pick an index past both thresholds at which `n^(1-s)` already exceeds `1/A`
  have hinvA : (0 : ℝ) ≤ 1 / A := by positivity
  obtain ⟨n, hnM, hbig⟩ :=
    exists_large_rpow (1 / A) hinvA (1 - s) (by linarith) (max N N₀)
  have hnN : N ≤ n := le_trans (le_max_left _ _) hnM
  have hnN₀ : N₀ ≤ n := le_trans (le_max_right _ _) hnM
  have hn0 : (0 : ℝ) < (n : ℝ) := by
    by_contra h
    push_neg at h
    have : (n : ℝ) = 0 := le_antisymm h (Nat.cast_nonneg n)
    rw [this] at hbig
    rw [Real.zero_rpow (by linarith)] at hbig
    linarith
  -- the upper exponent, at this index
  have hub : T.seq n ≤ (n : ℝ) ^ s := by
    have := hN n hnN
    rwa [hsum] at this
  have hub : A * (n : ℝ) ≤ (n : ℝ) ^ s := le_trans (hlin n hnN₀) hub
  -- split `n = n^s · n^(1-s)` and cancel `n^s > 0`
  have hsplit : (n : ℝ) ^ s * (n : ℝ) ^ (1 - s) = (n : ℝ) := by
    rw [← Real.rpow_add hn0, show s + (1 - s) = 1 by ring, Real.rpow_one]
  have hps : (0 : ℝ) < (n : ℝ) ^ s := Real.rpow_pos_of_pos hn0 s
  have hcancel : A * (n : ℝ) ^ (1 - s) ≤ 1 := by
    have h2 : (n : ℝ) ^ s * (A * (n : ℝ) ^ (1 - s)) ≤ (n : ℝ) ^ s * 1 := by
      rw [mul_one]
      calc (n : ℝ) ^ s * (A * (n : ℝ) ^ (1 - s))
          = A * ((n : ℝ) ^ s * (n : ℝ) ^ (1 - s)) := by ring
        _ = A * (n : ℝ) := by rw [hsplit]
        _ ≤ (n : ℝ) ^ s := hub
    exact le_of_mul_le_mul_left h2 hps
  -- but the index was chosen so that `n^(1-s) > 1/A`
  have : 1 < A * (n : ℝ) ^ (1 - s) := by
    rw [mul_comm]; exact (div_lt_iff₀ hA).mp hbig
  linarith

end QOU.FluidDynamics
