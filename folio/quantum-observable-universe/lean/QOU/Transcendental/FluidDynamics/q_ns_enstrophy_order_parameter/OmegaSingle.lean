import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter.OmegaNotTendstoAtTop
import QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter

/-!
# `q_ns_enstrophy_order_parameter`, step 4 of 14: `omega_single`

Split from `QOU.Transcendental.FluidDynamics.q_ns_enstrophy_order_parameter` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omega_single
-/

namespace QOU.FluidDynamics.EnstrophyOrderParameter

open Filter Topology Set
open QOU.QInteger MathlibExt.ChebyshevSeq

theorem omega_single (c q : ℝ) (hq : 1 < q) :
    omega (fun k => if k = 1 then c else 0) q = c ^ 2 := by
  unfold omega
  rw [tsum_eq_single 1]
  · have h1 : qIntBal q 1 = 1 := by
      simp [div_self (sub_inv_ne_zero (mul_inv_cancel₀ (lt_trans zero_lt_one hq).ne') hq)]
    show qIntBal q 1 ^ 2 * (if (1 : ℕ) = 1 then c else 0) ^ 2 = c ^ 2
    rw [h1, if_pos rfl]
    ring
  · intro k hk
    simp [hk]

end QOU.FluidDynamics.EnstrophyOrderParameter
