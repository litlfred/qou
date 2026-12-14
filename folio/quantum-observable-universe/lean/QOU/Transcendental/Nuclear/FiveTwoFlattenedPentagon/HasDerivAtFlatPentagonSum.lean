import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon.HasDerivAtFlatRogers

/-!
# `FiveTwoFlattenedPentagon`, step 3 of 11: `hasDerivAt_flatPentagonSum`

Split from `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoFlattenedPentagon.lean`.

Archimedean step: T3 hasDerivAt_flatPentagonSum
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon

/-- The pentagon sum, flattened: each composite argument carries its **expansion**
as its logarithm rather than the principal branch. The first two terms are
`cRogersL` unchanged (`flatRogers_self`). -/
noncomputable def flatPentagonSum (y w : ℂ) : ℂ :=
  flatRogers w (Complex.log w) (Complex.log (1 - w))
    + flatRogers y (Complex.log y) (Complex.log (1 - y))
    + flatRogers ((1 - w) / (1 - w * y))
        (Complex.log (1 - w) - Complex.log (1 - w * y))
        (Complex.log w + Complex.log (1 - y) - Complex.log (1 - w * y))
    + flatRogers (1 - w * y) (Complex.log (1 - w * y))
        (Complex.log w + Complex.log y)
    + flatRogers ((1 - y) / (1 - w * y))
        (Complex.log (1 - y) - Complex.log (1 - w * y))
        (Complex.log y + Complex.log (1 - w) - Complex.log (1 - w * y))

/-- **The flattened pentagon's derivative vanishes — no branch hypotheses.**

