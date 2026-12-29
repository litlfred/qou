import QOU.Transcendental.MathlibExt.TwoLevelSummation.Poles.PoleDistance

/-!
# Poles and growth of the `q`-Borel transform of the square: `phi_order`

A step of `Poles`.

Archimedean step: T2 phi_order
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

variable {q : ℂ}

/-- `φ` has order exactly `-1` at each `q^m`. -/
theorem phi_order (hq : 1 < ‖q‖) (m : ℕ) : MeromorphicAt (phi q) (q ^ m) ∧
    meromorphicOrderAt (phi q) (q ^ m) = -1 := by
  obtain ⟨r, r0, -, hr⟩ := pole_distance hq
  have hm : 0 < r * ‖q‖ ^ m := by have : 0 < ‖q‖ := by linarith
                                  positivity
  have ha : AnalyticAt ℂ (phiReg q m) (q ^ m) := by
    refine DifferentiableOn.analyticAt (s := Metric.ball (q ^ m) (r * ‖q‖ ^ m)) (fun ξ hξ => ?_)
      (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self hm))
    exact (phiReg_differentiableAt hq m fun n hn =>
      (hr m n ξ (mem_ball_iff_norm.1 hξ).le hn).2).differentiableWithinAt
  have hev : ∀ᶠ z in 𝓝[≠] (q ^ m), phi q z = (z - q ^ m) ^ (-1 : ℤ) • (-phiReg q m z) := by
    filter_upwards [self_mem_nhdsWithin] with z hz
    have := sub_ne_zero.2 (show z ≠ q ^ m from hz)
    rw [phiReg_eq hq m hz, zpow_neg_one, smul_eq_mul]
    field_simp
    ring
  have hmer : MeromorphicAt (phi q) (q ^ m) :=
    (MeromorphicAt.congr (((MeromorphicAt.id _).sub (MeromorphicAt.const _ _)).zpow
        (-1) |>.smul ha.neg.meromorphicAt)
      (hev.mono fun z hz => hz.symm))
  refine ⟨hmer, ?_⟩
  have h0 : q ≠ 0 := norm_pos_iff.1 (by linarith)
  exact (meromorphicOrderAt_eq_int_iff hmer).2 ⟨_, ha.neg, by
    simp only [Pi.neg_apply, phiReg_self hq]
    exact neg_ne_zero.2 (mul_ne_zero two_ne_zero (pow_ne_zero _ h0)), hev⟩

end MathlibExt.TwoLevel
