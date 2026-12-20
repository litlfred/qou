import QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction.RationalChartLeadingCoeffHbar
import QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction

/-!
# `MuonCarrierHeckeObstruction`, step 3 of 6: `qvolume_term_log_deriv`

Split from `QOU.Transcendental.MassTheory.MuonCarrierHeckeObstruction` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qvolume_term_log_deriv
-/

namespace QOU.Transcendental.MuonCarrierHeckeObstruction

open Filter Topology Polynomial

/-- **Termwise `G = q ∂_q log P`.** For `q ≠ 0` with `q⁻ⁿ ≠ 1`, the map
`t ↦ −wⁿ/(n(1 − t⁻ⁿ))` (one term of `log ∏ₖ(1 − w t⁻ᵏ)`) has derivative
`wⁿ t⁻ⁿ⁻¹/(1 − t⁻ⁿ)²` at `t = q`; at `w = zq`, `q` times it is `zⁿ/(1 − q⁻ⁿ)²`,
the summand of the q-volume `G(z; q)`. -/
theorem qvolume_term_log_deriv (z q : ℝ) (n : ℕ) (hn : n ≠ 0) (hq : q ≠ 0)
    (hd : 1 - q⁻¹ ^ n ≠ 0) :
    HasDerivAt (fun t : ℝ => -((z * q) ^ n / (n * (1 - t⁻¹ ^ n))))
      ((z * q) ^ n * q⁻¹ ^ (n + 1) / (1 - q⁻¹ ^ n) ^ 2) q ∧
    q * ((z * q) ^ n * q⁻¹ ^ (n + 1) / (1 - q⁻¹ ^ n) ^ 2) =
      z ^ n / (1 - q⁻¹ ^ n) ^ 2 := by
  have hnR : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
  constructor
  · -- d/dt (t⁻¹)^n = n (t⁻¹)^(n-1) · (−t⁻²) = −n t⁻¹^(n+1)
    have hinv : HasDerivAt (fun t : ℝ => t⁻¹) (-(q ^ 2)⁻¹) q := hasDerivAt_inv hq
    have hpow : HasDerivAt (fun t : ℝ => t⁻¹ ^ n) (n * q⁻¹ ^ (n - 1) * -(q ^ 2)⁻¹) q :=
      hinv.pow n
    have hden : HasDerivAt (fun t : ℝ => n * (1 - t⁻¹ ^ n))
        (n * (0 - n * q⁻¹ ^ (n - 1) * -(q ^ 2)⁻¹)) q :=
      ((hasDerivAt_const q (1 : ℝ)).sub hpow).const_mul (n : ℝ)
    have hden0 : (n : ℝ) * (1 - q⁻¹ ^ n) ≠ 0 := mul_ne_zero hnR hd
    have hfrac := (hasDerivAt_const q ((z * q) ^ n)).div hden hden0
    have := hfrac.neg
    convert this using 1
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    simp only [Nat.add_sub_cancel]
    set x := q⁻¹ with hx
    have hq2 : (q ^ 2)⁻¹ = x ^ 2 := by rw [hx, inv_pow]
    rw [hq2]
    field_simp
    ring
  · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    rw [mul_pow, inv_pow]
    field_simp
    ring

end QOU.Transcendental.MuonCarrierHeckeObstruction
