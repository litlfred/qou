import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.ContourSum.SumInterpCEq
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.Laplace.LaplaceComplexPhase
import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.NearSaddle.ExistsSaddle

/-!
# The bounds for a small parameter: `exists_smallData`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `exists_smallData`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.MurakamiYokota

/-- **The data of a small `u`**: the growth rate is largest at the saddle point, on the whole
contour, in the quantitative form needed below. -/
structure SmallData (u : ℂ) (δ : ℝ) : Prop where
  pos : 0 < u.re
  small : ‖u‖ ≤ 1 / 10
  re_le : |(saddle u).re| ≤ u.re / 7
  im_mem : |(saddle u).im - 5 * Real.pi / 3| ≤ 1 / 10
  far : ∀ x y : ℝ, |x| ≤ u.re → 0 ≤ y → y ≤ 5 * Real.pi / 2 → 1 / 10 ≤ |y - 5 * Real.pi / 3| →
    rateC u (x + y * I) ≤ rateC u (saddle u) - δ
  quad : ∀ y : ℝ, 0 ≤ y → y ≤ 5 * Real.pi / 2 →
    rateC u ((saddle u).re + y * I) ≤ rateC u (saddle u) - δ * (y - (saddle u).im) ^ 2
  right : ∀ y : ℝ, |y - 5 * Real.pi / 3| ≤ 1 / 10 →
    rateC u (u.re + y * I) ≤ rateC u (saddle u) + u.re / 20
  second_pos : 0 < (expoDD u (saddle u) / xiC u).re
  second : Tendsto (fun y : ℝ =>
    (expoC u ((saddle u).re + y * I) / xiC u - expoC u (saddle u) / xiC u) /
      ((y - (saddle u).im) ^ 2 : ℝ)) (𝓝[≠] (saddle u).im)
        (𝓝 (-(expoDD u (saddle u) / xiC u / 2)))

/-- Every small `u` with positive real part has such data. -/
theorem exists_smallData : ∃ ε : ℝ, 0 < ε ∧ ∀ u : ℂ, ‖u‖ < ε → 0 < u.re →
    ∃ δ : ℝ, 0 < δ ∧ SmallData u δ := by
  have hpi := Real.pi_gt_three
  have hpi' := Real.pi_lt_d2
  obtain ⟨ε₁, η, hε₁, hη, hη1, h1⟩ := exists_saddle
  obtain ⟨ε₂, δ, hε₂, hδ, h2⟩ := exists_gap hη
  obtain ⟨ε₃, hε₃, h3⟩ := exists_near (half_pos hδ)
  obtain ⟨ε₄, hε₄, h4⟩ := exists_phiC_bound hε₃
  refine ⟨min ε₁ (min ε₂ (min ε₃ (min ε₄ (1 / 10)))), by positivity, fun u hu ha => ?_⟩
  simp only [lt_min_iff] at hu
  obtain ⟨u1, u2, u3, u4, u5⟩ := hu
  obtain ⟨p1, p2, p3, p4, p5, p6⟩ := h1 u u1 ha
  have hrw : ∀ x y : ℝ, ((x : ℂ) + y * I).re = x ∧ ((x : ℂ) + y * I).im = y := fun x y => by simp
  have him : |(saddle u).im - 5 * Real.pi / 3| ≤ η := by
    have := (abs_im_le_norm (saddle u - topPoint)).trans p2.le
    simpa [topPoint] using this
  have hx : |(saddle u).re| ≤ u.re := p1.trans (by linarith)
  have hH : topRate - δ / 2 < rateC u (saddle u) := by
    refine h3 u _ u3 hx ?_
    have : saddle u - (5 * Real.pi / 3 : ℝ) * I = phiC u + (Real.pi / 3 : ℝ) * I := by
      rw [saddle]; push_cast; ring
    rw [this]; exact (h4 u u4 ha).2
  have hfar : ∀ x y : ℝ, |x| ≤ u.re → 0 ≤ y → y ≤ 5 * Real.pi / 2 → η ≤ |y - 5 * Real.pi / 3| →
      rateC u (x + y * I) ≤ rateC u (saddle u) - δ / 2 := fun x y a1 a2 a3 a4 => by
    have := h2 u (x + y * I) u2 (by rw [(hrw x y).1]; exact a1)
      (by rw [(hrw x y).2]; exact ⟨a2, a3⟩) (by rw [(hrw x y).2]; exact a4)
    linarith
  obtain ⟨i1, i2⟩ := abs_le.1 him
  refine ⟨min (δ / 200) (1 / 10), by positivity, ha, u5.le, p1, him.trans hη1, ?_, ?_, ?_,
    by linarith, p6⟩
  · intro x y a1 a2 a3 a4
    have := hfar x y a1 a2 a3 (hη1.trans a4)
    have : min (δ / 200) (1 / 10) ≤ δ / 200 := min_le_left _ _
    linarith
  · intro y a1 a2
    rcases le_total (|y - 5 * Real.pi / 3|) η with g | g
    · have := p3 y g
      have := mul_le_mul_of_nonneg_right (min_le_right (δ / 200) (1 / 10))
        (sq_nonneg (y - (saddle u).im))
      linarith
    · have := hfar _ y hx a1 a2 g
      have k1 := mul_le_mul_of_nonneg_right (min_le_left (δ / 200) (1 / 10))
        (sq_nonneg (y - (saddle u).im))
      have k2 : (y - (saddle u).im) ^ 2 ≤ 100 := by
        have : |y - (saddle u).im| ≤ 10 := abs_le.2 ⟨by linarith, by linarith⟩
        nlinarith [abs_nonneg (y - (saddle u).im), sq_abs (y - (saddle u).im)]
      nlinarith
  · intro y a1
    rcases le_total (|y - 5 * Real.pi / 3|) η with g | g
    · exact p4 y g
    · obtain ⟨j1, j2⟩ := abs_le.1 a1
      have := hfar u.re y (abs_of_pos ha).le (by linarith) (by linarith) g
      linarith

end MathlibExt.MurakamiYokota
