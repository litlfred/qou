import QOU.Transcendental.MathlibExt.KhesinClosed.RingDegree.EllipseEq

/-!
# A step towards the next modules: `closedCurve_comp_ring`

One step towards `gaussInt_ring`; see `RingDegree.lean`.

Archimedean step: T2 closedCurve_comp_ring
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- The image of a small circle is a closed curve. -/
lemma closedCurve_comp_ring {F : ℂ → E3} {z : ℂ} {O : Set ℂ} (hO : IsOpen O)
    (hF : ContDiffOn ℝ 1 F O) {r : ℝ} (hr : 0 ≤ r) (hz : Metric.closedBall z r ⊆ O) :
    ClosedCurve 1 fun s => F (ring z r s) := by
  have h1 : ContDiff ℝ 1 fun s => ring z r s := by
    have : (fun s => ring z r s) = fun s =>
        z + (r : ℂ) * Complex.exp ((2 * π * s : ℝ) * Complex.I) :=
      funext fun s => by rw [ring, Circle.coe_exp]
    rw [this]
    have h0 : ContDiff ℝ 1 fun s : ℝ => ((2 * π * s : ℝ) : ℂ) :=
      Complex.ofRealCLM.contDiff.comp (contDiff_const.mul contDiff_id)
    exact contDiff_const.add (contDiff_const.mul (h0.mul contDiff_const).cexp)
  have h2 : ContDiff ℝ 1 fun s => F (ring z r s) := by
    refine contDiff_iff_contDiffAt.2 fun s => ?_
    have h3 : ring z r s ∈ O := hz (by
      rw [Metric.mem_closedBall, dist_eq_norm, norm_ring_sub hr])
    exact (hF.contDiffAt (hO.mem_nhds h3)).comp s h1.contDiffAt
  exact (Reg.of_contDiff 1 h2).closedCurve zero_le_one (by rw [ring_one])

end MathlibExt.KhesinClosed
