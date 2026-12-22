import QOU.Transcendental.MathlibExt.HadamardFactorization.NormOneSubWeierstrassFactorLe
import QOU.Transcendental.MathlibExt.HadamardFactorization

/-!
# `HadamardFactorization`, step 6 of 11: `multipliable_canonicalProduct`

Split from `QOU.Transcendental.MathlibExt.HadamardFactorization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 multipliable_canonicalProduct
-/

namespace HadamardFactorization

open scoped BigOperators

/-- **Canonical product convergence** (PI-3). If `∑ₙ ‖aₙ‖^{-(p+1)} < ∞` (i.e.
    genus `≤ p`), the canonical product `∏ₙ Eₚ(z/aₙ)` converges (is multipliable)
    for every `z`. Follows from `norm_one_sub_weierstrassFactor_le` plus the
    log-summability criterion for infinite products. -/
theorem multipliable_canonicalProduct {a : ℕ → ℂ} (p : ℕ)
    (ha : ∀ n, a n ≠ 0) (hsum : Summable (fun n => 1 / ‖a n‖ ^ (p + 1)))
    (z : ℂ) : Multipliable (fun n => weierstrassFactor p (z / a n)) := by
  -- Ref: [leitner2026] Ahlfors §5.3, Theorem 5; Conway XI.§2, Theorem 2.4.
  -- PROVED 2026-08-08. The estimate does the work, but note where the `‖z‖ ≤ 1`
  -- hypothesis is discharged: it is NOT true for every `n`, only eventually.
  -- Summability forces `1/‖aₙ‖^{p+1} → 0`, hence `‖aₙ‖ → ∞`, hence `‖z/aₙ‖ ≤ 1`
  -- off a finite set — and `Summable.of_norm_bounded_eventually_nat` only needs
  -- the bound eventually, so no finite-set surgery is required.
  have hpos : ∀ n, (0 : ℝ) < ‖a n‖ := fun n => norm_pos_iff.mpr (ha n)
  -- Comparing against `1/(‖z‖^{p+1} + 1)` rather than `1/‖z‖^{p+1}` keeps the
  -- constant positive at `z = 0`, avoiding a case split.
  have hc : (0 : ℝ) < 1 / (‖z‖ ^ (p + 1) + 1) := by positivity
  have hev : ∀ᶠ n in Filter.atTop,
      ‖weierstrassFactor p (z / a n) - 1‖ ≤ ‖z‖ ^ (p + 1) * (1 / ‖a n‖ ^ (p + 1)) := by
    filter_upwards [hsum.tendsto_atTop_zero.eventually_lt_const hc] with n hn
    have hA : (0 : ℝ) < ‖a n‖ ^ (p + 1) := pow_pos (hpos n) _
    have hB : (0 : ℝ) < ‖z‖ ^ (p + 1) + 1 := by positivity
    have hbig : ‖z‖ ^ (p + 1) + 1 < ‖a n‖ ^ (p + 1) := lt_of_one_div_lt_one_div hA hn
    have hzn : ‖z / a n‖ ≤ 1 := by
      rw [norm_div, div_le_one (hpos n)]
      have hlt : ‖z‖ ^ (p + 1) < ‖a n‖ ^ (p + 1) := by linarith
      exact le_of_lt (lt_of_pow_lt_pow_left₀ _ (norm_nonneg _) hlt)
    rw [norm_sub_rev]
    calc ‖1 - weierstrassFactor p (z / a n)‖ ≤ ‖z / a n‖ ^ (p + 1) :=
          norm_one_sub_weierstrassFactor_le p hzn
      _ = ‖z‖ ^ (p + 1) * (1 / ‖a n‖ ^ (p + 1)) := by rw [norm_div, div_pow]; ring
  have key : Summable (fun n => weierstrassFactor p (z / a n) - 1) :=
    Summable.of_norm_bounded_eventually_nat (hsum.mul_left _) hev
  simpa using Complex.multipliable_one_add_of_summable key

end HadamardFactorization
