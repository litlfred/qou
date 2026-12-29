import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitAtZero.EvenPeriodicPartialThetaEqRays

/-!
# Resurgence of partial theta series: the limit of the partial theta series at 0

A step of `Theorem12`.

Archimedean step: T2 EvenPeriodic.tendsto_partialTheta
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **The limit of the partial theta series at `0`, in every sector.** -/
theorem EvenPeriodic.tendsto_partialTheta (h : EvenPeriodic N g) {δ : ℝ} (h0 : 0 < δ) (h1 : δ ≤ 1) :
    Tendsto (partialTheta g) (𝓝[sector δ] 0) (𝓝 (∑' l, medCoeff N g l)) := by
  set θ := Real.arcsin δ with hθ
  have hθ0 : 0 < θ := Real.arcsin_pos.2 h0
  have hθ1 : θ ≤ π / 2 := Real.arcsin_le_pi_div_two δ
  have hπ := Real.pi_pos
  have hs : 0 < Real.sin (θ / 2) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hsin : ∀ y, θ / 2 ≤ y → y ≤ π - θ / 2 → Real.sin (θ / 2) ≤ Real.sin y := fun y hy hy' => by
    rcases le_or_gt y (π / 2) with h | h
    · exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) h hy
    · rw [← Real.sin_pi_sub y]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)
  have t1 := tendsto_ray_zero h.rayDecay (-1 / 2) (q := 3 / 2) (β := θ / 2) (by norm_num)
    (by linarith) (by linarith) hs (S := sector δ) fun w hw => ⟨hw.1, by
      have := sector_arg h0 h1 hw
      exact (hsin (w.arg - θ / 2) (by linarith [this.1]) (by linarith [this.2])).trans
        (le_abs_self _)⟩
  have t2 := tendsto_ray_zero h.rayDecay (-1 / 2) (q := 3 / 2) (β := π - θ / 2) (by norm_num)
    (by linarith) (by linarith) hs (S := sector δ) fun w hw => ⟨hw.1, by
      have := sector_arg h0 h1 hw
      rw [abs_sub_comm_sin]
      exact (hsin (π - θ / 2 - w.arg) (by linarith [this.2]) (by linarith [this.1])).trans
        (le_abs_self _)⟩
  have e : ∀ β, 0 < β → β < π → ray (theta g) (-1 / 2) 0 β 0 = moment (theta g) (-3 / 2) 0 :=
    fun β h2 h3 => by
      have := ray_eq_moment h.rayDecay (-3 / 2) 0 h2 h3
      rwa [show (-3 / 2 + 1 - (0 : ℕ) : ℝ) = -1 / 2 by norm_num] at this
  rw [e _ (by linarith) (by linarith)] at t1 t2
  have t3 := (t1.add t2).const_mul (medConst (-3 / 2))⁻¹
  have e2 : (medConst (-3 / 2))⁻¹ * (moment (theta g) (-3 / 2) 0 + moment (theta g) (-3 / 2) 0) =
      (∑' l, medCoeff N g l) := by
    have h2 := moment_eq h.dualExp (n := 0) (summable_dualCoeff N g 0)
    have h3 : ∑' m : ℕ, dualCoeff N g m / (I * rate N * m) ^ (0 + 1) =
        ∑' l : ℕ, dualCoeff N g (l * l) / (I * rate N * (l * l : ℕ)) := by
      have hi : Function.Injective fun n : ℕ => n * n := fun a b h => Nat.mul_self_inj.1 h
      simp only [zero_add, pow_one]
      refine (hi.tsum_eq (f := fun m : ℕ => dualCoeff N g m / (I * rate N * m)) fun m hm => ?_).symm
      by_contra h4
      have : m.sqrt * m.sqrt ≠ m := fun h' => h4 ⟨_, h'⟩
      exact hm (by simp [dualCoeff, sq, this])
    rw [h2, h3]
    simp only [Nat.factorial, Nat.cast_one, one_mul]
    rw [← two_mul, ← mul_assoc, ← tsum_mul_left]
    refine tsum_congr fun l => ?_
    rw [← medCoeff_eq h.pos]; ring
  rw [e2] at t3
  refine t3.congr' (eventually_nhdsWithin_of_forall fun w hw => ?_)
  have h2 := sector_arg h0 h1 hw
  rw [h.partialTheta_eq_rays (sector_im h0 hw) (b₁ := θ / 2) (b₂ := π - θ / 2) (by linarith)
    (by linarith [h2.1]) (by linarith [h2.2]) (by linarith), show (-(3 / 2) : ℝ) = -3 / 2 by
        norm_num]

end MathlibExt.PartialTheta
