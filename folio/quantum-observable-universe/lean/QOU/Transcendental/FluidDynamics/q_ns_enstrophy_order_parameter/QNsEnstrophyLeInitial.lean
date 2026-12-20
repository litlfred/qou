import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.OmegaRealisesAny
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 6 of 14: `q_ns_enstrophy_le_initial`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 q_ns_enstrophy_le_initial
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger

/-- **The enstrophy never exceeds its initial value, for transfer-free
    flows.**  Uses `q_ns_spectral_decay_of_no_transfer`, and that `v̂_k` is
    a magnitude, hence nonnegative. -/
theorem q_ns_enstrophy_le_initial [ctx : QNsWellposednessContext]
    (sol : ℝ → ctx.Velocity × ctx.Pressure) (hsol : ctx.IsSolution sol)
    (hnt : ∀ k s, 0 ≤ s → ctx.transfer k (fun s => (sol s).1) s ≤ 0)
    (hnn : ∀ k t, 0 ≤ t → 0 ≤ ctx.v_hat k (sol t).1)
    (hsum : Summable fun k => ctx.q_int k ^ 2 * ctx.v_hat k ctx.v₀ ^ 2)
    (t : ℝ) (ht : 0 ≤ t) :
    Summable (fun k => ctx.q_int k ^ 2 * ctx.v_hat k (sol t).1 ^ 2) ∧
      qnsEnstrophy (sol t).1 ≤ qnsEnstrophy ctx.v₀ := by
  have h0 : ∀ k, 0 ≤ ctx.v_hat k ctx.v₀ := fun k => by
    simpa [ctx.initial_datum sol hsol] using hnn k 0 le_rfl
  have hpt : ∀ k, ctx.v_hat k (sol t).1 ≤ ctx.v_hat k ctx.v₀ := fun k => by
    have hd := q_ns_spectral_decay_of_no_transfer sol hsol k (hnt k) t ht
    have harg : -(ctx.ν_q * ctx.q_int k ^ 2) * t ≤ 0 := by
      have : 0 ≤ ctx.ν_q * ctx.q_int k ^ 2 * t :=
        mul_nonneg (mul_nonneg ctx.ν_q_pos.le (sq_nonneg _)) ht
      linarith
    have hexp : Real.exp (-(ctx.ν_q * ctx.q_int k ^ 2) * t) ≤ 1 :=
      Real.exp_le_one_iff.mpr harg
    calc ctx.v_hat k (sol t).1
        ≤ ctx.v_hat k ctx.v₀ * Real.exp (-(ctx.ν_q * ctx.q_int k ^ 2) * t) := hd
      _ ≤ ctx.v_hat k ctx.v₀ * 1 := mul_le_mul_of_nonneg_left hexp (h0 k)
      _ = ctx.v_hat k ctx.v₀ := mul_one _
  have hle : ∀ k, ctx.q_int k ^ 2 * ctx.v_hat k (sol t).1 ^ 2
      ≤ ctx.q_int k ^ 2 * ctx.v_hat k ctx.v₀ ^ 2 := fun k =>
    mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hnn k t ht) (hpt k) 2) (sq_nonneg _)
  have hs : Summable (fun k => ctx.q_int k ^ 2 * ctx.v_hat k (sol t).1 ^ 2) :=
    Summable.of_nonneg_of_le (fun k => mul_nonneg (sq_nonneg _) (sq_nonneg _)) hle hsum
  exact ⟨hs, hs.tsum_le_tsum hle hsum⟩

end QOU.FluidDynamics.EnstrophyOrderParameter
