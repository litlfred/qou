/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import MathlibExt.SelbergRuelle.EulerFactors

set_option autoImplicit false

/-!
# The Zograf tail over the whole length spectrum: the one archimedean step

`MathlibExt.SelbergRuelle.EulerFactors` proves every finite identity behind the Selberg and
Ruelle zeta functions over a commutative ring, and the truncated one-geodesic tail bound
`SelbergRuelle.geomTail_le : ρ^{2n+1} [K]_{ρ²} ≤ ρ r^{2n} [K]_{r²}` over an ordered ring. What
is left is analytic: let `K → ∞` and sum over the countably many prime geodesics. That is this
file's single theorem.

Archimedean step: T2 `zografTail_le` (the q-integer tower `[K]_{ρ²}` summed at a point with
rate `ρ² ≤ r² < 1`, then summed over a summable length spectrum).

**Human semantic equivalent.** Let `ρ_γ ∈ [0, r]` (`r < 1`) be indexed by the prime closed
geodesics, with `Σ_γ ρ_γ < ∞`. Then for every `n`, the double series
`Σ_γ Σ_{m ≥ 0} ρ_γ^{2(n+m)+1}` converges and is at most `r^{2n}/(1 − r²) · Σ_γ ρ_γ`.

**Why it matters.** In Park's Theorem 5.1 (arXiv:1712.08270) for a cusped hyperbolic
3-manifold, the torsion of `Sym^{2n−1}` differs from `exp((n² − 1/12) 𝕍/π)` by the Zograf
product `G_n = ∏_γ ∏_{m≥n} (1 − q_γ^{m+1/2})`. With `ρ_γ = |q_γ|^{1/2} = e^{−ℓ_γ/2}` the
double series here is `Σ_γ Σ_{m≥n} |q_γ|^{m+1/2}`, the series that dominates `|log G_n|`. So
it decays like `r^{2n} = e^{−ℓ₀ n}` (`ℓ₀` the systole), which is the exponential tail that
`QOU.Transcendental.MassTheory.MuonConditional.ParkTorsionFig8.ParkTorsionAsymptotic` assumes.
The summability `Σ_γ e^{−ℓ_γ/2} < ∞` is a hypothesis here; for a 3-manifold it follows from
the prime geodesic theorem (`#{ℓ_γ ≤ L} ~ e^{2L}/(2L)`) only after a shift of the exponent,
so the statement is used with `ρ_γ = e^{−σ ℓ_γ}` for `σ > 2` where needed. No measured value
enters.
-/

namespace QOU.Transcendental.SelbergRuelle.ZografTail

/-- **(T2) The Zograf tail is exponentially small, uniformly over a summable spectrum.**
For `0 ≤ ρ_γ ≤ r < 1` with `Σ_γ ρ_γ` summable, the double series
`Σ_γ Σ_m ρ_γ^{2(n+m)+1}` is summable in `γ` and at most `r^{2n}/(1 − r²) · Σ_γ ρ_γ`. -/
theorem zografTail_le {ι : Type*} (ρ : ι → ℝ) {r : ℝ} (h0 : ∀ γ, 0 ≤ ρ γ)
    (hr : ∀ γ, ρ γ ≤ r) (hr1 : r < 1) (hs : Summable ρ) (n : ℕ) :
    Summable (fun γ => ∑' m : ℕ, ρ γ ^ (2 * (n + m) + 1)) ∧
      ∑' γ, ∑' m : ℕ, ρ γ ^ (2 * (n + m) + 1) ≤ r ^ (2 * n) / (1 - r ^ 2) * ∑' γ, ρ γ := by
  -- the inner geometric tower, its limit, and the truncated bound in the limit
  have inner : ∀ γ, HasSum (fun m : ℕ => ρ γ ^ (2 * (n + m) + 1))
      (ρ γ ^ (2 * n + 1) * (1 - ρ γ ^ 2)⁻¹) := fun γ => by
    have hρ2 : ρ γ ^ 2 < 1 := by
      have := h0 γ; have := hr γ
      nlinarith
    have hg := (hasSum_geometric_of_lt_one (pow_nonneg (h0 γ) 2) hρ2).mul_left
      (ρ γ ^ (2 * n + 1))
    convert hg using 1
    funext m
    rw [← pow_mul, ← pow_add]
    congr 1
    ring
  -- the truncated bound `SelbergRuelle.geomTail_le` in the limit, one geodesic at a time
  have pt : ∀ γ, ρ γ ^ (2 * n + 1) * (1 - ρ γ ^ 2)⁻¹ ≤ r ^ (2 * n) / (1 - r ^ 2) * ρ γ := by
    intro γ
    have a := h0 γ
    have b := hr γ
    have hr2 : r ^ 2 < 1 := by nlinarith
    have hρr2 : ρ γ ^ 2 ≤ r ^ 2 := by nlinarith
    have hpos : 0 < 1 - r ^ 2 := by linarith
    have hinv : (1 - ρ γ ^ 2)⁻¹ ≤ (1 - r ^ 2)⁻¹ := inv_anti₀ hpos (by linarith)
    have hp : ρ γ ^ (2 * n) ≤ r ^ (2 * n) := pow_le_pow_left₀ a b _
    rw [pow_succ, div_eq_mul_inv]
    calc ρ γ ^ (2 * n) * ρ γ * (1 - ρ γ ^ 2)⁻¹ ≤ r ^ (2 * n) * ρ γ * (1 - r ^ 2)⁻¹ :=
          mul_le_mul (mul_le_mul_of_nonneg_right hp a) hinv
            (inv_nonneg.mpr (by nlinarith)) (mul_nonneg (pow_nonneg (a.trans b) _) a)
      _ = r ^ (2 * n) * (1 - r ^ 2)⁻¹ * ρ γ := by ring
  have nn : ∀ γ, 0 ≤ ρ γ ^ (2 * n + 1) * (1 - ρ γ ^ 2)⁻¹ := fun γ => by
    have a := h0 γ
    have b := hr γ
    exact mul_nonneg (pow_nonneg a _) (inv_nonneg.mpr (by nlinarith))
  have hsum : Summable (fun γ => ∑' m : ℕ, ρ γ ^ (2 * (n + m) + 1)) := by
    refine Summable.of_nonneg_of_le (fun γ => ?_) (fun γ => ?_)
      (hs.mul_left (r ^ (2 * n) / (1 - r ^ 2)))
    · rw [(inner γ).tsum_eq]; exact nn γ
    · rw [(inner γ).tsum_eq]; exact pt γ
  refine ⟨hsum, ?_⟩
  rw [← tsum_mul_left]
  exact hsum.tsum_le_tsum (fun γ => by rw [(inner γ).tsum_eq]; exact pt γ) (hs.mul_left _)

end QOU.Transcendental.SelbergRuelle.ZografTail
