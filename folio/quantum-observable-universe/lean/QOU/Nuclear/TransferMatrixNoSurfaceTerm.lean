import QOU.Observations.QCltMarkovCumulantSlopeSharp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# QOU.Nuclear.TransferMatrixNoSurfaceTerm — algebraic affinity & second-difference obstruction

Route E of the nucleus A ≥ 5 portfolio (`docs/audits/2026-11-29-nucleus-routes-formalised.md`),
pure `[CommRing R]` and `[Field K]` affinity theorems (`0` `ℝ` imports):

1. `affine_seq_second_diff_eq_zero`: over **any** `[CommRing R]`, an eventually affine sequence
   `u_n = n·f + g` (`n ≥ N`) has vanishing second difference `u_{n+2} − 2 u_{n+1} + u_n = 0`.
2. `affine_seq_no_nonaffine_term`: over any `[CommRing R] [IsDomain R]`, if `u_n = n·f + g = n·a − b·ψ_n + c`
   for `n ∈ {N, N+1, N+2}` and `ψ_{N+2} − 2 ψ_{N+1} + ψ_N ≠ 0`, then `b = 0` and `a = f`.
3. `cumulantSum_affine` & `cumulantSum_second_diff_eq_zero`: over any `[Field K]`, every finite
   weighted Markov-tower cumulant sum `∑_{r ≤ R} w_r κ_r(S_n)` is affine in `n` from `n + 1 ≥ R/2`
   onward, hence has identically vanishing second difference.

(The `ℝ` `Filter.Tendsto` / `Real.log` / `A^{2/3}` wrappers `spectral_ratio_tendsto`,
`log_spectral_sum_sub_tendsto`, `no_surface_term`, `spectral_no_surface_term`, and
`cumulantSum_no_surface_term` live in `QOU.Transcendental.Nuclear.TransferMatrixNoSurfaceTermReal`.)
-/

namespace QOU.Nuclear.TransferMatrixNoSurfaceTerm

open Finset

/-! ## 1. `[CommRing R]` second-difference obstruction to non-affine terms -/

/-- Over any `[CommRing R]`, a sequence `u_n = n·f + g` (`n ≥ N`) has zero second difference. -/
theorem affine_seq_second_diff_eq_zero {R : Type*} [CommRing R] (u : ℕ → R) (f g : R) (N : ℕ)
    (h : ∀ n : ℕ, N ≤ n → u n = (n : R) * f + g) {n : ℕ} (hn : N ≤ n) :
    u (n + 2) - 2 * u (n + 1) + u n = 0 := by
  rw [h (n + 2) (by omega), h (n + 1) (by omega), h n hn]
  push_cast
  ring

/-- Over any integral domain `R`, if `n·f + g = n·a − b·ψ_n + c` on three consecutive indices
`N, N+1, N+2` and `ψ` has non-zero second difference there, then `b = 0` and `a = f`. -/
theorem affine_seq_no_nonaffine_term {R : Type*} [CommRing R] [IsDomain R]
    (f g a b c : R) (ψ : ℕ → R) (N : ℕ)
    (h0 : (N : R) * f + g = (N : R) * a - b * ψ N + c)
    (h1 : ((N + 1 : ℕ) : R) * f + g = ((N + 1 : ℕ) : R) * a - b * ψ (N + 1) + c)
    (h2 : ((N + 2 : ℕ) : R) * f + g = ((N + 2 : ℕ) : R) * a - b * ψ (N + 2) + c)
    (hψ : ψ (N + 2) - 2 * ψ (N + 1) + ψ N ≠ 0) :
    b = 0 ∧ a = f := by
  push_cast at h1 h2
  have hdiff2 : b * (ψ (N + 2) - 2 * ψ (N + 1) + ψ N) = 0 := by
    linear_combination h2 - 2 * h1 + h0
  have hb : b = 0 := (mul_eq_zero.mp hdiff2).resolve_right hψ
  refine ⟨hb, ?_⟩
  rw [hb, zero_mul, sub_zero] at h0 h1
  linear_combination h0 - h1

/-! ## 2. The `[CommRing K]` q-CLT cumulant affinity -/

section QClt

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Observations.QCltMarkovCumulantsAllOrders QOU.Observations.QCltMarkovCumulantSlopeSharp

variable {K : Type*} [CommRing K] {δ ε : K} (T : MarkovTower δ ε)

/-- **Every finite weighted cumulant sum is affine in `n`** for `n + 1 ≥ R/2`. -/
theorem cumulantSum_affine (R : ℕ) (w : ℕ → K) :
    ∃ f g : K, ∀ n : ℕ, R / 2 ≤ n + 1 →
      ∑ r ∈ range (R + 1), w r * kap (mom T n) r = n * f + g := by
  induction R with
  | zero =>
    obtain ⟨c, d, h⟩ := kap_affine_sharp T 0
    exact ⟨w 0 * c, w 0 * d, fun n _ => by
      rw [Finset.sum_range_one, h n (by omega)]; ring⟩
  | succ R ih =>
    obtain ⟨f, g, hfg⟩ := ih
    obtain ⟨c, d, h⟩ := kap_affine_sharp T (R + 1)
    refine ⟨f + w (R + 1) * c, g + w (R + 1) * d, fun n hn => ?_⟩
    rw [Finset.sum_range_succ, hfg n (by omega), h n (by omega)]
    ring

/-- **Every finite weighted cumulant sum has zero second difference** for `n + 1 ≥ R/2`. -/
theorem cumulantSum_second_diff_eq_zero (R : ℕ) (w : ℕ → K) {n : ℕ} (hn : R / 2 ≤ n + 1) :
    (∑ r ∈ range (R + 1), w r * kap (mom T (n + 2)) r) -
      2 * (∑ r ∈ range (R + 1), w r * kap (mom T (n + 1)) r) +
      (∑ r ∈ range (R + 1), w r * kap (mom T n) r) = 0 := by
  obtain ⟨f, g, hfg⟩ := cumulantSum_affine T R w
  rw [hfg (n + 2) (by omega), hfg (n + 1) (by omega), hfg n hn]
  push_cast
  ring

end QClt

end QOU.Nuclear.TransferMatrixNoSurfaceTerm
