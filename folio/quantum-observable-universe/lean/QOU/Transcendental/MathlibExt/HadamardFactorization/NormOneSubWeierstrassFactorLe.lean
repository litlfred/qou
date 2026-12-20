import QOU.Transcendental.MathlibExt.HadamardFactorization.DifferentiableWeierstrassFactor
import QOU.Transcendental.MathlibExt.HadamardFactorization

/-!
# `HadamardFactorization`, step 5 of 11: `norm_one_sub_weierstrassFactor_le`

Split from `QOU.Transcendental.MathlibExt.HadamardFactorization` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_one_sub_weierstrassFactor_le
-/

namespace HadamardFactorization

open scoped BigOperators

/-- **Weierstrass estimate** (convergence-critical, PI-2). For `‖z‖ ≤ 1`,
    `‖1 - Eₚ(z)‖ ≤ ‖z‖^{p+1}`. This is the bound that makes the canonical
    product converge.

    PROVED (2026-08-07), sorry-free, in `WeierstrassFactorEstimate`.

    Not by the textbook route. Ahlfors/Conway argue from the nonneg-coefficient
    power series `Eₚ(z) = 1 - ∑_{k>p} a_k z^k`, which needs real power-series
    machinery. The proof used instead runs through the derivative identity
    `Eₚ'(z) = -z^p·exp(Sₚ(z))` — the telescoping `(1-z)∑_{k<p} z^k = 1 - z^p`
    kills the `-1` — giving `1 - Eₚ(z) = ∫₀¹ z^{p+1} t^p exp(Sₚ(tz)) dt`. The
    constant is exactly `1` because that integral's real total mass is
    `1 - Eₚ(1) = 1` on the nose; the crude bound `exp(H_p)/(p+1)` exceeds `1`
    for every `p ≥ 1` and would not suffice. -/
theorem norm_one_sub_weierstrassFactor_le (p : ℕ) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ‖1 - weierstrassFactor p z‖ ≤ ‖z‖ ^ (p + 1) := by
  -- Ref: [leitner2026] Ahlfors §5.3, Lemma; Conway XI.§2, Lemma 2.6.
  have hdef : weierstrassFactor p z
      = WeierstrassFactorEstimate.weierstrassFactor p z := rfl
  rw [hdef]
  exact WeierstrassFactorEstimate.norm_one_sub_weierstrassFactor_le p hz

end HadamardFactorization
