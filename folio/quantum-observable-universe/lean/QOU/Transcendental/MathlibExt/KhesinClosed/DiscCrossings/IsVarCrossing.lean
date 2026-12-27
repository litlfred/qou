import QOU.Transcendental.MathlibExt.KhesinClosed.DiscCrossings.SumFibre

/-!
# The winding number counts the crossings of a small loop with a spanning disc: `isVar_crossing`

One step towards `windingNo_eq_crossings`; see `DiscCrossings.lean`.

Archimedean step: T2 isVar_crossing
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

/-- The winding number of `η` around one crossing point of the disc. -/
lemma isVar_crossing {z : ℂ} (hz : z ∈ X.image Prod.fst) : ∀ᶠ r : ℝ in 𝓝[>] 0,
    IsVar (fun s => circleMap k a η (G (ring z r s))) 0 1
      ((∑ p ∈ X with p.1 = z, (chartSign k G η p.1 p.2 : ℤ) : ℤ) * (2 * π)) := by
  obtain ⟨⟨z', t₁⟩, hp, hz'⟩ := Finset.mem_image.1 hz
  change z' = z at hz'
  rw [hz'] at hp
  obtain ⟨hO, hzO⟩ := crossing_point hk hG hX hp
  have hT : ∀ t, t ∈ (X.filter fun p => p.1 = z).image Prod.snd ↔ (z, t) ∈ X := fun t => by
    simp only [Finset.mem_image, Finset.mem_filter]
    constructor
    · rintro ⟨⟨z₁, t'⟩, ⟨h1, h2⟩, h3⟩
      change z₁ = z at h2
      change t' = t at h3
      rwa [← h2, ← h3]
    · exact fun h => ⟨(z, t), ⟨h, rfl⟩, rfl⟩
  obtain ⟨ε, hε, hεO⟩ := Metric.isOpen_iff.1 hO z hzO
  filter_upwards [gaussInt_crossing hk hη hG hC hX hp hT, Ioo_mem_nhdsGT hε] with r hr hrε
  have hsub : Metric.closedBall z r ⊆ Metric.ball (0 : ℂ) 1 ∩ G ⁻¹' k.source :=
    (Metric.closedBall_subset_ball hrε.2).trans hεO
  have h1 := isVar_phase (closedCurve_comp_ring hO hC hrε.1.le hsub) hη
    fun s _ t ht => hr.1 s t ht
  rw [hr.2, ← sum_fibre] at h1
  refine h1.congr fun s _ => circleMap_of_mem ?_
  exact (hsub (by rw [Metric.mem_closedBall, dist_eq_norm, norm_ring_sub hrε.1.le])).2

end MathlibExt.KhesinClosed
