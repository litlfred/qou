import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.TwoChannelTotalBindingFloor

/-!
# The two-nucleon total binding is framing-invariant, and floored at `α·log 4`: the archimedean step

The algebraic part of this module lives in `QOU.Core.TwoChannelTotalBindingFloor` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `total_binding_floor_of_prod_le_quarter` (kept with it, because their statements or proofs are analytic or use it: `prod_le_quarter_of_sum_le_one`, `t_odd_rescaling_preserves_total`, `convex_total_binding_floor`, `no_t_odd_rescaling_reaches_target`, `reaching_target_forces_over_unit_sum`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 total_binding_floor_of_prod_le_quarter
-/

namespace QOU.QBeta

open Real

/-- The same cap under a *sub*-unit normalisation `μ₊ + μ₋ ≤ 1`. Carrying less
than the whole trace makes the product smaller, not larger — which is the step
that decides the direction of the escape in `reaching_target_forces_over_unit_sum`
below. -/
theorem prod_le_quarter_of_sum_le_one {μp μm : ℝ}
    (hp : 0 < μp) (hm : 0 < μm) (hsum : μp + μm ≤ 1) :
    μp * μm ≤ 1 / 4 := by
  nlinarith [sq_nonneg (μp - μm)]

/-- **The floor, from the product cap alone.** Isolated so that both the
convex case and the sub-unit case share it. -/
theorem total_binding_floor_of_prod_le_quarter {α μp μm : ℝ}
    (hα : 0 < α) (hp : 0 < μp) (hm : 0 < μm) (hprod : μp * μm ≤ 1 / 4) :
    α * Real.log 4 ≤ (-α * Real.log μp) + (-α * Real.log μm) := by
  have hpm : 0 < μp * μm := mul_pos hp hm
  have key : Real.log μp + Real.log μm ≤ -Real.log 4 := by
    have hlog : Real.log (μp * μm) ≤ Real.log (1 / 4) := Real.log_le_log hpm hprod
    rwa [Real.log_mul (ne_of_gt hp) (ne_of_gt hm), one_div, Real.log_inv] at hlog
  nlinarith [mul_le_mul_of_nonneg_left key (le_of_lt hα)]

/-- **A T-odd rescaling cannot move the total.** Sending `(μ₊, μ₋) ↦ (μ₊·t,
μ₋/t)` leaves `B₊ + B₋` exactly where it was, because the two `log t`
contributions enter with opposite signs and cancel.

The ribbon twist is the case `t = q^f`, so this says the total binding is
**independent of the framing** — the quantity is blind to the one parameter the
twist route had to offer. -/
theorem t_odd_rescaling_preserves_total {α μp μm t : ℝ}
    (hp : μp ≠ 0) (hm : μm ≠ 0) (ht : t ≠ 0) :
    (-α * Real.log (μp * t)) + (-α * Real.log (μm / t))
      = (-α * Real.log μp) + (-α * Real.log μm) := by
  rw [Real.log_mul hp ht, Real.log_div hm ht]
  ring

/-- **The floor.** For any convex pair of channel scalars and any positive
energy scale, the total binding is at least `α·log 4`.

This is where `μ₊ + μ₋ = 1` (`InterfaceScalar.mu_sum_eq_one`) does the work: it
is not merely "both channels bind" (which follows from `μ_T < 1` alone) but a
*quantitative lower bound on their sum*, which is what makes the comparison with
nature decisive rather than qualitative. -/
theorem convex_total_binding_floor {α μp μm : ℝ}
    (hα : 0 < α) (hp : 0 < μp) (hm : 0 < μm) (hsum : μp + μm = 1) :
    α * Real.log 4 ≤ (-α * Real.log μp) + (-α * Real.log μm) :=
  total_binding_floor_of_prod_le_quarter hα hp hm (convex_pair_prod_le_quarter hsum)

/-- **No T-odd rescaling reaches a target below the floor.** Combining the two
previous results: the rescaling cannot change the total, and the total is floored,
so every target strictly below `α·log 4` is unreachable for **every** `t > 0`.

With `α = E₀` the floor is `5.8030 MeV` and nature's two-nucleon total is
`2.1510 MeV`, so this applies to the physical target. The ribbon-twist route is
closed without ever deciding what `f` is. -/
theorem no_t_odd_rescaling_reaches_target {α μp μm t target : ℝ}
    (hα : 0 < α) (hp : 0 < μp) (hm : 0 < μm) (hsum : μp + μm = 1)
    (ht : 0 < t) (hlt : target < α * Real.log 4) :
    target < (-α * Real.log (μp * t)) + (-α * Real.log (μm / t)) := by
  rw [t_odd_rescaling_preserves_total (ne_of_gt hp) (ne_of_gt hm) (ne_of_gt ht)]
  exact lt_of_lt_of_le hlt (convex_total_binding_floor hα hp hm hsum)

/-- **The obvious escape is closed, and closed in the opposite direction.**

The natural repair to reach for is "the two isospin channels carry only a
fraction `s < 1` of the trace normalisation — a spin or spatial factor the
colour-only fibre lacks — so the floor drops." **It does not drop; it rises.**

Under `μ₊ + μ₋ = s` the AM–GM cap is `μ₊μ₋ ≤ s²/4`, which *shrinks* with `s`, so
a smaller normalisation makes the product smaller and hence the total binding
*larger*. Reaching any target below `α·log 4` therefore forces `1 < s`: the two
channels would have to carry **more** weight than the whole trace.

For a spectral projector decomposition of a single normalised trace that is not
available (`s ≤ 1` by construction — `InterfaceScalar.mu_sum_eq_one` has `s = 1`
exactly). So this closes the sub-normalisation route rather than opening it: at
the substrate target the requirement is `s ≥ 1.547`.

Recorded because the wrong direction is the intuitive one, and an earlier
revision of the companion probe asserted it. -/
theorem reaching_target_forces_over_unit_sum {α μp μm s target : ℝ}
    (hα : 0 < α) (hp : 0 < μp) (hm : 0 < μm) (hs : μp + μm = s)
    (hlt : target < α * Real.log 4)
    (hreach : (-α * Real.log μp) + (-α * Real.log μm) ≤ target) :
    1 < s := by
  by_contra hcon
  push_neg at hcon
  have hsum : μp + μm ≤ 1 := by rw [hs]; exact hcon
  have := total_binding_floor_of_prod_le_quarter hα hp hm
    (prod_le_quarter_of_sum_le_one hp hm hsum)
  linarith

end QOU.QBeta
