import QOU.Transcendental.MathlibExt.FigureEightGrowth.Edges.HorizontalEdges

/-!
# Three edges are negligible: `right_exponent`

A step of `Edges`.

Archimedean step: T3 right_exponent
-/

set_option autoImplicit false

open Complex Filter Topology Set
open QOU.MathlibExt (cLiTwo cLiTwo_one)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

theorem right_exponent (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) {s : ℝ}
    (hs : s ∈ Icc 0 (2 * Real.pi)) (ε : ℝ) :
    (u ^ 3 + 4 * Real.pi ^ 2 * u) / 2 +
      ((u * ((2 * u : ℝ) + s * I) + cLiTwo (exp (-((2 * u : ℝ) + s * I : ℂ) - u)) +
        cLiTwo (exp (u - ((2 * u : ℝ) + s * I : ℂ))) + Real.pi ^ 2 / 6) * conj (xiOf u)).re + ε +
      -(8 * Real.pi ^ 2 * u - 2 * Real.pi * u * s) ≤
    2 * Real.pi * growthG u (2 * Real.pi - saddleAngle u) - Real.pi ^ 2 * u / 2 + ε := by
  have hpi := Real.pi_pos
  have hpi3 := Real.pi_gt_three
  have hM := growthG_max_gt hu hu1
  have hs2 := sq_lt_two hu hu1
  -- the exponent
  set L1 := cLiTwo (exp (-((2 * u : ℝ) + s * I : ℂ) - u)) with hL1
  set L2 := cLiTwo (exp (u - ((2 * u : ℝ) + s * I : ℂ))) with hL2
  have e : ((u * ((2 * u : ℝ) + s * I) + L1 + L2 + Real.pi ^ 2 / 6) * conj (xiOf u)).re =
      2 * u ^ 3 + 2 * Real.pi * u * s + u * (L1.re + L2.re + Real.pi ^ 2 / 6) +
        2 * Real.pi * (L1.im + L2.im) := by
    have e3 : (Real.pi ^ 2 / 6 : ℂ) = ((Real.pi ^ 2 / 6 : ℝ) : ℂ) := by push_cast; rfl
    rw [e3]; generalize Real.pi ^ 2 / 6 = P; simp [xiOf]; ring
  rw [e]
  have c1 : exp (-((2 * u : ℝ) + s * I : ℂ) - u) = conj (exp (-(3 * u : ℝ) + s * I)) := by
    rw [← Complex.exp_conj]; congr 1
    simp only [map_add, map_mul, map_neg, Complex.conj_ofReal, Complex.conj_I]; push_cast; ring
  have c2 : exp (u - ((2 * u : ℝ) + s * I : ℂ)) = conj (exp (-u + s * I)) := by
    rw [← Complex.exp_conj]; congr 1
    simp only [map_add, map_mul, map_neg, Complex.conj_ofReal, Complex.conj_I]; push_cast; ring
  have n1 : L1.re ≤ Real.pi ^ 2 / 6 := (re_le_norm _).trans (norm_cLiTwo_le (by
    rw [norm_exp, Real.exp_le_one_iff]; simp; linarith))
  have n2 : L2.re ≤ Real.pi ^ 2 / 6 := (re_le_norm _).trans (norm_cLiTwo_le (by
    rw [norm_exp, Real.exp_le_one_iff]; simp; linarith))
  have i1 : L1.im = -(cLiTwo (exp (-(3 * u : ℝ) + s * I))).im := by
    rw [hL1, c1, cLiTwo_conj, Complex.conj_im]
  have i2 : L2.im = -(cLiTwo (exp (-u + s * I))).im := by rw [hL2, c2, cLiTwo_conj, Complex.conj_im]
  have im_bound : 2 * Real.pi * (L1.im + L2.im) + 2 * Real.pi * u * s ≤
      2 * Real.pi * growthG u (2 * Real.pi - saddleAngle u) := by
    rcases le_total s Real.pi with h | h
    · have j1 := im_cLiTwo_nonneg hs.1 h (a := 3 * u) (by linarith)
      have j2 := im_cLiTwo_nonneg hs.1 h hu
      rw [i1, i2]
      have j3 : u * s ≤ u * (2 * Real.pi) := mul_le_mul_of_nonneg_left hs.2 hu.le
      have : L1.im + L2.im ≤ 0 := by rw [i1, i2]; linarith
      nlinarith
    · -- pass to the angle `2π - s`
      have c3 : ∀ a : ℝ, (cLiTwo (exp (-a + s * I))).im = -(cLiTwo
          (exp (-a + (2 * Real.pi - s : ℝ) * I))).im := by
        intro a
        have : exp (-a + s * I) = conj (exp (-a + (2 * Real.pi - s : ℝ) * I)) := by
          rw [← Complex.exp_conj, show conj (-a + (2 * Real.pi - s : ℝ) * I : ℂ) =
            (-a + s * I) - 2 * Real.pi * I by
              simp only [map_add, map_mul, map_neg, Complex.conj_ofReal, Complex.conj_I]
              push_cast; ring, Complex.exp_periodic.sub_eq]
        rw [this, cLiTwo_conj, Complex.conj_im]
      have j1 := im_cLiTwo_anti (φ := 2 * Real.pi - s) (by linarith [hs.2]) (by linarith) hu
        (show u ≤ 3 * u by linarith)
      have j3 : growthG u s ≤ growthG u (2 * Real.pi - saddleAngle u) := by
        rcases eq_or_ne s (2 * Real.pi - saddleAngle u) with h | h
        · rw [h]
        · exact (growthG_lt hu hu1 hs.1 hs.2 h).le
      unfold growthG at j3 ⊢
      have j4 : L1.im + L2.im + u * s ≤ u * s - 2 * (cLiTwo (exp (-u + s * I))).im := by
        rw [i1, i2, c3 (3 * u), c3 u]; linarith
      have := mul_le_mul_of_nonneg_left (j4.trans j3) (show 0 ≤ 2 * Real.pi by positivity)
      linarith
  have m1 : u * (L1.re + L2.re + Real.pi ^ 2 / 6) ≤ u * (Real.pi ^ 2 / 2) :=
    mul_le_mul_of_nonneg_left (by linarith) hu.le
  have m2 : u ^ 3 ≤ 2 * u := by nlinarith
  have m3 : 9 * u ≤ Real.pi ^ 2 * u := mul_le_mul_of_nonneg_right (by nlinarith) hu.le
  have m4 : 2 * Real.pi * u * s ≤ 2 * Real.pi * u * (2 * Real.pi) :=
    mul_le_mul_of_nonneg_left hs.2 (by positivity)
  nlinarith

end MathlibExt.FigureEightGrowth
