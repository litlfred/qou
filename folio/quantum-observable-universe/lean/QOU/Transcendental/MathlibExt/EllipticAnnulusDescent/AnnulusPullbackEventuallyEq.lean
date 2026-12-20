import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent.ExistsLocalLog
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent

/-!
# `EllipticAnnulusDescent`, step 5 of 9: `annulusPullback_eventuallyEq`

Split from `QOU.Transcendental.MathlibExt.EllipticAnnulusDescent` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 annulusPullback_eventuallyEq
-/

open Filter Topology

namespace EllipticAnnulusDescent

open Complex Real

/-- **Branch independence.** Near any `w₀ ≠ 0`, for `ω₁`-periodic `f`, the
pull-back agrees with `f ∘ (c · ℓ)` for the local logarithm `ℓ` at `w₀`,
`c = ω₁ / (2πi)`. -/
theorem annulusPullback_eventuallyEq {f : ℂ → ℂ} {ω₁ : ℂ}
    (hper : Function.Periodic f ω₁) {ℓ : ℂ → ℂ} {w₀ : ℂ} (hw₀ : w₀ ≠ 0)
    (hℓ : ∀ᶠ w in 𝓝 w₀, exp (ℓ w) = w) :
    annulusPullback f ω₁ =ᶠ[𝓝 w₀] fun w => f (ω₁ / (2 * π * I) * ℓ w) := by
  have hev : ∀ᶠ w in 𝓝 w₀, w ≠ 0 := isOpen_ne.mem_nhds hw₀
  filter_upwards [hℓ, hev] with w hw hw0
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp ((exp_log hw0).trans hw.symm)
  have h2 : (2 * (π : ℂ) * I) ≠ 0 := by simp [Real.pi_ne_zero, I_ne_zero]
  have : ω₁ / (2 * π * I) * log w = ω₁ / (2 * π * I) * ℓ w + (n : ℤ) * ω₁ := by
    rw [hn]; field_simp
  rw [annulusPullback, this, (hper.int_mul n) _]

end EllipticAnnulusDescent
