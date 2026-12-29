import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.ClosedCurveE3
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.ExistsAxes
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.GaussIntRing3Far
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.GaussIntRing3Near
import QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve.TubeRingOff

/-!
# The circle around a regular curve has the linking number one: `exists_tube`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.TubeOfCurve`.

Archimedean step: T2 `exists_tube`

-- Ref: C. F. Gauss, linking integral; [dgkmsv2009] §2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace QOU.TripleLinking

/-- **Tubes exist.** -/
theorem exists_tube {ξ η : ℝ → E3} (sξ : ContDiff ℝ 1 ξ) (pξ : ∀ s, ξ (s + 1) = ξ s) (hη : ClosedCurve 1 η) (pη : ∀ s, η (s + 1) = η s)
    (dis : ∀ s t, ξ s ≠ η t) (inj : ∀ s ∈ Ico (0 : ℝ) 1, ∀ t ∈ Ico (0 : ℝ) 1, ξ s = ξ t → s = t) {s₀ : ℝ} (h0 : s₀ ∈ Ioo (0 : ℝ) 1) (reg : deriv ξ s₀ ≠ 0) :
    ∃ t : Tube (range ξ ∪ range η) (ξ s₀), ∃ ρ₁ > 0, ∀ ρ, 0 < ρ → ρ < ρ₁ →
      gaussInt 1 1 ξ (ring3 (ξ s₀) t.N t.M ρ) = 1 ∧ gaussInt 1 1 η (ring3 (ξ s₀) t.N t.M ρ) = 0 := by
  have hξ := closedCurveE3 sξ (by simpa using pξ 0)
  obtain ⟨N, M, hN, hT, hfar⟩ := exists_axes hξ (ξ s₀) reg
  have hd := (sξ.differentiable one_ne_zero s₀).hasDerivAt
  let d := det3 (deriv ξ s₀) N M
  have hd0 : d ≠ 0 := hT.ne'
  -- the height function
  let h : ℝ → ℝ := fun s => det3 (ξ s - ξ s₀) N M / d
  have ch : ContDiff ℝ 1 h := by
    have c : ∀ i, ContDiff ℝ 1 fun s => ξ s i := fun i => contDiff_pi.1 sξ i
    have := c 0; have := c 1; have := c 2
    simp only [h, det3, Pi.sub_apply]
    fun_prop
  have dh : HasDerivAt h 1 s₀ := by
    have c : ∀ i, HasDerivAt (fun s => ξ s i) (deriv ξ s₀ i) s₀ := hasDerivAt_pi.1 hd
    have := ((((c 0).sub_const (ξ s₀ 0)).mul_const (N 1 * M 2 - N 2 * M 1)).add (((c 1).sub_const (ξ s₀ 1)).mul_const (N 2 * M 0 - N 0 * M 2))).add
      (((c 2).sub_const (ξ s₀ 2)).mul_const (N 0 * M 1 - N 1 * M 0)) |>.div_const d
    convert this using 1
    all_goals try (funext x; rfl)
    all_goals try (funext x; simp only [h, det3, Pi.add_apply, Pi.sub_apply, Pi.mul_apply])
    exact (div_self hd0).symm
  have sh : HasStrictDerivAt h 1 s₀ := ch.contDiffAt.hasStrictDerivAt' dh one_ne_zero
  let e := (sh.hasStrictFDerivAt_equiv one_ne_zero).toOpenPartialHomeomorph h
  have ec : ∀ s, e s = h s := fun s => rfl
  have h00 : h s₀ = 0 := by simp [h, det3]
  have es : s₀ ∈ e.source := (sh.hasStrictFDerivAt_equiv one_ne_zero).mem_toOpenPartialHomeomorph_source
  have et : (0 : ℝ) ∈ e.target := by rw [← h00]; exact e.map_source es
  have e0 : e.symm 0 = s₀ := by rw [← h00]; exact e.left_inv es
  let S := e.source ∩ Ioo 0 1
  have oS : IsOpen S := e.open_source.inter isOpen_Ioo
  -- the rest of the two curves is far away
  have fr : ∀ {c : ℝ → E3}, (∀ s, c (s + 1) = c s) → ∀ s, c s = c (Int.fract s) := fun {c} hp s => by
    have : Function.Periodic c 1 := hp
    rw [Int.fract]; simpa using (this.sub_int_mul_eq ⌊s⌋ (x := s)).symm
  have inj' : ∀ s ∈ Icc (0 : ℝ) 1, ξ s = ξ s₀ → s = s₀ := fun s hs e1 => by
    rcases eq_or_lt_of_le hs.2 with rfl | h1
    · have : ξ 0 = ξ s₀ := by rw [← e1]; simpa using (pξ 0).symm
      exact absurd (inj 0 ⟨le_rfl, one_pos⟩ s₀ ⟨h0.1.le, h0.2⟩ this) h0.1.ne
    · exact inj s ⟨hs.1, h1⟩ s₀ ⟨h0.1.le, h0.2⟩ e1
  have kF : IsCompact (Icc (0 : ℝ) 1 \ S) := isCompact_Icc.diff oS
  let R : Set E3 := (fun q : ℝ × E3 => q.1 • N + q.2) '' (Ici 0 ×ˢ (ξ '' (Icc (0 : ℝ) 1 \ S)))
  have cR : IsClosed R := by
    have c1 : IsClosed ((fun c : ℝ => c • N) '' Ici 0) := by
      have N0 : N ≠ 0 := by rintro rfl; simp at hN
      exact (isClosedEmbedding_smul_left N0).isClosedMap _ isClosed_Ici
    have := c1.add_right_of_isCompact (kF.image sξ.continuous)
    convert this using 1
    ext y; constructor
    · rintro ⟨⟨c, z⟩, ⟨hc, hz⟩, rfl⟩; exact ⟨_, ⟨c, hc, rfl⟩, z, hz, rfl⟩
    · rintro ⟨_, ⟨c, hc, rfl⟩, z, hz, rfl⟩; exact ⟨(c, z), ⟨hc, hz⟩, rfl⟩
  have x0R : ξ s₀ ∉ R := by
    rintro ⟨⟨c, z⟩, ⟨hc, s, hs, rfl⟩, e1⟩
    have e1 : c • N + ξ s = ξ s₀ := e1
    have c0 := hfar s hs.1 c (by rw [← e1]; abel)
    rw [c0, zero_smul, zero_add] at e1
    exact hs.2 (inj' s hs.1 e1 ▸ ⟨es, h0⟩)
  have kE : IsClosed (η '' Icc (0 : ℝ) 1) := hη.isCompact_range.isClosed
  have x0E : ξ s₀ ∉ η '' Icc (0 : ℝ) 1 := by rintro ⟨t, -, e1⟩; exact dis _ _ e1.symm
  obtain ⟨δ, hδ, hb⟩ := Metric.mem_nhds_iff.1 (Filter.inter_mem (cR.isOpen_compl.mem_nhds x0R) (kE.isOpen_compl.mem_nhds x0E))
  have farR : ∀ s ∈ Icc (0 : ℝ) 1, s ∉ S → ∀ c ≥ (0 : ℝ), δ ≤ ‖ξ s + c • N - ξ s₀‖ := fun s hs hs' c hc => by
    by_contra hn
    exact (hb (a := ξ s + c • N) (by rw [Metric.mem_ball, dist_eq_norm]; exact not_le.1 hn)).1 ⟨(c, ξ s), ⟨hc, s, ⟨hs, hs'⟩, rfl⟩, add_comm _ _⟩
  have farE : ∀ s, δ ≤ ‖η s - ξ s₀‖ := fun s => by
    by_contra hn
    refine (hb (a := η s) (by rw [Metric.mem_ball, dist_eq_norm]; exact not_le.1 hn)).2 ⟨Int.fract s, ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩, (fr pη s).symm⟩
  have farX : ∀ s, Int.fract s ∉ S → δ ≤ ‖ξ s - ξ s₀‖ := fun s hs => by
    have := farR (Int.fract s) ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩ hs 0 le_rfl
    rwa [zero_smul, add_zero, ← fr pξ] at this
  -- the graph
  have cg : ContinuousOn (fun σ => ξ (e.symm σ)) e.target := sξ.continuous.comp_continuousOn e.continuousOn_symm
  have ng : {σ | σ ∈ e.target ∧ e.symm σ ∈ S ∧ ‖ξ (e.symm σ) - ξ s₀‖ < δ / 2} ∈ 𝓝 (0 : ℝ) := by
    have h1 := e.open_target.mem_nhds et
    have h2 := (e.continuousOn_symm.continuousAt h1).eventually (oS.mem_nhds (by rw [e0]; exact ⟨es, h0⟩))
    have h3 := ((cg.continuousAt h1).sub (continuousAt_const (y := ξ s₀))).norm.eventually (eventually_lt_nhds (b := δ / 2) (by
      simp only [Pi.sub_apply, e0, sub_self, norm_zero]; exact half_pos hδ))
    filter_upwards [h1, h2, h3] with σ a1 a2 a3 using ⟨a1, a2, a3⟩
  obtain ⟨κ, hκ, hκb⟩ := Metric.mem_nhds_iff.1 ng
  have hκ' : ∀ σ ∈ Ioo (-κ) κ, σ ∈ e.target ∧ e.symm σ ∈ S ∧ ‖ξ (e.symm σ) - ξ s₀‖ < δ / 2 := fun σ hσ =>
    hκb (by rw [Real.ball_eq_Ioo]; simpa using hσ)
  have hgt : ∀ σ ∈ Ioo (-κ) κ, det3 (ξ (e.symm σ) - ξ s₀) N M = σ * d := fun σ hσ => by
    have : h (e.symm σ) = σ := e.right_inv (hκ' σ hσ).1
    exact (div_eq_iff hd0).1 this
  let L := ‖N‖ + ‖M‖ + 1
  have nN := norm_nonneg N
  have nM := norm_nonneg M
  have hL : 0 < L := by positivity
  have hsm : ∀ ρ, 0 < ρ → ρ < δ / (2 * L) → ρ * (‖N‖ + ‖M‖) < δ / 2 := fun ρ h1 h2 => by
    rw [lt_div_iff₀ (by positivity)] at h2
    have : ρ * (‖N‖ + ‖M‖) = ρ * L - ρ := by simp only [L]; ring
    linarith
  let t : Tube (range ξ ∪ range η) (ξ s₀) :=
    { T := deriv ξ s₀, N := N, M := M, det := hd0, g := fun σ => ξ (e.symm σ), κ := κ, κ_pos := hκ, r₀ := δ / (2 * L), r₀_pos := by positivity
      cont := cg.mono fun σ hσ => (hκ' σ hσ).1
      g_zero := by simp only [e0]
      height := hgt
      mem := fun σ _ => Or.inl ⟨_, rfl⟩
      off := fun σ hσ z z0 hz hm => by
        have b1 : ‖z.re • N + z.im • M‖ < δ / 2 := by
          refine lt_of_le_of_lt ?_ (hsm ‖z‖ (norm_pos_iff.2 z0) hz)
          rw [mul_add]
          refine (norm_add_le _ _).trans (add_le_add ?_ ?_) <;> rw [norm_smul]
          · exact mul_le_mul_of_nonneg_right (Complex.abs_re_le_norm z) nN
          · exact mul_le_mul_of_nonneg_right (Complex.abs_im_le_norm z) nM
        have b2 : ‖ξ (e.symm σ) + z.re • N + z.im • M - ξ s₀‖ < δ := by
          have : ξ (e.symm σ) + z.re • N + z.im • M - ξ s₀ = (ξ (e.symm σ) - ξ s₀) + (z.re • N + z.im • M) := by abel
          rw [this]
          exact (norm_add_le _ _).trans_lt (by linarith [(hκ' σ hσ).2.2])
        rcases hm with ⟨s, hs⟩ | ⟨s, hs⟩
        · have sS : Int.fract s ∈ S := by
            by_contra hn
            have := farX s hn
            rw [hs] at this; linarith
          rw [fr pξ s] at hs
          have h1 : h (Int.fract s) = σ := by
            have : det3 (ξ (Int.fract s) - ξ s₀) N M = σ * d := by
              have e1 : ξ (Int.fract s) - ξ s₀ = (ξ (e.symm σ) - ξ s₀) + (z.re • N + z.im • M) := by rw [hs]; abel
              rw [e1, det3_add, det3_add, det3_smul, det3_smul, det3_left, det3_right, hgt σ hσ]; ring
            simp only [h]; rw [this, mul_div_cancel_right₀ _ hd0]
          have h2 : e.symm σ = Int.fract s := by rw [← h1]; exact e.left_inv sS.1
          rw [h2, add_assoc, left_eq_add] at hs
          have a1 : z.re * d = 0 := by
            have := congrArg (fun v => det3 v M (deriv ξ s₀)) hs
            simp only [det3_add, det3_smul, det3_left] at this
            rw [det3_cycle] at this; simpa [det3, d] using this
          have a2 : z.im * d = 0 := by
            have := congrArg (fun v => det3 v (deriv ξ s₀) N) hs
            simp only [det3_add, det3_smul, det3_right] at this
            rw [← det3_cycle] at this; simpa [det3, d] using this
          exact z0 (Complex.ext ((mul_eq_zero.1 a1).resolve_right hd0) ((mul_eq_zero.1 a2).resolve_right hd0))
        · have := farE s
          rw [hs] at this; linarith }
  refine ⟨t, δ / (2 * L), by positivity, fun ρ h1 h2 => ?_⟩
  have h3 := hsm ρ h1 h2
  refine ⟨?_, gaussInt_ring3_far hη h1.le (δ := δ) (by linarith) fun s _ => farE s⟩
  refine gaussInt_ring3_near hξ h0 hd hN hT (S := S) (fun s hs h4 => ?_) h1 (δ := δ) (by linarith) farR fun s hs u hu h4 => ?_
  · have h5 : h s = h s₀ := by rw [h00]; simp only [h]; rw [h4, zero_div]
    exact e.injOn hs.1 es h5
  · exact t.ring_off h1 h2 u (Or.inl ⟨s, h4⟩)

end QOU.TripleLinking
