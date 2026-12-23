import QOU.Transcendental.SpecialFunctions.QMehlerHeine.Limit
import Mathlib.Analysis.Complex.Basic

/-!
# Koornwinder–Swarttouw, Proposition A.1

The statement of the paper is the case `R = ℂ` of `tendstoUniformlyOn_phi21`, which holds over every
commutative Banach ring.

-- Ref: [koornwinderswarttouw1992] https://arxiv.org/abs/1208.2521 (Prop. A.1)

Archimedean step: T3 koornwinder_swarttouw_proposition_A_1
-/

set_option autoImplicit false

namespace QOU.SpecialFunctions.QMehlerHeine

open Finset Filter Topology

/-- **[koornwinderswarttouw1992] Proposition A.1**: for `0 < q < 1`, `0 < a < q⁻¹` and
`0 ≤ b < q⁻¹`, `₂φ₁(q⁻ⁿ, qⁿ⁺¹ab; qa; q, qⁿx) → ₁φ₁(0; qa; q, x)` as `n → ∞`, uniformly for `x` in
compact subsets of `ℂ`. Here `F n` and `φ` are the sums of the two series.

Cited result: arxiv-1208.2521v1#proposition:A.1 -/
theorem koornwinder_swarttouw_proposition_A_1 {q a b : ℝ} (hq0 : 0 < q) (hq1 : q < 1)
    (_ha0 : 0 < a) (_ha : a < q⁻¹) (_hb0 : 0 ≤ b) (_hb : b < q⁻¹) :
    ∃ (F : ℕ → ℂ → ℂ) (φ : ℂ → ℂ),
      (∀ n x, HasSum (phi21Term ((q : ℂ)⁻¹ ^ n) ((q : ℂ) ^ (n + 1) * (a * b)) (q * a) q
        ((q : ℂ) ^ n * x)) (F n x)) ∧
      (∀ x, HasSum (phi11Term 0 ((q : ℂ) * a) q x) (φ x)) ∧
      ∀ K : Set ℂ, IsCompact K → TendstoUniformlyOn F φ atTop K := by
  obtain ⟨F, φ, h1, h2, h3⟩ := tendstoUniformlyOn_phi21 (q := (q : ℂ))
    (isUnit_iff_ne_zero.mpr (by exact_mod_cast hq0.ne'))
    (by rw [Complex.norm_real, Real.norm_of_nonneg hq0.le]; exact hq1) a b
  exact ⟨F, φ, by simpa only [Ring.inverse_eq_inv'] using h1, h2, fun K hK => h3 K hK.isBounded⟩

end QOU.SpecialFunctions.QMehlerHeine
