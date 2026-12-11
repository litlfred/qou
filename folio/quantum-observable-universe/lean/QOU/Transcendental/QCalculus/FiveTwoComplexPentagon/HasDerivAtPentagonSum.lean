import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtArgFive

/-!
# `FiveTwoComplexPentagon`, step 4 of 43: `hasDerivAt_pentagonSum`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_pentagonSum
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-! ### The pentagon sum, and its vanishing derivative -/

/-- The five-term sum, as a function of the differentiation variable. -/
noncomputable def pentagonSum (y w : ℂ) : ℂ :=
  cRogersL w + cRogersL y + cRogersL ((1 - w) / (1 - w * y))
    + cRogersL (1 - w * y) + cRogersL ((1 - y) / (1 - w * y))

/-- **The complex pentagon's `x`-derivative vanishes.**

The analytic content of §7h. The four `rogersDomain` hypotheses are what makes
each term differentiable; the five `e…` hypotheses are the branch conditions,
and they are exactly the unproved input — see
`pentagon_branch_conditions_of_real` for a region where they hold. -/
theorem hasDerivAt_pentagonSum {x y : ℂ}
    (hx : x ∈ rogersDomain) (hxy : (1 : ℂ) - x * y ≠ 0)
    (h3 : (1 - x) / (1 - x * y) ∈ rogersDomain)
    (h4 : (1 : ℂ) - x * y ∈ rogersDomain)
    (h5 : (1 - y) / (1 - x * y) ∈ rogersDomain)
    (e3 : Complex.log ((1 - x) / (1 - x * y))
      = Complex.log (1 - x) - Complex.log (1 - x * y))
    (e3' : Complex.log (1 - (1 - x) / (1 - x * y))
      = Complex.log x + Complex.log (1 - y) - Complex.log (1 - x * y))
    (e4' : Complex.log (1 - (1 - x * y)) = Complex.log x + Complex.log y)
    (e5 : Complex.log ((1 - y) / (1 - x * y))
      = Complex.log (1 - y) - Complex.log (1 - x * y))
    (e5' : Complex.log (1 - (1 - y) / (1 - x * y))
      = Complex.log y + Complex.log (1 - x) - Complex.log (1 - x * y)) :
    HasDerivAt (pentagonSum y) 0 x := by
  -- every non-vanishing condition §7h needs is already inside the domain data
  have hx0 : x ≠ 0 := ne_zero_of_mem_rogersDomain hx
  have hx1 : (1 : ℂ) - x ≠ 0 := one_sub_ne_zero_of_mem_rogersDomain hx
  have hxy0 : x * y ≠ 0 := by
    have h := one_sub_ne_zero_of_mem_rogersDomain h4
    simpa using h
  have hy0 : y ≠ 0 := fun h => hxy0 (by simp [h])
  have hy1 : (1 : ℂ) - y ≠ 0 := fun h =>
    ne_zero_of_mem_rogersDomain h5 (by rw [h]; simp)
  -- the five differentiations
  have D1 : HasDerivAt (fun w : ℂ => cRogersL w)
      (rogersDeriv x (Complex.log x) (Complex.log (1 - x)) * 1) x := by
    have h := hasDerivAt_cRogersL_comp (hasDerivAt_id x) hx
    simpa only [rogersDeriv, id] using h
  have D2 : HasDerivAt (fun _ : ℂ => cRogersL y) 0 x := hasDerivAt_const x _
  have D3 : HasDerivAt (fun w : ℂ => cRogersL ((1 - w) / (1 - w * y)))
      (rogersDeriv ((1 - x) / (1 - x * y))
          (Complex.log (1 - x) - Complex.log (1 - x * y))
          (Complex.log x + Complex.log (1 - y) - Complex.log (1 - x * y))
        * ((y - 1) / (1 - x * y) ^ 2)) x := by
    have h := hasDerivAt_cRogersL_comp (hasDerivAt_argThree y hxy) h3
    rw [e3, e3'] at h
    simpa only [rogersDeriv] using h
  have D4 : HasDerivAt (fun w : ℂ => cRogersL (1 - w * y))
      (rogersDeriv (1 - x * y) (Complex.log (1 - x * y))
        (Complex.log x + Complex.log y) * (-y)) x := by
    have h := hasDerivAt_cRogersL_comp (hasDerivAt_argFour y x) h4
    rw [e4'] at h
    simpa only [rogersDeriv] using h
  have D5 : HasDerivAt (fun w : ℂ => cRogersL ((1 - y) / (1 - w * y)))
      (rogersDeriv ((1 - y) / (1 - x * y))
          (Complex.log (1 - y) - Complex.log (1 - x * y))
          (Complex.log y + Complex.log (1 - x) - Complex.log (1 - x * y))
        * ((1 - y) * y / (1 - x * y) ^ 2)) x := by
    have h := hasDerivAt_cRogersL_comp (hasDerivAt_argFive y hxy) h5
    rw [e5, e5'] at h
    simpa only [rogersDeriv] using h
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
      (Complex.log y) (Complex.log (1 - y)) (Complex.log (1 - x * y)) hx0 hx1 hy0 hy1 hxy
    linear_combination key
  rw [hzero] at hsum
  exact hsum

end QOU.QBeta.FiveTwoComplexPentagon
