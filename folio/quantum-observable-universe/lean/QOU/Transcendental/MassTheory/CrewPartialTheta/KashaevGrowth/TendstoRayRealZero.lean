import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitAtZero

/-!
# The vertical ray integral of a partial theta series near `0`, on the real axis

A step of `KashaevGrowth`.

Archimedean step: T2 EvenPeriodic.tendsto_ray_real_zero
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The integral along the vertical ray, at a real point which tends to `0`, has the limit of the partial theta series at `0`. -/
theorem EvenPeriodic.tendsto_ray_real_zero (h : EvenPeriodic N g) {L : ℂ}
    (hL : Tendsto (fun y : ℝ => partialTheta g (I * y)) (𝓝[>] 0) (𝓝 L)) :
    Tendsto (fun x : ℝ => 2 / medConst (-3 / 2) * ray (theta g) (-1 / 2) (-3 / 2) (π / 2) x) (𝓝[>] 0) (𝓝 L) := by
  have hπ := Real.pi_pos
  have e : ∀ β, 0 < β → β < π → ray (theta g) (-1 / 2) 0 β 0 = moment (theta g) (-3 / 2) 0 := fun β h2 h3 => by
    have := ray_eq_moment h.rayDecay (-3 / 2) 0 h2 h3
    rwa [show (-3 / 2 + 1 - (0 : ℕ) : ℝ) = -1 / 2 by norm_num] at this
  have hs : 0 < Real.sin (π / 4) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hS : ∀ y : ℝ, 0 < y → (I * y : ℂ) ≠ 0 ∧ (I * y : ℂ).arg = π / 2 := fun y hy =>
    ⟨by simp [hy.ne'], by rw [mul_comm, arg_real_mul _ hy, arg_I]⟩
  have hm : Tendsto (fun y : ℝ => (I * y : ℂ)) (𝓝[>] 0) (𝓝[{w | w ≠ 0 ∧ w.arg = π / 2}] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, eventually_nhdsWithin_of_forall fun y hy => hS y hy⟩
    have : Continuous fun t : ℝ => I * (t : ℂ) := by fun_prop
    simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
  have t1 := (tendsto_ray_zero h.rayDecay (-1 / 2) (q := 3 / 2) (β := π / 4) (by norm_num) (by linarith) (by linarith) hs
    (S := {w | w ≠ 0 ∧ w.arg = π / 2}) fun w hw => ⟨hw.1, by
      rw [hw.2, show π / 2 - π / 4 = π / 4 by ring]; exact le_abs_self _⟩).comp hm
  have t2 := (tendsto_ray_zero h.rayDecay (-1 / 2) (q := 3 / 2) (β := 3 * π / 4) (by norm_num) (by linarith) (by linarith) hs
    (S := {w | w ≠ 0 ∧ w.arg = π / 2}) fun w hw => ⟨hw.1, by
      rw [hw.2, show π / 2 - 3 * π / 4 = -(π / 4) by ring, Real.sin_neg, abs_neg]; exact le_abs_self _⟩).comp hm
  rw [e _ (by linarith) (by linarith)] at t1 t2
  have t3 := (t1.add t2).const_mul (medConst (-3 / 2))⁻¹
  have hL' : L = (medConst (-3 / 2))⁻¹ * (moment (theta g) (-3 / 2) 0 + moment (theta g) (-3 / 2) 0) := by
    refine tendsto_nhds_unique hL (t3.congr' (eventually_nhdsWithin_of_forall fun y hy => ?_))
    have hy' : 0 < y := hy
    simp only [Function.comp_apply]
    rw [h.partialTheta_eq_rays (w := I * y) (by simpa using hy') (b₁ := π / 4) (b₂ := 3 * π / 4) (by linarith)
      (by rw [(hS y hy').2]; linarith) (by rw [(hS y hy').2]; linarith) (by linarith), show (-(3 / 2) : ℝ) = -3 / 2 by norm_num]
  have hx : Tendsto (fun x : ℝ => (x : ℂ)) (𝓝[>] 0) (𝓝[{w | w ≠ 0 ∧ w.arg = 0}] 0) := by
    refine tendsto_nhdsWithin_iff.2 ⟨?_, eventually_nhdsWithin_of_forall fun x hx => ?_⟩
    · simpa using (continuous_ofReal.tendsto 0).mono_left nhdsWithin_le_nhds
    · have hx' : 0 < x := hx
      exact ⟨by simp [hx'.ne'], arg_ofReal_of_nonneg hx'.le⟩
  have t4 := (tendsto_ray_zero h.rayDecay (-1 / 2) (q := 3 / 2) (β := π / 2) (c := 1) (by norm_num) (by linarith) (by linarith) one_pos
    (S := {w | w ≠ 0 ∧ w.arg = 0}) fun w hw => ⟨hw.1, by
      rw [hw.2, zero_sub, Real.sin_neg, Real.sin_pi_div_two, abs_neg, abs_one]⟩).comp hx
  rw [e _ (by linarith) (by linarith), show (-(3 / 2) : ℝ) = -3 / 2 by norm_num] at t4
  have t5 := t4.const_mul (2 / medConst (-3 / 2))
  rw [hL', show (medConst (-3 / 2))⁻¹ * (moment (theta g) (-3 / 2) 0 + moment (theta g) (-3 / 2) 0) =
    2 / medConst (-3 / 2) * moment (theta g) (-3 / 2) 0 by ring]
  exact t5

end MathlibExt.PartialTheta
