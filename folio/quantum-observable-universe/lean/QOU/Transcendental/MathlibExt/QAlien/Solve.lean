import QOU.Transcendental.MathlibExt.QAlien.JointSum
import QOU.Transcendental.MathlibExt.QAlien.Resolvent
import QOU.Transcendental.MathlibExt.QDiffSummation.HasSumLaurent


/-!
# A linear `q`-difference equation with the direction as a parameter

Near each direction `c₀` the equation `c^δ Z(q z) - M Z(z) = p(c) V(c, z)` has a solution which is
holomorphic in `c` and in `z ≠ 0`. The denominator `p` vanishes only at resonant directions.

Archimedean step: T1 exists_joint_solution
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set Metric Filter Topology MathlibExt.QDiffSummation

variable {H : Type*} [NormedAddCommGroup H] [NormedSpace ℂ H] [FiniteDimensional ℂ H]

/-- The equation `c^δ Z(q z) - M Z(z) = p(c) V(c, z)` has a solution near `c₀`, holomorphic in both
variables. If `p(c) = 0`, then some `c^δ qⁿ` is an eigenvalue of `M`. -/
theorem exists_joint_solution {q : ℂ} (hq : 1 < ‖q‖) (M : (H →L[ℂ] H)ˣ) {δ : ℤ} (hδ : δ ≠ 0)
    {c₀ : ℂ} (hc₀ : c₀ ≠ 0) {D : Set ℂ} (hD : IsOpen D) (hcD : c₀ ∈ D) {V : ℂ → ℂ → H}
    (hV : Joint D V) :
    ∃ D' ⊆ D, IsOpen D' ∧ c₀ ∈ D' ∧ (0 : ℂ) ∉ D' ∧ ∃ (p : ℂ → ℂ) (Z : ℂ → ℂ → H),
      DifferentiableOn ℂ p D' ∧ Joint D' Z ∧
      (∀ c ∈ D', ∀ z : ℂ, z ≠ 0 →
        c ^ δ • Z c (q * z) - (M : H →L[ℂ] H) (Z c z) = p c • V c z) ∧
      (∀ c ∈ D', p c = 0 → ∃ n : ℤ, ∃ X : H, X ≠ 0 ∧
        (M : H →L[ℂ] H) X = (c ^ δ * q ^ n) • X) ∧
      ∀ᶠ c in 𝓝[≠] c₀, p c ≠ 0 := by
  haveI : CompleteSpace H := FiniteDimensional.complete ℂ H
  have hq0 : q ≠ 0 := norm_pos_iff.1 (one_pos.trans hq)
  obtain ⟨ε, hε, hball, h0, p, T, hp, hT, ⟨C, hC⟩, hTM, hpr, hpe⟩ :=
    exists_resolvent_family hq M hδ hc₀ hD hcD
  have hb : ball c₀ ε ⊆ D := ball_subset_closedBall.trans hball
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hC c₀ (mem_ball_self hε) 0)
  let v : ℂ → ℤ → H := fun c n => laurentCoeff (V c) n
  have hv : ∀ r : ℝ, 0 < r → ∃ C, ∀ c ∈ ball c₀ ε, ∀ n : ℤ, ‖v c n‖ * r ^ n ≤ C := by
    intro r hr
    have hs : ∀ z ∈ sphere (0 : ℂ) r, z ≠ 0 := fun z hz h => by
      rw [h, mem_sphere, dist_self] at hz; exact hr.ne hz
    obtain ⟨B, hB⟩ := ((isCompact_closedBall c₀ ε).prod
      (isCompact_sphere (0 : ℂ) r)).exists_bound_of_continuousOn
        (hV.cont.mono (prod_mono hball hs))
    refine ⟨B, fun c hc n => ?_⟩
    simp only [v]
    rw [laurentCoeff_eq (hV.right c (hb hc)) n hr]
    have h := circleIntegral.norm_two_pi_i_inv_smul_integral_le_of_norm_le_const
      (f := fun z => z ^ (-n - 1) • V c z) (c := 0) (R := r) (C := r ^ (-n - 1) * B) hr.le
      fun z hz => by
        rw [norm_smul, norm_zpow, mem_sphere_zero_iff_norm.1 hz]
        exact mul_le_mul_of_nonneg_left (hB (c, z) ⟨ball_subset_closedBall hc, hz⟩)
          (zpow_nonneg hr.le _)
    refine (mul_le_mul_of_nonneg_right h (zpow_nonneg hr.le _)).trans (le_of_eq ?_)
    rw [show r * (r ^ (-n - 1) * B) * r ^ n = r ^ (1 : ℤ) * r ^ (-n - 1) * r ^ n * B by
      rw [zpow_one]; ring, ← zpow_add₀ hr.ne', ← zpow_add₀ hr.ne',
      show (1 : ℤ) + (-n - 1) + n = 0 by ring, zpow_zero, one_mul]
  obtain ⟨hZ, hZs⟩ := joint_tsum (a := fun c n => T c n (v c n)) isOpen_ball
    (fun n => (hT n).clm_apply (((hV.mono hb).laurentCoeff isOpen_ball n))) fun r hr => by
      obtain ⟨B, hB⟩ := hv r hr
      refine ⟨C * B, fun c hc n => ?_⟩
      refine (mul_le_mul_of_nonneg_right ((T c n).le_of_opNorm_le (hC c hc n) _)
        (zpow_nonneg hr.le _)).trans ?_
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left (hB c hc n) hC0
  refine ⟨ball c₀ ε, hb, isOpen_ball, mem_ball_self hε, fun h => h0 (ball_subset_closedBall h), p,
    _, hp, hZ, fun c hc z hz => ?_, hpr, hpe⟩
  have h1 := ((hZs c hc (q * z) (mul_ne_zero hq0 hz)).const_smul (c ^ δ)).sub
    ((M : H →L[ℂ] H).hasSum (hZs c hc z hz))
  refine h1.unique (((hasSum_laurent (hV.right c (hb hc)) hz).const_smul (p c)).congr_fun
    fun n => ?_)
  have h2 := DFunLike.congr_fun (hTM c n hc) (v c n)
  simp only [ContinuousLinearMap.mul_apply, ContinuousLinearMap.sub_apply,
    ContinuousLinearMap.smul_apply, ContinuousLinearMap.one_apply] at h2
  change _ = p c • z ^ n • v c n
  rw [smul_comm (p c), ← h2, smul_sub, mul_zpow, map_smul, smul_smul, smul_smul]
  congr 2; ring

end MathlibExt.QAlien
