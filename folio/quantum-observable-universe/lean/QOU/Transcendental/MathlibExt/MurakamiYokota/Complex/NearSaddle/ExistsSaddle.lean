import QOU.Transcendental.MathlibExt.MurakamiYokota.Complex.NearSaddle.ExpoDSaddle

/-!
# The growth rate near the saddle point: `exists_saddle`

One step towards the theorem of Murakami and Yokota on the figure-eight knot for complex parameters;
see `MurakamiYokota/Complex.lean`.

Archimedean step: T3 `exists_saddle`
-/

set_option autoImplicit false

open Complex Filter Topology Set
open MathlibExt.FigureEightGrowth
open QOU.MathlibExt (cLiTwo)

namespace MathlibExt.MurakamiYokota

/-- **The growth rate near the saddle point**, for small `u` with positive real part. -/
theorem exists_saddle : ∃ ε η : ℝ, 0 < ε ∧ 0 < η ∧ η ≤ 1 / 10 ∧ ∀ u : ℂ, ‖u‖ < ε → 0 < u.re →
    |(saddle u).re| ≤ u.re / 7 ∧ ‖saddle u - topPoint‖ < η ∧
    (∀ y : ℝ, |y - 5 * Real.pi / 3| ≤ η → rateC u ((saddle u).re + y * I) ≤
      rateC u (saddle u) - 1 / 10 * (y - (saddle u).im) ^ 2) ∧
    (∀ y : ℝ, |y - 5 * Real.pi / 3| ≤ η →
      rateC u (u.re + y * I) ≤ rateC u (saddle u) + u.re / 20) ∧
    1 / 5 ≤ (expoDD u (saddle u) / xiC u).re ∧
    Tendsto (fun y : ℝ => (expoC u ((saddle u).re + y * I) / xiC u - expoC u (saddle u) / xiC u) /
      ((y - (saddle u).im) ^ 2 : ℝ)) (𝓝[≠] (saddle u).im)
        (𝓝 (-(expoDD u (saddle u) / xiC u / 2))) := by
  obtain ⟨r, hr, hloc⟩ := exists_local
  set η := min (r / 4) (1 / 10) with hη
  have hη0 : 0 < η := lt_min (by positivity) (by norm_num)
  have hηr : η ≤ r / 4 := min_le_left _ _
  obtain ⟨ε, hε, hphi⟩ := exists_phiC_bound hη0
  refine ⟨min ε (min (r / 4) 1), η, by positivity, hη0, min_le_right _ _, fun u hu ha => ?_⟩
  have hu1 : ‖u‖ < ε := hu.trans_le (min_le_left _ _)
  have hu2 : ‖u‖ < r / 4 := hu.trans_le ((min_le_right _ _).trans (min_le_left _ _))
  have hu3 : ‖u‖ ≤ 1 := (hu.trans_le ((min_le_right _ _).trans (min_le_right _ _))).le
  have hau : u.re ≤ ‖u‖ := re_le_norm u
  obtain ⟨p1, p2⟩ := hphi u hu1 ha
  have hre : (saddle u).re = (phiC u).re := by simp [saddle]
  have hx : |(saddle u).re| ≤ u.re / 7 := by rw [hre]; exact p1
  have hs : ‖saddle u - topPoint‖ < η := by
    have : saddle u - topPoint = phiC u + (Real.pi / 3 : ℝ) * I := by
      rw [saddle, topPoint]; push_cast; ring
    rw [this]; exact p2
  have hξ := xiC_ne_zero hu3
  have him : |(saddle u).im - 5 * Real.pi / 3| ≤ η := by
    have := (abs_im_le_norm (saddle u - topPoint)).trans hs.le
    simpa [topPoint] using this
  have hnear : ∀ x y : ℝ, |x| ≤ u.re → |y - 5 * Real.pi / 3| ≤ η →
      ‖((x : ℂ) + y * I) - topPoint‖ < r := fun x y h1 h2 => by
    have e : ((x : ℂ) + y * I) - topPoint = (x : ℂ) + ((y - 5 * Real.pi / 3 : ℝ) : ℂ) * I := by
      rw [topPoint]; push_cast; ring
    rw [e]
    refine (norm_add_le _ _).trans_lt ?_
    rw [norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Complex.norm_real,
      Real.norm_eq_abs, Real.norm_eq_abs]
    linarith
  have hu4 : ‖u‖ < r := by linarith
  set x₀ := (saddle u).re with hx₀
  set y₀ := (saddle u).im with hy₀
  have hw0 : (x₀ : ℂ) + y₀ * I = saddle u := Complex.re_add_im _
  have hxu : |x₀| ≤ u.re := hx.trans (by linarith)
  have hxu' : |x₀| < u.re := hx.trans_lt (by linarith)
  have hD0 : expoD u (saddle u) = 0 := by
    have h := hloc u _ hu4 (hw0 ▸ hnear x₀ y₀ hxu him)
    exact expoD_saddle h.1 h.2.1 h.2.2.1
  have hline : ∀ y : ℝ, HasDerivAt (fun y : ℝ => (x₀ : ℂ) + y * I) I y := fun y => by
    simpa using ((Complex.ofRealCLM.hasDerivAt (x := y)).mul_const I).const_add (x₀ : ℂ)
  have g1 : ∀ y : ℝ, HasDerivAt (fun y : ℝ => expoC u (x₀ + y * I) / xiC u)
      (expoD u (x₀ + y * I) * I / xiC u) y := fun y =>
    ((hasDerivAt_expoC (w := x₀ + y * I) (by simpa using hxu')).scomp_of_eq y (hline y) rfl
      |>.congr_deriv (by rw [smul_eq_mul, mul_comm])).div_const _
  have g2 : ∀ y : ℝ, |y - 5 * Real.pi / 3| ≤ η → HasDerivAt
      (fun y : ℝ => expoD u (x₀ + y * I) * I / xiC u) (-(expoDD u (x₀ + y * I) / xiC u)) y :=
    fun y hy => by
      have h := hloc u _ hu4 (hnear x₀ y hxu hy)
      refine ((((hasDerivAt_expoD h.1 h.2.1).scomp_of_eq y (hline y) rfl).mul_const I).div_const
        (xiC u)).congr_deriv ?_
      rw [smul_eq_mul]
      linear_combination expoDD u (x₀ + y * I) / xiC u * I_sq
  have hIcc : ∀ y : ℝ, y ∈ Icc (5 * Real.pi / 3 - η) (5 * Real.pi / 3 + η) ↔
      |y - 5 * Real.pi / 3| ≤ η := fun y => by
    rw [abs_le, mem_Icc]; constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  have quad : ∀ y : ℝ, |y - 5 * Real.pi / 3| ≤ η → rateC u (x₀ + y * I) ≤
      rateC u (saddle u) - 1 / 10 * (y - y₀) ^ 2 := fun y hy => by
    have reD : ∀ {f : ℝ → ℂ} {f' : ℂ} {y : ℝ}, HasDerivAt f f' y →
        HasDerivAt (fun y => (f y).re) f'.re y := fun h =>
      (Complex.reCLM.hasFDerivAt.comp_hasDerivAt _ h)
    have h := quad_bound (f := fun y : ℝ => (expoC u (x₀ + y * I) / xiC u).re)
      (f' := fun y : ℝ => (expoD u (x₀ + y * I) * I / xiC u).re)
      (f'' := fun y : ℝ => (-(expoDD u (x₀ + y * I) / xiC u)).re) (m := 1 / 5)
      ((hIcc y₀).2 him) (fun y _ => reD (g1 y)) (fun y hy => reD (g2 y ((hIcc y).1 hy)))
      (by simp only [hw0, hD0]; simp)
      (fun y hy => by
        beta_reduce
        rw [Complex.neg_re]
        exact neg_le_neg (hloc u _ hu4 (hnear x₀ y hxu ((hIcc y).1 hy))).2.2.2.2)
      ((hIcc y).2 hy)
    simp only [hw0] at h
    unfold rateC
    linarith
  refine ⟨hx, hs, quad, fun y hy => ?_, ?_, ?_⟩
  · have hq := quad y hy
    have hxa := (abs_le.1 hx).1
    have hxl : x₀ ≤ u.re := (abs_le.1 hxu).2
    have k := norm_image_sub_le_of_norm_deriv_right_le_segment
      (f := fun x : ℝ => expoC u (x + y * I) / xiC u)
      (f' := fun x : ℝ => expoD u (x + y * I) / xiC u) (a := x₀) (b := u.re) (C := 1 / 40)
      (by
        refine ContinuousOn.div_const ?_ _
        refine continuousOn_expoC.comp (f := fun x : ℝ => (u, (x : ℂ) + y * I)) (by fun_prop) ?_
        intro x hx
        refine ⟨hu3, ?_⟩
        simp only [Complex.add_re, Complex.ofReal_re, Complex.mul_re, Complex.I_re, mul_zero,
          Complex.ofReal_im, Complex.I_im, mul_one, sub_self, add_zero]
        exact abs_le.2 ⟨by linarith [hx.1], hx.2⟩)
      (fun x hx => by
        have hl : HasDerivAt (fun x : ℝ => (x : ℂ) + y * I) 1 x := by
          simpa using (Complex.ofRealCLM.hasDerivAt (x := x)).add_const ((y : ℂ) * I)
        have hlt : |((x : ℂ) + y * I).re| < u.re := by
          simp only [Complex.add_re, Complex.ofReal_re, Complex.mul_re, Complex.I_re, mul_zero,
            Complex.ofReal_im, Complex.I_im, mul_one, sub_self, add_zero]
          exact abs_lt.2 ⟨by linarith [hx.1], hx.2⟩
        exact (((hasDerivAt_expoC hlt).scomp_of_eq x hl rfl |>.congr_deriv
          (one_smul _ _)).div_const _).hasDerivWithinAt)
      (fun x hx => (hloc u _ hu4 (hnear x y
        (abs_le.2 ⟨by linarith [hx.1], hx.2.le⟩) hy)).2.2.2.1) u.re ⟨hxl, le_rfl⟩
    have k2 := (re_le_norm _).trans k
    rw [Complex.sub_re] at k2
    unfold rateC at hq ⊢
    nlinarith [sq_nonneg (y - y₀)]
  · exact (hloc u _ hu4 (hw0 ▸ hnear x₀ y₀ hxu him)).2.2.2.2
  · have h := second_order (Eventually.of_forall g1) (g2 y₀ him) (by simp only [hw0, hD0]; simp)
    simp only [hw0] at h
    rwa [neg_div] at h

end MathlibExt.MurakamiYokota
