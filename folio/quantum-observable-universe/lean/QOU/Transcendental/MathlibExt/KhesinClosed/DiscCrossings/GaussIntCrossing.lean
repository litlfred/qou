import QOU.Transcendental.MathlibExt.KhesinClosed.DiscCrossings.CrossingPoint

/-!
# The winding number counts the crossings of a small loop with a spanning disc: `gaussInt_crossing`

One step towards `windingNo_eq_crossings`; see `DiscCrossings.lean`.

Archimedean step: T2 gaussInt_crossing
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

/-- The linking integral of a small ring around one crossing point of the disc. -/
lemma gaussInt_crossing {z : ℂ} {t₁ : ℝ} (hp : (z, t₁) ∈ X) {T : Finset ℝ}
    (hT : ∀ t, t ∈ T ↔ (z, t) ∈ X) : ∀ᶠ r : ℝ in 𝓝[>] 0,
    (∀ s, ∀ t ∈ Icc 0 a, k (G (ring z r s)) ≠ η t) ∧
      gaussInt 1 a (fun s => k (G (ring z r s))) η = ∑ t ∈ T, (chartSign k G η z t : ℝ) := by
  obtain ⟨hO, hzO⟩ := crossing_point hk hG hX hp
  refine gaussInt_ring hη hO hzO hC (T := T) (v := fun t => deriv η t)
    (fun t ht => (hX.inner _ ((hT t).1 ht)).2) (fun t ht => ?_)
    (fun t ht => (hX.diff _ ((hT t).1 ht)).hasDerivAt)
    (fun t ht h => hX.sign _ ((hT t).1 ht) (by rw [chartSign, h, sign_zero]))
  rw [hT, ← hX.mem z (Metric.ball_subset_closedBall hzO.1) t ht]
  constructor
  · exact fun h => by rw [h, k.left_inv hzO.2]
  · exact fun h => by rw [h, k.right_inv (by rw [hk]; exact mem_univ _)]

end MathlibExt.KhesinClosed
