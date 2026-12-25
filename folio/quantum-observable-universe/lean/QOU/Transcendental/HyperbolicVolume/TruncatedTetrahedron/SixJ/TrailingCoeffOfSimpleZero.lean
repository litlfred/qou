import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.Defs

/-!
# The leading coefficient of a quotient by a simple zero

Archimedean step: T3 trailingCoeff_of_simple_zero

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

theorem trailingCoeff_of_simple_zero {f u g G : ℂ → ℂ} {q₀ : ℂ} (hg : AnalyticAt ℂ g q₀)
    (hG : AnalyticAt ℂ G q₀) (hg0 : g q₀ ≠ 0) (hG0 : G q₀ ≠ 0)
    (hu : ∀ᶠ q in 𝓝 q₀, u q = (q - q₀) * G q)
    (hf : ∀ᶠ q in 𝓝 q₀, u q ≠ 0 → f q = g q * (u q)⁻¹ ^ 2) :
    meromorphicTrailingCoeffAt f q₀ = g q₀ * (G q₀)⁻¹ ^ 2 := by
  refine AnalyticAt.meromorphicTrailingCoeffAt_of_ne_zero_of_eq_nhdsNE (n := -2)
    (g := fun q => g q * (G q)⁻¹ ^ 2) (hg.mul ((hG.inv hG0).pow 2))
    (mul_ne_zero hg0 (pow_ne_zero _ (inv_ne_zero hG0))) ?_
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hu, nhdsWithin_le_nhds hf,
    nhdsWithin_le_nhds (hG.continuousAt.eventually_ne hG0)] with q hq hq1 hq2 hq3
  rw [hq1] at hq2
  rw [hq2 (mul_ne_zero (sub_ne_zero.2 hq) hq3), smul_eq_mul, zpow_neg, mul_inv, mul_pow, inv_pow,
    inv_pow]
  norm_cast
  ring

end QOU.HyperbolicVolume.TruncatedTetrahedron
