import QOU.Transcendental.FluidDynamics.levi_pair_channel_branch_b.LinearSeqForcesBetaOne

/-!
# QOU.Transcendental.FluidDynamics.levi_pair_channel_branch_b — linear growth forces exponent `1` (re-scoped)

## 🛑 Re-scoped 2026-10-13 — no Levi condition number, no branch verdict

Owner ruling Q1 (2026-10-13) re-scoped the Levi chain onto `Θ = f·ξ♭` on the
3D flow domain (`prop:core-levi-form`). The Levi datum is the single scalar
`ξ·curl ξ`; the Levi condition number `C_L`, its growth exponent `β` and regime
(C) are withdrawn as undefined, branch (A) is withdrawn, and branch (B) is an
open conjecture on the Levi scalar (`conj:levi-degeneracy`,
`LeviDegeneracyQ1.LeviDegeneracy`).

This file used to read the anti-parallel-pair lock as "the Levi condition
number grows linearly, hence `β = 1`, hence branch (B) fires for the pair
channel". Under the ruling:

* **Kept (re-scoped to a fluid-shape quantity):** `linear_seq_forces_beta_one`
  (formerly `linear_condNumber_forces_beta_one`, deprecated alias kept) — a
  positive sequence eventually bounded below by `A·κ` has growth exponent `1`.
  Its corpus application is the **inverse squared Townsend core aspect ratio**
  `1/κ²_lock = Γ/(π ν_q)` along the ladder `ν_q = (q-1)/(2q)`, which is
  exactly linear in `1/ε` (`ε := q - 1`): `1/κ²_lock = (2Γ/π)(1+ε)/ε`. That is
  a statement about core shape (`rem:hyperbolic-overlap-saturation`,
  `rem:townsend-biot-savart-strain`), conditional on the lock formula, which is
  a phenomenological model input and is not derived. The fitted `0.9963` in
  `qns-levi-lock-scaling-probe.witness.json` is a finite-window artefact
  (`qns_levi_lock_beta_exact_probe.py`, 50 dps: secant exponent `0.96293` over
  `[10⁻¹,10⁻²]`, `1.0` over `[10⁻¹⁹,10⁻²⁰]`); that record stands as a
  statement about the aspect ratio.
* **Withdrawn:** `linear_condNumber_degenerate` ("branch B fires"). It consumed
  the `branchB` field of the former carrier, which is removed
  (`levi_growth_trichotomy.lean`). A straight anti-parallel pair has Levi scalar
  `0` for every core shape, so the aspect-ratio exponent carries no Levi
  verdict.
* `linearTrichotomy` becomes `linearGrowthExponent` (witness that the linear
  case is realised, so the theorem is not about an empty class).

## Base ring (§7c)
Archimedean: `β` is a `limsup` of real log-ratios and `Real.rpow` is the
statement. `ℝ` is correct.

## References
- [leitner2026] fluid-dynamics/levi-degeneracy-conjecture (`conj:levi-degeneracy`),
  hyperbolic-overlap-saturation (the lock `κ² = πν/Γ`), townsend-biot-savart-strain

