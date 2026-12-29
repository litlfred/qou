import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# QOU.FluidDynamics.low_mode_block_global

**Large-data global persistence at the fixed low-mode block — and the
precise localization of the millennium difficulty** (epic `qou-a3n3`
remainder; opening brick).

The GP arc (`surreal_enstrophy_finite_modes.lean`) left one gap: data
with `c·Ω₀ > νμ` (large data) past the bootstrap horizon.  This file
proves that **for the fixed finite block the gap closes**, with no
smallness hypothesis, from two structural facts of a Galerkin low-mode
block:

1. **Energy monotonicity** (`E (n+1) ≤ E n`): the quadratic transfer
   term of a truncated Leray system is energy-conserving (it
   redistributes, never creates), so unforced dissipative dynamics can
   only lower the block energy.
2. **Spectral norm equivalence** (`Ω n ≤ kmax²·E n`): on a finite block
   the enstrophy is controlled by the energy through the top wavenumber
   — all norms are equivalent in finite dimension.

Consequences, all sorry-free and **valid for arbitrarily large data**:

- `energy_le_initial` — `E n ≤ E 0` for all `n`.
- `block_global_enstrophy_bound` — `Ω n ≤ kmax²·E 0` for all `n`: the
  block's enstrophy is globally bounded forever.  This is large-data
  global persistence *at the fixed block*.
- `cumulative_enstrophy_bound` — the discrete **Leray energy
  inequality**: with quantitative dissipation
  `E (n+1) ≤ E n − δν·Ω n`, the cumulative enstrophy satisfies
  `δν·∑_{i<n} Ω i ≤ E 0` — enstrophy is not just bounded but
  summable-in-time against the dissipation rate.

**Where the millennium difficulty actually lives (honest
localization).**  Every constant above is uniform in the data but NOT
in the block size: on the q-ladder the top wavenumber of the active
block is `kmax = [m]_{1+ε}` and the damping threshold pushes
`m ~ ε⁻¹`, so the global bound `kmax²·E 0` diverges as `q → 1⁺`.  The
open millennium content is therefore *not* "does the finite block
persist for large data" (it does — this file), but "are the bounds
uniform as the block widens into the classical limit" — equivalently,
whether the energy flux through the receding damping threshold keeps
the low-mode enstrophy bounded independently of `ε`.  That uniformity
question is the honest remainder of epic `qou-a3n3`; nothing in this
file (or the corpus) resolves it.