Compare `FiveTwoComplexPentagon.hasDerivAt_pentagonSum`, which needs five. Every
one of them has been absorbed into the definition of `flatRogers`. -/
theorem hasDerivAt_flatPentagonSum {x y : ℂ} (h : PentagonRegular y x) :
    HasDerivAt (flatPentagonSum y) 0 x := by
  obtain ⟨hx, h3, h4, h5⟩ := id h
  have hd := h.den_ne_zero
  have hd' : (1 : ℂ) - y * x ≠ 0 := by rwa [mul_comm y x]
  have hx0 := h.ne_zero
  have hx1 := h.one_sub_ne_zero
  have hy0 := h.y_ne_zero
  have hy1 := h.one_sub_y_ne_zero
  -- the basic logarithms and their derivatives
  have Lx : HasDerivAt (fun w : ℂ => Complex.log w) x⁻¹ x := Complex.hasDerivAt_log hx.1
  have L1x : HasDerivAt (fun w : ℂ => Complex.log (1 - w)) (-((1 - x)⁻¹)) x :=
    hasDerivAt_clog_one_sub (one_sub_mem_slitPlane_iff.mpr hx.2)
  have Lxy : HasDerivAt (fun w : ℂ => Complex.log (1 - w * y)) ((1 - x * y)⁻¹ * (-y)) x :=
    hasDerivAt_clog_one_sub_mul h4.1
  -- term 1: `w`
  have D1 : HasDerivAt (fun w : ℂ => flatRogers w (Complex.log w) (Complex.log (1 - w)))
      (rogersDeriv x (Complex.log x) (Complex.log (1 - x)) * 1) x := by
    refine hasDerivAt_flatRogers (hasDerivAt_id x) hx (Lx.congr_deriv ?_) (L1x.congr_deriv ?_)
    · field_simp
    · field_simp
  -- term 2: `y`, constant in `w`
  have D2 : HasDerivAt
      (fun _ : ℂ => flatRogers y (Complex.log y) (Complex.log (1 - y))) 0 x :=
    hasDerivAt_const x _
  -- term 3
  have D3 : HasDerivAt
      (fun w : ℂ => flatRogers ((1 - w) / (1 - w * y))
        (Complex.log (1 - w) - Complex.log (1 - w * y))
        (Complex.log w + Complex.log (1 - y) - Complex.log (1 - w * y)))
      (rogersDeriv ((1 - x) / (1 - x * y))
        (Complex.log (1 - x) - Complex.log (1 - x * y))
        (Complex.log x + Complex.log (1 - y) - Complex.log (1 - x * y))
        * ((y - 1) / (1 - x * y) ^ 2)) x := by
    refine hasDerivAt_flatRogers (hasDerivAt_argThree y hd) h3
      ((L1x.sub Lxy).congr_deriv ?_)
      (((Lx.add (hasDerivAt_const x (Complex.log (1 - y)))).sub Lxy).congr_deriv ?_)
    · field_simp
      ring
    · rw [show (1 : ℂ) - (1 - x) / (1 - x * y) = x * (1 - y) / (1 - x * y) by field_simp; ring]
      field_simp
      ring
  -- term 4
  have D4 : HasDerivAt
      (fun w : ℂ => flatRogers (1 - w * y) (Complex.log (1 - w * y))
        (Complex.log w + Complex.log y))
      (rogersDeriv (1 - x * y) (Complex.log (1 - x * y))
        (Complex.log x + Complex.log y) * (-y)) x := by
    refine hasDerivAt_flatRogers (hasDerivAt_argFour y x) h4 (Lxy.congr_deriv ?_)
      ((Lx.add (hasDerivAt_const x (Complex.log y))).congr_deriv ?_)
    · field_simp
    · rw [show (1 : ℂ) - (1 - x * y) = x * y by ring]
      field_simp
      ring
  -- term 5
  have D5 : HasDerivAt
      (fun w : ℂ => flatRogers ((1 - y) / (1 - w * y))
        (Complex.log (1 - y) - Complex.log (1 - w * y))
        (Complex.log y + Complex.log (1 - w) - Complex.log (1 - w * y)))
      (rogersDeriv ((1 - y) / (1 - x * y))
        (Complex.log (1 - y) - Complex.log (1 - x * y))
        (Complex.log y + Complex.log (1 - x) - Complex.log (1 - x * y))
        * ((1 - y) * y / (1 - x * y) ^ 2)) x := by
    refine hasDerivAt_flatRogers (hasDerivAt_argFive y hd) h5
      (((hasDerivAt_const x (Complex.log (1 - y))).sub Lxy).congr_deriv ?_)
      ((((hasDerivAt_const x (Complex.log y)).add L1x).sub Lxy).congr_deriv ?_)
    · field_simp
      ring
    · rw [show (1 : ℂ) - (1 - y) / (1 - x * y) = y * (1 - x) / (1 - x * y) by field_simp; ring]
      field_simp
      ring
  have hsum := (((D1.add D2).add D3).add D4).add D5
  have hzero :
      rogersDeriv x (Complex.log x) (Complex.log (1 - x)) * 1
        + 0
        + rogersDeriv ((1 - x) / (1 - x * y))
            (Complex.log (1 - x) - Complex.log (1 - x * y))
            (Complex.log x + Complex.log (1 - y) - Complex.log (1 - x * y))
          * ((y - 1) / (1 - x * y) ^ 2)
        + rogersDeriv (1 - x * y) (Complex.log (1 - x * y))
            (Complex.log x + Complex.log y) * (-y)
        + rogersDeriv ((1 - y) / (1 - x * y))
            (Complex.log (1 - y) - Complex.log (1 - x * y))
            (Complex.log y + Complex.log (1 - x) - Complex.log (1 - x * y))
          * ((1 - y) * y / (1 - x * y) ^ 2) = 0 := by
    have key := pentagon_deriv_x_eq_zero x y (Complex.log x) (Complex.log (1 - x))
      (Complex.log y) (Complex.log (1 - y)) (Complex.log (1 - x * y)) hx0 hx1 hy0 hy1 hd
    linear_combination key
  rw [hzero] at hsum
  exact hsum

end QOU.QBeta.FiveTwoFlattenedPentagon
