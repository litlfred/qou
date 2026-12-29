import QOU.Transcendental.MathlibExt.KhesinClosed.RingDegree
import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMapChart

/-!
# The winding number counts the crossings of a small loop with a spanning disc: `crossing_point`

One step towards `windingNo_eq_crossings`; see `DiscCrossings.lean`.

Archimedean step: T2 crossing_point
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M] [T2Space M]

/-- The sign of the crossing of the disc `G` at `w` with the curve `η` at the time `t`. -/
noncomputable def chartSign (k : OpenPartialHomeomorph M E3) (G : ℂ → M) (η : ℝ → E3) (w : ℂ)
    (t : ℝ) : SignType :=
  SignType.sign (det3 (fderiv ℝ (fun z => k (G z)) w 1) (fderiv ℝ (fun z => k (G z)) w Complex.I)
    (deriv η t))

/-- `η` crosses the disc `G` exactly in the points `X`, transversally. -/
structure CrossesAt (k : OpenPartialHomeomorph M E3) (G : ℂ → M) (a : ℝ) (η : ℝ → E3)
    (X : Finset (ℂ × ℝ)) : Prop where
  mem : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ∀ t ∈ Icc 0 a, G w = k.symm (η t) ↔ (w, t) ∈ X
  inner : ∀ p ∈ X, p.1 ∈ Metric.ball (0 : ℂ) 1 ∧ p.2 ∈ Ioo 0 a
  diff : ∀ p ∈ X, DifferentiableAt ℝ η p.2
  sign : ∀ p ∈ X, chartSign k G η p.1 p.2 ≠ 0

variable {k : OpenPartialHomeomorph M E3} (hk : k.target = univ) {a : ℝ} {η : ℝ → E3}
  (hη : ClosedCurve a η) {G : ℂ → M} (hG : ContinuousOn G (Metric.closedBall 0 1))
  (hC : ContDiffOn ℝ 1 (fun z => k (G z)) (Metric.ball 0 1 ∩ G ⁻¹' k.source))
  {X : Finset (ℂ × ℝ)} (hX : CrossesAt k G a η X)

include hk hη hG hC hX

omit [T2Space M] hη hC in
/-- Near a crossing point the disc runs in the chart. -/
lemma crossing_point {z : ℂ} {t : ℝ} (hp : (z, t) ∈ X) :
    IsOpen (Metric.ball (0 : ℂ) 1 ∩ G ⁻¹' k.source) ∧
      z ∈ Metric.ball (0 : ℂ) 1 ∩ G ⁻¹' k.source := by
  obtain ⟨hzb, ht⟩ := hX.inner _ hp
  have hGz : G z = k.symm (η t) :=
    (hX.mem z (Metric.ball_subset_closedBall hzb) t (Ioo_subset_Icc_self ht)).2 hp
  refine ⟨(hG.mono Metric.ball_subset_closedBall).isOpen_inter_preimage Metric.isOpen_ball
    k.open_source, hzb, ?_⟩
  change G z ∈ k.source
  rw [hGz]
  exact k.map_target (by rw [hk]; exact mem_univ _)

end MathlibExt.KhesinClosed
