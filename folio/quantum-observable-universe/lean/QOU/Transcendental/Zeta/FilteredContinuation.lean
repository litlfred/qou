import QOU.Transcendental.Zeta.ContinuationBoundary
import QOU.Transcendental.Zeta.ContinuationBoundary.HasseImConvergesTo
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Topology.Algebra.Polynomial

/-!
# Filtered continuation domains for `Γ` and `ζ`

A *filtered continuation* of `f : ℂ → ℂ` is an increasing chain of open domains
`D 0 ⊆ D 1 ⊆ ⋯` with, at each level `k`, two functions `P k`, `G k` holomorphic on `D k` and the
fraction-free identity `P k s · f s = G k s` on `D k`. Level `k` is a representation of `f` that
is valid on `D k` by itself: no continuation is used to state it. The filtration exhausts the
domain of continuation when `⋃ k, D k` is that domain.

Two instances, with the same shape: half-planes stepping left by one per level, and a step rule
that is a divided-power / finite-difference identity.

* **`Γ⁻¹`** (`gammaInvFiltration`). `D k = {Re s > −k}`, `P k s = Γ(s + k)` (the Euler integral,
  since `Re(s + k) > 0`), `G k s = (s)_k` (Mathlib's `ascPochhammer`). The identity is
  `Γ(s+k) · Γ(s)⁻¹ = (s)_k`, which holds at the poles of `Γ` too. `⋃ k, D k = ℂ`.
* **`ζ`** (`zetaFiltration`). `D k = {Re s > 1 − k} \ {1}`, `P k s = 1 − 2^(1−s)`,
  `G k s` = the Hasse–Sondow series `ContinuationBoundary.hasse` (a located cut,
  `hasse_re_convergesTo`). On `D k` the series is the first `k` Newton differences plus
  `2^(−k)` times an *absolutely* convergent alternating series
  (`HasseConvergence.hasSum_hasse_tail`, Sondow's bound): `filtered_continuation` states that
  absolute convergence, and that both filtrations exhaust their domains. `⋃ k, D k = ℂ \ {1}`.

Literature: Hasse (1930); Sondow, Proc. AMS 120 (1994); Euler (Γ as Pochhammer quotient).

Archimedean step: T1 QOU.Transcendental.Zeta.FilteredContinuation.filtered_continuation

No `[Coev E]`, no `axiom`, no `sorry`, no empirical value.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Zeta.FilteredContinuation

open Complex Polynomial Set QOU.Transcendental.Zeta.HasseConvergence

/-- A filtered continuation of `f`: increasing open domains, and on each a fraction-free
representation `P k · f = G k` with `P k`, `G k` holomorphic there. -/
structure Filtration (f : ℂ → ℂ) where
  /-- The level-`k` domain. -/
  D : ℕ → Set ℂ
  mono : Monotone D
  isOpen : ∀ k, IsOpen (D k)
  /-- The multiplier at level `k`. -/
  P : ℕ → ℂ → ℂ
  /-- The level-`k` representation. -/
  G : ℕ → ℂ → ℂ
  holoP : ∀ k, DifferentiableOn ℂ (P k) (D k)
  holoG : ∀ k, DifferentiableOn ℂ (G k) (D k)
  eq : ∀ k, ∀ s ∈ D k, P k s * f s = G k s

/-- **The filtration of `Γ⁻¹`**: `D k = {Re s > −k}`, `Γ(s+k) · Γ(s)⁻¹ = (s)_k`. -/
noncomputable def gammaInvFiltration : Filtration (fun s => (Gamma s)⁻¹) where
  D k := {s : ℂ | -(k : ℝ) < s.re}
  mono a b hab s hs := by
    simp only [mem_setOf_eq] at hs ⊢
    have : (a : ℝ) ≤ b := by exact_mod_cast hab
    linarith
  isOpen k := isOpen_lt continuous_const Complex.continuous_re
  P k s := Gamma (s + k)
  G k s := (ascPochhammer ℂ k).eval s
  holoP k := by
    intro s hs
    have hg : DifferentiableAt ℂ Gamma (s + k) := by
      apply Complex.differentiableAt_Gamma
      intro m hm
      have := congrArg Complex.re hm
      simp only [mem_setOf_eq] at hs
      simp at this
      have : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      linarith
    exact (hg.comp s (differentiableAt_id.add_const (k : ℂ))).differentiableWithinAt
  holoG k := (ascPochhammer ℂ k).differentiable.differentiableOn
  eq k s hs := by
    simp only [mem_setOf_eq] at hs
    have hpos : 0 < (s + k).re := by simp; linarith
    -- `(s)_k · Γ(s+k)⁻¹ = Γ(s)⁻¹` at every `s`
    have key : ∀ (s : ℂ) (n : ℕ),
        (ascPochhammer ℂ n).eval s * (Gamma (s + n))⁻¹ = (Gamma s)⁻¹ := by
      intro s n
      induction n with
      | zero => simp
      | succ n ih =>
        rw [ascPochhammer_succ_eval, Nat.cast_succ, ← add_assoc]
        by_cases h : s + n = 0
        · have hs : s = -(n : ℂ) := by linear_combination h
          rw [h, mul_zero, zero_mul, hs, Gamma_neg_nat_eq_zero, inv_zero]
        · rw [Gamma_add_one _ h, mul_inv, ← mul_assoc, mul_assoc _ (s + n),
            mul_inv_cancel₀ h, mul_one, ih]
    have hne := Gamma_ne_zero_of_re_pos hpos
    rw [← key s k, mul_comm (eval s _), ← mul_assoc, mul_inv_cancel₀ hne, one_mul]

/-- **The filtration of `ζ`**: `D k = {Re s > 1 − k} \ {1}`,
`(1 − 2^(1−s)) ζ(s) = Σ_n 2^(−n−1) Δ_n(s)`. -/
noncomputable def zetaFiltration : Filtration riemannZeta where
  D k := {s : ℂ | 1 - (k : ℝ) < s.re} \ {1}
  mono a b hab s hs := by
    refine ⟨?_, hs.2⟩
    have h1 := hs.1
    simp only [mem_setOf_eq] at h1 ⊢
    have : (a : ℝ) ≤ b := by exact_mod_cast hab
    linarith
  isOpen k := (isOpen_lt continuous_const Complex.continuous_re).sdiff isClosed_singleton
  P _ s := 1 - 2 ^ (1 - s)
  G _ s := QOU.Transcendental.Zeta.ContinuationBoundary.hasse s
  holoP _ := by
    intro s _
    refine (DifferentiableAt.sub (differentiableAt_const _) ?_).differentiableWithinAt
    exact DifferentiableAt.const_cpow ((differentiableAt_const _).sub differentiableAt_id)
      (Or.inl two_ne_zero)
  holoG _ := differentiable_hasse.differentiableOn
  eq _ s hs := (hasseZetaIdentity s hs.2).tsum_eq.symm
  -- `hasse` is the series itself, located by the rate of `ContinuationBoundary.hasse_re_convergesTo`

/-- **The two filtrations exhaust, and each level of `ζ` is proper.** `⋃ k, D k = ℂ` for `Γ⁻¹`
and `= ℂ \ {1}` for `ζ`. On the `ζ` domain `D k`, the level-`k` tail is absolutely summable,
`Σ_i ‖Δ_k (l ↦ (i+1+l)^(−s))‖ < ∞` (Sondow's bound), and the Hasse tail from `k` on is its
alternating sum. -/
theorem filtered_continuation :
    (⋃ k, gammaInvFiltration.D k) = univ ∧
    (⋃ k, zetaFiltration.D k) = {1}ᶜ ∧
    ∀ (k : ℕ) (s : ℂ), s ∈ zetaFiltration.D k →
      Summable (fun i : ℕ => ‖tailTerm k s i‖) ∧
      HasSum (fun j : ℕ => (1 / 2 : ℂ) ^ (j + 1) * delta (j + k) s)
        (∑' i, (-1 : ℂ) ^ i * tailTerm k s i) := by
  refine ⟨?_, ?_, fun k s hs => ?_⟩
  · refine eq_univ_of_forall fun s => mem_iUnion.2 ?_
    obtain ⟨k, hk⟩ := exists_nat_gt (-s.re)
    exact ⟨k, by simp only [gammaInvFiltration, mem_setOf_eq]; linarith⟩
  · ext s
    simp only [mem_iUnion, zetaFiltration, mem_diff, mem_setOf_eq, mem_singleton_iff,
      mem_compl_iff]
    constructor
    · rintro ⟨_, _, h⟩; exact h
    · intro h
      obtain ⟨k, hk⟩ := exists_nat_gt (1 - s.re)
      exact ⟨k, by linarith, h⟩
  have hk : 1 < s.re + k := by
    have := hs.1
    simp only [mem_setOf_eq] at this
    linarith
  refine ⟨?_, hasSum_hasse_tail k hk⟩
  have hp : Summable fun i : ℕ => ((i : ℝ) + 1) ^ (-(s.re + k)) :=
    ((Real.summable_one_div_nat_add_rpow 1 (s.re + k)).2 hk).congr fun i => by
      rw [abs_of_pos (by positivity), Real.rpow_neg (by positivity), one_div]
  exact (hp.mul_left _).of_nonneg_of_le (fun _ => norm_nonneg _)
    (norm_tailTerm_le k (by linarith))

end QOU.Transcendental.Zeta.FilteredContinuation
