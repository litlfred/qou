import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitFormula.EvenPeriodicTendstoRat

/-!
# Resurgence of partial theta series: the limit formula at a rational point

A step of `Theorem12`.

Archimedean step: T2 EvenPeriodic.limit_formula
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **The limit formula at a rational point.** -/
theorem EvenPeriodic.limit_formula (h : EvenPeriodic N g) {r : ℚ} (hr : r ≠ 0) {S : ℂ}
    (hS : Tendsto (fun t : ℝ => partialTheta g (r + I * t)) (𝓝[>] 0) (𝓝 S)) :
    ∃ T : ℂ, (∀ δ : ℝ, 0 < δ → Tendsto (fun u => partialTheta (PartialTheta.four N g)
        ((flipRat N r : ℚ) + u)) (𝓝[sector δ] 0) (𝓝 T)) ∧
      S = 2 / medConst (-3 / 2) * ray (theta g) (-1 / 2) (-3 / 2) (π / 2) r -
        1 / (2 * Real.sqrt 2 * N ^ 2) * (1 / (I * r)) ^ (3 / 2 : ℂ) * T := by
  have hrc : (r : ℂ) ≠ 0 := by exact_mod_cast hr
  have hrr : (r : ℝ) ≠ 0 := by exact_mod_cast hr
  have hrr' : ((r : ℝ) : ℂ) = r := by push_cast; rfl
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast h.pos.ne'
  have h20 : (Real.sqrt 2 : ℂ) ≠ 0 := by
    have : (0 : ℝ) < Real.sqrt 2 := by positivity
    exact_mod_cast this.ne'
  set A := 2 / medConst (-3 / 2) * ray (theta g) (-1 / 2) (-3 / 2) (π / 2) r with hA
  have h1 : Tendsto (fun u : ℂ => (r : ℂ) + u) (𝓝 0) (𝓝 (r : ℂ)) := by
    have : Continuous fun u : ℂ => (r : ℂ) + u := by fun_prop
    simpa using this.tendsto 0
  have tA : Tendsto (fun u : ℂ => 2 / medConst (-3 / 2) *
      ray (theta g) (-1 / 2) (-3 / 2) (π / 2) (r + u)) (𝓝 0) (𝓝 A) := by
    have h2 := tendsto_ray_real h.rayDecay (-1 / 2) (q := 3 / 2) (by norm_num) hrr
    rw [hrr', show (-(3 / 2) : ℝ) = -3 / 2 by norm_num] at h2
    exact (h2.comp h1).const_mul _
  have hIr : (1 / (I * r) : ℂ) ∈ slitPlane := by
    right
    have : (1 / (I * r) : ℂ) = ((-(r : ℝ)⁻¹ : ℝ) : ℂ) * I := by
      push_cast; rw [one_div, mul_inv, inv_I]; ring
    rw [this, im_ofReal_mul, I_im, mul_one]
    exact neg_ne_zero.2 (inv_ne_zero hrr)
  have tP : Tendsto (fun u : ℂ => (1 / (I * (r + u))) ^ (3 / 2 : ℂ)) (𝓝 0)
      (𝓝 ((1 / (I * r)) ^ (3 / 2 : ℂ))) := by
    have h2 : ContinuousAt (fun w : ℂ => (1 / (I * w)) ^ (3 / 2 : ℂ)) r :=
      ContinuousAt.cpow (f := fun w : ℂ => 1 / (I * w))
        (continuousAt_const.div (by fun_prop) (by simp [hrc])) continuousAt_const hIr
    exact h2.tendsto.comp h1
  have hP0 : (1 / (I * r) : ℂ) ^ (3 / 2 : ℂ) ≠ 0 := by
    rw [Ne, cpow_eq_zero_iff]; push_neg; intro h2; simp [hrc] at h2
  set T := (A - S) * (2 * Real.sqrt 2 * N ^ 2) / (1 / (I * r)) ^ (3 / 2 : ℂ) with hT
  -- the transformed series along the image of the vertical direction
  have hre : ∀ᶠ u : ℂ in 𝓝 0, ((r : ℂ) + u).re ≠ 0 := by
    have h2 : Tendsto (fun u : ℂ => ((r : ℂ) + u).re) (𝓝 0) (𝓝 (r : ℝ)) := by
      have := (continuous_re.tendsto _).comp h1
      rwa [← hrr', ofReal_re] at this
    exact h2.eventually (isOpen_ne.mem_nhds hrr)
  have t1 : Tendsto (fun u : ℂ => partialTheta (PartialTheta.four N g) (flipPoint N (r + u)))
      (𝓝[sector (1 / 2)] 0) (𝓝 T) := by
    have h2 := (((tA.mono_left nhdsWithin_le_nhds).sub (h.tendsto_rat r hS (δ := 1 / 2)
      (by norm_num))).mul_const (2 * Real.sqrt 2 * N ^ 2 : ℂ)).div
        (tP.mono_left nhdsWithin_le_nhds) hP0
    refine h2.congr' ?_
    have hP1 := tP.eventually (isOpen_ne.mem_nhds hP0)
    filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hre, nhdsWithin_le_nhds hP1] with u hu
        h3 h4
    have him : 0 < ((r : ℂ) + u).im := by
      rw [← hrr', add_im, ofReal_im, zero_add]; exact sector_im (by norm_num) hu
    simp only [Pi.div_apply]
    rw [h.partialTheta_dual him h3]
    have h4' : (1 / (I * (r + u)) : ℂ) ^ (3 / 2 : ℂ) ≠ 0 := h4
    generalize (1 / (I * (r + u)) : ℂ) ^ (3 / 2 : ℂ) = P at *
    field_simp; ring
  have hfr : flipRat N r ≠ 0 := by
    have : (N : ℚ) ≠ 0 := by exact_mod_cast h.pos.ne'
    unfold flipRat; exact div_ne_zero (by norm_num) (by positivity)
  have t2 : Tendsto (fun t : ℝ => partialTheta (PartialTheta.four N g) ((flipRat N r : ℚ) + I * t))
      (𝓝[>] 0) (𝓝 T) := by
    have h2 := flip_sector (N := N) h.pos (r := (flipRat N r : ℝ)) (by exact_mod_cast hfr) one_pos
    have h3 := t1.comp (h2.comp (tendsto_vertical le_rfl))
    refine h3.congr fun t => ?_
    have hcast : ((flipRat N r : ℚ) : ℂ) = flipPoint N r := by
      rw [flipRat, flipPoint]; push_cast; rfl
    have e1 : (((flipRat N r : ℝ)) : ℂ) = flipPoint N r := by rw [← hcast]; push_cast; rfl
    have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast h.pos.ne'
    have flip_flip : ∀ w : ℂ, flipPoint N (flipPoint N w) = w := fun w => by
      rcases eq_or_ne w 0 with rfl | hw
      · simp [flipPoint]
      rw [flipPoint, flipPoint]; field_simp
    simp only [Function.comp_apply]
    rw [e1, flip_flip, add_sub_cancel, flip_flip, hcast]
  refine ⟨T, fun δ hδ => h.four.tendsto_rat _ t2 hδ, ?_⟩
  rw [hT]; field_simp; ring

end MathlibExt.PartialTheta
