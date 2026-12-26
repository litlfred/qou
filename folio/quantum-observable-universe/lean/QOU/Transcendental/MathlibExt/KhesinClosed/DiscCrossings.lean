import QOU.Transcendental.MathlibExt.KhesinClosed.RingDegree
import QOU.Transcendental.MathlibExt.KhesinClosed.CircleMapChart

/-!
# The winding number counts the crossings of a small loop with a spanning disc

Let `G` be a disc in `M`, continuous on the closed unit disc of `ℂ` and `C¹` inside, and `η` a loop
in the chart `k` that crosses `G` in finitely many points, transversally. Then the winding number
of `η` along the boundary of `G` is the number of crossings, with signs (`windingNo_eq_crossings`).

Archimedean step: T2 linking number as an intersection number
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

omit hC in
lemma continuousOn_disc_circleMap : ContinuousOn (fun w => circleMap k a η (G w))
    (Metric.closedBall 0 1 \ ((X.image Prod.fst : Finset ℂ) : Set ℂ)) := by
  refine (continuousOn_circleMap_single hk hη).comp (hG.mono diff_subset) fun w hw t ht h => ?_
  exact hw.2 (Finset.mem_coe.2 (Finset.mem_image.2 ⟨(w, t), (hX.mem w hw.1 t ht).1 h, rfl⟩))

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