The earlier steps of this file are a chain of modules under `levi_pair_channel_branch_b/`, one
archimedean step each (issue #12834).

Archimedean step: T3 eventually_lt_rpow
-/

namespace QOU.FluidDynamics
open Real

@[deprecated linear_seq_forces_beta_one (since := "2026-10-13")]
alias linear_condNumber_forces_beta_one := linear_seq_forces_beta_one

/-- **Eventually** `c < κ^e`, in the "for all large κ" form `beta_upper`
    needs — `exists_large_rpow` gives one index, monotonicity of `x ↦ x^e`
    in the base extends it. -/
theorem eventually_lt_rpow (c : ℝ) (hc : 0 ≤ c) (e : ℝ) (he : 0 < e) :
    ∃ N : ℕ, 1 ≤ N ∧ ∀ κ : ℕ, N ≤ κ → c < (κ : ℝ) ^ e := by
  obtain ⟨N, hN1, hNc⟩ := exists_large_rpow c hc e he 1
  refine ⟨N, hN1, fun κ hκ => ?_⟩
  have hle : (N : ℝ) ≤ (κ : ℝ) := by exact_mod_cast hκ
  exact lt_of_lt_of_le hNc (Real.rpow_le_rpow (Nat.cast_nonneg N) hle he.le)

/-! ### The linear case is realizable

Without this the theorem above could be about an empty class.  The witness
is `C_L(κ) = A·(κ+1)` — linear, and positive at every index including `κ = 0`,
which `A·κ` is not. -/

/-- A `GrowthExponent` with linearly growing sequence and `β = 1`.  `beta_upper` and `beta_lower` are the two halves of the
    limsup; both reduce to the rpow-growth lemmas after splitting
    `κ^(1±ε) = κ · κ^(±ε)`. -/
noncomputable def linearGrowthExponent (A : ℝ) (hA : 0 < A) :
    GrowthExponent where
  seq := fun κ => A * ((κ : ℝ) + 1)
  seq_pos := fun κ => by positivity
  beta := 1
  beta_mem := ⟨zero_le_one, le_refl 1⟩
  beta_upper := by
    intro ε hε
    obtain ⟨N, hN1, hNb⟩ := eventually_lt_rpow (2 * A) (by positivity) ε hε
    refine ⟨N, fun κ hκ => ?_⟩
    have hκ1 : 1 ≤ (κ : ℝ) := by exact_mod_cast le_trans hN1 hκ
    have hκ0 : (0 : ℝ) < (κ : ℝ) := by linarith
    have hsplit : (κ : ℝ) ^ (1 + ε) = (κ : ℝ) * (κ : ℝ) ^ ε := by
      rw [Real.rpow_add hκ0, Real.rpow_one]
    rw [hsplit]
    have hgrow : 2 * A < (κ : ℝ) ^ ε := hNb κ hκ
    calc A * ((κ : ℝ) + 1) ≤ A * (2 * (κ : ℝ)) := by nlinarith
      _ = (κ : ℝ) * (2 * A) := by ring
      _ ≤ (κ : ℝ) * (κ : ℝ) ^ ε := by nlinarith
  beta_lower := by
    intro ε hε N
    obtain ⟨κ, hκN, hbig⟩ :=
      exists_large_rpow (1 / A) (by positivity) ε hε (max N 1)
    refine ⟨κ, le_trans (le_max_left _ _) hκN, ?_⟩
    have hκ1 : 1 ≤ (κ : ℝ) := by
      exact_mod_cast le_trans (le_max_right _ _) hκN
    have hκ0 : (0 : ℝ) < (κ : ℝ) := by linarith
    have hsplit : (κ : ℝ) ^ (1 - ε) * (κ : ℝ) ^ ε = (κ : ℝ) := by
      rw [← Real.rpow_add hκ0, show 1 - ε + ε = 1 by ring, Real.rpow_one]
    have hpe : (0 : ℝ) < (κ : ℝ) ^ ε := Real.rpow_pos_of_pos hκ0 ε
    have hinv : 1 < A * (κ : ℝ) ^ ε := by
      rw [mul_comm]; exact (div_lt_iff₀ hA).mp hbig
    -- `κ^(1-ε) = κ / κ^ε ≤ A·κ ≤ A·(κ+1)`
    have hstep : (κ : ℝ) ^ (1 - ε) * (κ : ℝ) ^ ε ≤ (A * ((κ : ℝ) + 1)) * (κ : ℝ) ^ ε := by
      rw [hsplit]
      nlinarith
    exact le_of_mul_le_mul_right hstep hpe

/-- The witness has exponent `1`, consistently with
    `linear_seq_forces_beta_one`. -/
example (A : ℝ) (hA : 0 < A) : (linearGrowthExponent A hA).beta = 1 :=
  linear_seq_forces_beta_one (linearGrowthExponent A hA) A hA 0
    (fun κ _ => by simp only [linearGrowthExponent]; nlinarith)

end QOU.FluidDynamics
