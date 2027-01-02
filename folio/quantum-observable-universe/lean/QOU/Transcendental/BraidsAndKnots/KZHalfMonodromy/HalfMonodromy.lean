import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.IsKZSolOnPullback

/-!
# `KZHalfMonodromy`, step 11 of 11: `half_monodromy`

Split from `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy`. Names and namespaces are unchanged.

Archimedean step: `half_monodromy`
-/

set_option autoImplicit false

namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- **Half-monodromy.** Pulling the solution of `KZ(C, A)` normalised at `1` (with
`C = −A − B`) back along `z ↦ 1/(1 − z)` gives the solution of `KZ(A, B)` normalised at `0`,
times `e^{−iπA}`, throughout the region `T`. -/
theorem half_monodromy (A B : R)
    (hinj : ∀ k : ℕ, 0 < k → Function.Injective (indicial A k))
    (H₀ H : ℕ → R) (h₀ : H₀ 0 = 1) (hH₀ : IsFormalGauge (kzM0 A B) H₀)
    (h0 : H 0 = 1) (hH : IsFormalGauge (kzM0 A (-A - B)) H) :
    EqOn (fun z => G₁ A H (rho (rho z)))
      (fun z => G₀ A H₀ z * NormedSpace.exp ((-(Real.pi * Complex.I)) • A)) T := by
  set E := NormedSpace.exp ((-(Real.pi * Complex.I)) • A) with hE
  set K : ℂ → R := fun z => cseries H (-z / (1 - z)) * cpowA (-A) (1 - z) with hK
  set M : ℂ → R := fun z => A + (z * (z - 1)⁻¹) • B with hM
  have hbH := boundedOn_kz_solution A (-A - B) H h0 hH
  have hbH₀ := boundedOn_kz_solution A B H₀ h₀ hH₀
  have hXK : ∀ z, 0 < z.im → G₁ A H (rho (rho z)) = K z * (cpowA A z * E) := by
    intro z hz
    have hos : 1 - rho (rho z) = -z / (1 - z) := by
      rw [one_sub_rho_rho (ne_zero_of_im_pos hz).isUnit
        (sub_ne_zero.mpr (Ne.symm (ne_one_of_im_pos hz))).isUnit, Ring.inverse_eq_inv',
        ← div_eq_mul_inv]
    simp only [G₁, hos,
      cpowA_neg_div A hz, hK, mul_assoc]
    rfl
  have hball : ∀ z ∈ Metric.ball (0 : ℂ) (1 / 2), z.re < 1 / 2 ∧ z ≠ 1 ∧ 1 - z ≠ 0 := by
    intro z hz
    have hz' : ‖z‖ < 1 / 2 := by simpa using hz
    have hre : z.re < 1 / 2 := (Complex.re_le_norm z).trans_lt hz'
    have h1 : z ≠ 1 := fun h => by simp [h] at hre; norm_num at hre
    exact ⟨hre, h1, sub_ne_zero.mpr (Ne.symm h1)⟩
  -- `K` is holomorphic on the disc of radius `1/2`
  have hKdiff : DifferentiableOn ℂ K (Metric.ball 0 (1 / 2)) := by
    intro z hz
    obtain ⟨hre, -, h1⟩ := hball z hz
    have hφ : DifferentiableAt ℂ (fun z : ℂ => -z / (1 - z)) z :=
      differentiableAt_id.neg.div ((differentiableAt_const (1 : ℂ)).sub differentiableAt_id) h1
    have hc := (hasDerivAt_cseries hbH (norm_neg_div_lt_one hre)).differentiableAt
    have hslit : 1 - z ∈ Complex.slitPlane :=
      Complex.mem_slitPlane_iff.mpr (Or.inl (by simp; linarith))
    have hp := (hasDerivAt_cpowA (-A) hslit).differentiableAt
    exact ((hc.comp z hφ).mul (hp.comp z ((differentiableAt_const (1 : ℂ)).sub differentiableAt_id)))
      |>.differentiableWithinAt
  have hKan : AnalyticOnNhd ℂ K (Metric.ball 0 (1 / 2)) :=
    hKdiff.analyticOnNhd Metric.isOpen_ball
  set F : ℂ → R := fun z => z • deriv K z + K z * A - M z * K z with hF
  have hFan : AnalyticOnNhd ℂ F (Metric.ball 0 (1 / 2)) := by
    apply DifferentiableOn.analyticOnNhd _ Metric.isOpen_ball
    have hdK := hKan.deriv.differentiableOn
    have hMd : DifferentiableOn ℂ M (Metric.ball 0 (1 / 2)) := by
      intro z hz
      have : z - 1 ≠ 0 := sub_ne_zero.mpr (hball z hz).2.1
      exact ((differentiableAt_const A).add ((differentiableAt_id.mul
        ((differentiableAt_id.sub (differentiableAt_const (1 : ℂ))).inv this)).smul_const B))
        |>.differentiableWithinAt
    exact ((differentiableOn_id.smul hdK).add (hKdiff.mul_const A)).sub (hMd.mul hKdiff)
  -- the gauge equation holds on the upper half of that disc …
  have hFzero : ∀ z ∈ Metric.ball (0 : ℂ) (1 / 2), 0 < z.im → F z = 0 := by
    intro z hzB hz
    have hz0 := ne_zero_of_im_pos hz
    obtain ⟨hre, -, -⟩ := hball z hzB
    have hzT : z ∈ T :=
      ⟨⟨hz, Metric.ball_subset_ball (by norm_num) hzB⟩, hre⟩
    have hX := isKZSolOn_pullback A B H h0 hH z hzT
    have hev : (fun u => K u * (cpowA A u * E)) =ᶠ[𝓝 z]
        fun u => G₁ A H (rho (rho u)) := by
      filter_upwards [(isOpen_lt continuous_const Complex.continuous_im).mem_nhds hz]
        with u hu
      exact (hXK u hu).symm
    have hX' := hX.congr_of_eventuallyEq hev
    beta_reduce at hX'
    rw [hXK z hz] at hX'
    have hslit : z ∈ Complex.slitPlane := Complex.mem_slitPlane_iff.mpr (Or.inr hz.ne')
    have hP := (hasDerivAt_cpowA A hslit).mul_const E
    have hKd := (hKan z hzB).differentiableAt.hasDerivAt
    have hu := (hKd.mul hP).unique hX'
    have hunit : IsUnit (cpowA A z * E) := (isUnit_cpowA A z).mul (NormedSpace.isUnit_exp_of_mem_ball (𝕂 := ℂ) (by
      rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _))
    have hzΩ : z • kzΩ A B z = M z := by
      simp only [kzΩ, hM, smul_add, smul_smul, mul_inv_cancel₀ hz0, one_smul]
    rw [← hunit.mul_left_eq_zero]
    calc F z * (cpowA A z * E)
        = z • (deriv K z * (cpowA A z * E) + K z * (z⁻¹ • (A * cpowA A z) * E))
            - M z * (K z * (cpowA A z * E)) := by
          simp only [hF, sub_mul, add_mul, smul_add, smul_mul_assoc, mul_smul_comm, smul_smul,
            mul_inv_cancel₀ hz0, one_smul, mul_assoc]
      _ = 0 := by rw [hu, ← smul_mul_assoc, hzΩ, sub_self]
  -- … hence on the whole disc, by the identity theorem
  have hFB : EqOn F 0 (Metric.ball 0 (1 / 2)) := by
    have hz₀ : Complex.I / 4 ∈ Metric.ball (0 : ℂ) (1 / 2) := by
      simp; norm_num
    refine hFan.eqOn_zero_of_preconnected_of_eventuallyEq_zero
      (convex_ball 0 _).isPreconnected hz₀ ?_
    have hopen : IsOpen (Metric.ball (0 : ℂ) (1 / 2) ∩ {z | 0 < z.im}) :=
      Metric.isOpen_ball.inter (isOpen_lt continuous_const Complex.continuous_im)
    filter_upwards [hopen.mem_nhds ⟨hz₀, by simp⟩] with z hz
    exact hFzero z hz.1 hz.2
  have hKe : ∀ᶠ z in 𝓝 (0 : ℂ), z • deriv K z + K z * A = M z * K z := by
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) (by norm_num : (0 : ℝ) < 1 / 2)] with z hz
    exact sub_eq_zero.mp (hFB hz)
  -- the series `H₀` satisfies the same equation
  have hSd : ∀ z : ℂ, ‖z‖ < 1 →
      HasDerivAt (cseries H₀) (∑' n : ℕ, ((n : ℂ) * z ^ (n - 1)) • H₀ n) z :=
    fun z hz => hasDerivAt_cseries hbH₀ hz
  have hHe : ∀ᶠ z in 𝓝 (0 : ℂ),
      z • deriv (cseries H₀) z + cseries H₀ z * A = M z * cseries H₀ z := by
    filter_upwards [Metric.ball_mem_nhds (0 : ℂ) one_pos] with z hz
    have hz' : ‖z‖ < 1 := by simpa using hz
    rw [(hSd z hz').deriv, smul_deriv_cseries]
    have g := gauge_cseries (boundedOn_kzM0 A B) hbH₀ hH₀ hz'
    rw [show kzM0 A B 0 = A by simp [kzM0], cseries_kzM0 A B hz'] at g
    rw [g]
    congr 1
    simp only [hM]
    rw [sub_eq_add_neg, ← neg_smul, show (1 : ℂ) - z = -(z - 1) by ring, div_neg, neg_neg,
      div_eq_mul_inv]
  have hSan : AnalyticAt ℂ (cseries H₀) 0 := by
    have : DifferentiableOn ℂ (cseries H₀) (Metric.ball 0 1) := fun z hz =>
      (hSd z (by simpa using hz)).differentiableAt.differentiableWithinAt
    exact this.analyticOnNhd Metric.isOpen_ball 0 (Metric.mem_ball_self one_pos)
  have hMc : ContinuousAt M 0 := by
    have : ContinuousAt (fun z : ℂ => z * (z - 1)⁻¹) 0 :=
      continuousAt_id.mul ((continuousAt_id.sub continuousAt_const).inv₀ (by norm_num))
    exact continuousAt_const.add (this.smul continuousAt_const)
  have hM0 : M 0 = A := by simp [hM]
  have hK0 : K 0 = cseries H₀ 0 := by
    simp [hK, cseries_zero, cpowA, h0, h₀]
  have hKS := eventuallyEq_of_gauge hinj (hKan 0 (Metric.mem_ball_self (by norm_num))) hSan
    hMc hM0 hKe hHe hK0
  -- a common point in `T`
  obtain ⟨ε, hε, hεb⟩ := Metric.mem_nhds_iff.mp hKS
  set δ : ℝ := min ε (1 / 4) / 2 with hδdef
  have hδ : 0 < δ := by positivity
  have hδε : δ < ε := by
    have := min_le_left ε (1 / 4); simp only [hδdef]; linarith
  have hδ4 : δ < 1 / 4 := by
    have := min_le_right ε (1 / 4); simp only [hδdef]; linarith
  set c : ℂ := (δ : ℂ) * Complex.I with hc
  have hcn : ‖c‖ = δ := by simp [hc, abs_of_pos hδ]
  have hcim : 0 < c.im := by simp [hc, hδ]
  have hcT : c ∈ T := by
    refine ⟨⟨hcim, ?_⟩, ?_⟩
    · rw [Metric.mem_ball, dist_zero_right, hcn]; linarith
    · show c.re < 1 / 2; simp [hc]
  have hKc : K c = cseries H₀ c := hεb (by
    rw [Metric.mem_ball, dist_zero_right, hcn]; exact hδε)
  refine eqOn_of_convex convex_T ?_ (isKZSolOn_pullback A B H h0 hH) ?_ hcT ?_
  · intro z hz
    have hz0 := ne_zero_of_im_pos hz.1.1
    have hz1 := ne_one_of_im_pos hz.1.1
    exact (((continuousAt_id.inv₀ hz0).smul continuousAt_const).add
      (((continuousAt_id.sub continuousAt_const).inv₀ (sub_ne_zero.mpr hz1)).smul
        continuousAt_const)).continuousWithinAt
  · intro z hz
    have hslit : z ∈ Complex.slitPlane := Complex.mem_slitPlane_iff.mpr (Or.inr hz.1.1.ne')
    exact (isKZSolOn_G₀ A B H₀ h₀ hH₀).mul_const E z ⟨by simpa using hz.1.2, hslit⟩
  · show G₁ A H (rho (rho c)) = G₀ A H₀ c * E
    rw [hXK c hcim, hKc]; simp only [G₀, mul_assoc]

end QOU.KZ.KZHalfMonodromy