Hypothesis-carrying discrete style as in the GP bricks (§7c: generic
strictly ordered commutative ring; sequences with step inequalities as explicit
hypotheses — the derivation of those inequalities from a concrete ODE
discretization is the consumer's obligation, not smuggled in here).
-/

namespace QOU.FluidDynamics.LowModeBlock

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

omit [CommRing K] [IsStrictOrderedRing K] in
/-- Monotone energy stays below its initial value. -/
theorem energy_le_initial (E : ℕ → K) (hmono : ∀ n, E (n + 1) ≤ E n) :
    ∀ n, E n ≤ E 0 := by
  intro n
  induction n with
  | zero => exact le_refl _
  | succ m ih => exact le_trans (hmono m) ih

/-- **Large-data global enstrophy bound at the fixed block**: energy
    monotonicity + finite-block norm equivalence give
    `Ω n ≤ kmax²·E 0` for every `n` — no smallness hypothesis on the
    data.  (The bound is uniform in time and in the data scale `E 0`,
    but grows with the block's top wavenumber — see the module
    docstring for the `ε`-non-uniformity localization.) -/
theorem block_global_enstrophy_bound (E Ω : ℕ → K) (kmax2 : K)
    (hk : 0 ≤ kmax2)
    (hmono : ∀ n, E (n + 1) ≤ E n)
    (hspec : ∀ n, Ω n ≤ kmax2 * E n) :
    ∀ n, Ω n ≤ kmax2 * E 0 := by
  intro n
  calc Ω n ≤ kmax2 * E n := hspec n
    _ ≤ kmax2 * E 0 :=
        mul_le_mul_of_nonneg_left (energy_le_initial E hmono n) hk

/-- **The discrete Leray energy inequality**: with quantitative
    dissipation `E (n+1) ≤ E n − δν·Ω n` and nonnegative energy, the
    cumulative enstrophy is bounded by the initial energy:
    `δν·∑_{i<n} Ω i ≤ E 0` for every `n`.  Enstrophy is
    summable-in-time against the dissipation rate — the discrete
    counterpart of the classical Leray a-priori bound, again with no
    smallness hypothesis. -/
theorem cumulative_enstrophy_bound (E Ω : ℕ → K) (δν : K)
    (hdiss : ∀ n, E (n + 1) ≤ E n - δν * Ω n)
    (hEnonneg : ∀ n, 0 ≤ E n) :
    ∀ n, δν * ∑ i ∈ Finset.range n, Ω i ≤ E 0 := by
  have key : ∀ n, E n + δν * ∑ i ∈ Finset.range n, Ω i ≤ E 0 := by
    intro n
    induction n with
    | zero => simp
    | succ m ih =>
        have hstep := hdiss m
        calc E (m + 1) + δν * ∑ i ∈ Finset.range (m + 1), Ω i
            = E (m + 1) + δν * (∑ i ∈ Finset.range m, Ω i + Ω m) := by
              rw [Finset.sum_range_succ]
          _ = E (m + 1) + δν * Ω m + δν * ∑ i ∈ Finset.range m, Ω i := by
              ring
          _ ≤ E m + δν * ∑ i ∈ Finset.range m, Ω i := by linarith
          _ ≤ E 0 := ih
  intro n
  have := key n
  have := hEnonneg n
  linarith

/-- Discrete Gronwall: `Ω_{n+1} ≤ G Ω_n` with `G ≥ 0` gives `Ω_n ≤ Gⁿ Ω_0`. -/
theorem enstrophy_step_bounds_rate (Ω : ℕ → K) {G : K} (hG : 0 ≤ G)
    (hs : ∀ n, Ω (n + 1) ≤ G * Ω n) (n : ℕ) : Ω n ≤ G ^ n * Ω 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc Ω (n + 1) ≤ G * Ω n := hs n
      _ ≤ G * (G ^ n * Ω 0) := mul_le_mul_of_nonneg_left ih hG
      _ = G ^ (n + 1) * Ω 0 := by ring

/-- **Growth bounds for the enstrophy in discrete time**, every item of `prop:enstrophy-step-bounds`,
over an ordered commutative ring: (a) linear growth, (b) quadratic growth up to the time where
`4 N δ c Ω₀ ≤ 1`, (c) quadratic growth against damping, (d) the lower bound for quadratic growth. -/
theorem enstrophy_step_bounds (Ω : ℕ → K) (hnn : ∀ n, 0 ≤ Ω n) :
    (∀ G : K, 0 ≤ G → (∀ n, Ω (n + 1) ≤ G * Ω n) → ∀ n, Ω n ≤ G ^ n * Ω 0) ∧
    ∀ δ c : K, 0 ≤ δ → 0 ≤ c →
      (∀ N : ℕ, (∀ n, Ω (n + 1) ≤ Ω n + δ * c * Ω n ^ 2) → 4 * N * (δ * c) * Ω 0 ≤ 1 →
        ∀ n ≤ N, Ω n ≤ 2 * Ω 0) ∧
      (∀ ν μ : K, (∀ n, Ω (n + 1) ≤ Ω n + δ * (c * Ω n ^ 2 - ν * μ * Ω n)) → c * Ω 0 ≤ ν * μ →
        ∀ n, Ω n ≤ Ω 0) ∧
      ((∀ n, Ω n + δ * c * Ω n ^ 2 ≤ Ω (n + 1)) → ∀ n : ℕ, Ω 0 + n * (δ * c) * Ω 0 ^ 2 ≤ Ω n) := by
  refine ⟨fun G hG hs n => ?_, fun δ c hδ hc => ?_⟩
  · exact enstrophy_step_bounds_rate Ω hG hs n
  have hδc : 0 ≤ δ * c := mul_nonneg hδ hc
  refine ⟨fun N hs hN n hn => ?_, fun ν μ hs h0 n => ?_, fun hs n => ?_⟩
  · have env : ∀ n ≤ N, 4 * n * (δ * c) * Ω 0 ^ 2 ≤ Ω 0 := fun n hn => by
      have h1 : (n : K) ≤ N := by exact_mod_cast hn
      have h2 : 4 * (n : K) * (δ * c) * Ω 0 ≤ 1 := le_trans (by
        have := mul_le_mul_of_nonneg_right h1 (mul_nonneg hδc (hnn 0))
        nlinarith) hN
      calc 4 * (n : K) * (δ * c) * Ω 0 ^ 2 = 4 * n * (δ * c) * Ω 0 * Ω 0 := by ring
        _ ≤ 1 * Ω 0 := mul_le_mul_of_nonneg_right h2 (hnn 0)
        _ = Ω 0 := one_mul _
    have key : ∀ n ≤ N, Ω n ≤ Ω 0 + 4 * n * (δ * c) * Ω 0 ^ 2 := by
      intro n
      induction n with
      | zero => intro _; simp
      | succ n ih =>
        intro h
        have hn' := Nat.le_of_succ_le h
        have h1 := ih hn'
        have h2 : Ω n ≤ 2 * Ω 0 := by linarith [env n hn']
        have h3 : Ω n ^ 2 ≤ (2 * Ω 0) ^ 2 := pow_le_pow_left₀ (hnn n) h2 2
        have h4 := mul_le_mul_of_nonneg_left h3 hδc
        push_cast
        linarith [hs n]
    linarith [key n hn, env n hn]
  · induction n with
    | zero => exact le_refl _
    | succ n ih =>
      have h1 : c * Ω n ≤ ν * μ := (mul_le_mul_of_nonneg_left ih hc).trans h0
      have h2 := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h1 (hnn n)) hδ
      linarith [hs n]
  · have mono : ∀ n, Ω 0 ≤ Ω n := fun n => by
      induction n with
      | zero => exact le_refl _
      | succ n ih => linarith [hs n, mul_nonneg hδc (sq_nonneg (Ω n))]
    induction n with
    | zero => simp
    | succ n ih =>
      have h1 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hnn 0) (mono n) 2) hδc
      push_cast
      linarith [hs n]

end QOU.FluidDynamics.LowModeBlock
