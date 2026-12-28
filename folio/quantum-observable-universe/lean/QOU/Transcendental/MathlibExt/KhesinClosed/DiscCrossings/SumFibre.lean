import QOU.Transcendental.MathlibExt.KhesinClosed.DiscCrossings.GaussIntCrossing

/-!
# The winding number counts the crossings of a small loop with a spanning disc: `sum_fibre`

One step towards `windingNo_eq_crossings`; see `DiscCrossings.lean`.

Archimedean step: T2 sum_fibre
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

omit [T2Space M] hk hη hG hC hX in
lemma sum_fibre (X : Finset (ℂ × ℝ)) (z : ℂ) (f : ℂ → ℝ → SignType) :
    ((∑ p ∈ X with p.1 = z, (f p.1 p.2 : ℤ) : ℤ) : ℝ) * (2 * π) =
      2 * π * ∑ t ∈ (X.filter fun p => p.1 = z).image Prod.snd, (f z t : ℝ) := by
  rw [mul_comm, Finset.sum_image]
  · push_cast
    refine congrArg _ (Finset.sum_congr rfl fun p hp => ?_)
    rw [(Finset.mem_filter.1 hp).2]
  · rintro ⟨z₁, t'⟩ h3 ⟨z₂, t''⟩ h4 h5
    have h6 := (Finset.mem_filter.1 h3).2
    have h7 := (Finset.mem_filter.1 h4).2
    exact Prod.ext (h6.trans h7.symm) h5

end MathlibExt.KhesinClosed
