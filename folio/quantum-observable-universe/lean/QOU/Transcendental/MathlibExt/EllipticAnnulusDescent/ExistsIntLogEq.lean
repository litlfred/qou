import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent.TwoPiINeZero
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent

/-!
# `EllipticAnnulusDescent`, step 7 of 9: `exists_int_log_eq`

Split from `QOU.Transcendental.MathlibExt.EllipticAnnulusDescent` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_int_log_eq
-/

open Filter Topology

namespace EllipticAnnulusDescent

open Complex Real

/-- `c · log w₀` and `c · ℓ w₀` differ by an integer multiple of `ω₁` whenever
`exp (ℓ w₀) = w₀`, `c = ω₁ / (2πi)`. -/
theorem exists_int_log_eq {ω₁ w₀ : ℂ} {ℓ : ℂ → ℂ} (hw₀ : w₀ ≠ 0)
    (hℓ : exp (ℓ w₀) = w₀) :
    ∃ n : ℤ, ω₁ / (2 * π * I) * log w₀ = ω₁ / (2 * π * I) * ℓ w₀ + n * ω₁ := by
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp ((exp_log hw₀).trans hℓ.symm)
  have h2 := two_pi_I_ne_zero
  exact ⟨n, by rw [hn]; field_simp⟩

end EllipticAnnulusDescent
