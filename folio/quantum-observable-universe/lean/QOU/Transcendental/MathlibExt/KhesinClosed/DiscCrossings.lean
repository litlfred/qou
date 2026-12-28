import QOU.Transcendental.MathlibExt.KhesinClosed.DiscCrossings.ContinuousOnDiscCircleMap

/-!
# The winding number counts the crossings of a small loop with a spanning disc

Let `G` be a disc in `M`, continuous on the closed unit disc of `ℂ` and `C¹` inside, and `η` a loop
in the chart `k` that crosses `G` in finitely many points, transversally. Then the winding number
of `η` along the boundary of `G` is the number of crossings, with signs (`windingNo_eq_crossings`).

Archimedean step: T2 windingNo_eq_crossings number as an intersection number
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {M : Type*} [TopologicalSpace M] [T2Space M]
variable {k : OpenPartialHomeomorph M E3} (hk : k.target = univ) {a : ℝ} {η : ℝ → E3}
  (hη : ClosedCurve a η) {G : ℂ → M} (hG : ContinuousOn G (Metric.closedBall 0 1))
  (hC : ContDiffOn ℝ 1 (fun z => k (G z)) (Metric.ball 0 1 ∩ G ⁻¹' k.source))
  {X : Finset (ℂ × ℝ)} (hX : CrossesAt k G a η X)
include hk hη hG hC hX

/-- **The winding number along the boundary of a disc counts the crossings.** -/
theorem windingNo_eq_crossings :
    windingNo k a η (fun s => G (ring 0 1 s)) 1 =
      ((∑ p ∈ X, (chartSign k G η p.1 p.2 : ℤ) : ℤ) : ℝ) := by
  have hin : ∀ z ∈ X.image Prod.fst, z ∈ Metric.ball (0 : ℂ) 1 := fun z hz => by
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hz
    exact (hX.inner p hp).1
  have h2 : ∑ z ∈ X.image Prod.fst, ∑ p ∈ X with p.1 = z, (chartSign k G η p.1 p.2 : ℤ) =
      ∑ p ∈ X, (chartSign k G η p.1 p.2 : ℤ) :=
    Finset.sum_fiberwise_of_maps_to (fun p hp => Finset.mem_image_of_mem _ hp) _
  have h1 := isVar_punctured (continuousOn_disc_circleMap hk hη hG hX) hin
    fun z hz => isVar_crossing hk hη hG hC hX hz
  rw [h2] at h1
  have := two_pi_pos.ne'
  rw [windingNo, h1.turn_eq zero_le_one, mul_div_cancel_right₀ _ this]

end MathlibExt.KhesinClosed
