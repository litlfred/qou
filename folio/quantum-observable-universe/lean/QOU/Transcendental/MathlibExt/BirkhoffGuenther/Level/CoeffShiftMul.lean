import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Level.CoeffDiagMul

/-!
# One difference of slopes can be reduced over the convergent Laurent series: `coeff_shift_mul`

A step of `Level`.

Archimedean step: T2 coeff_shift_mul
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [Fintype ι] [NormedCommRing R]

variable {μ : ι → ℤ} {a : ι → ι → R}

/-- The coefficient of `z^(m + μ i)` in `(σX) B`. -/
theorem coeff_shift_mul (q : Rˣ) (ha : ∀ i j, μ i ≠ μ j → a i j = 0) (X : ι → ι → convLaurent R)
    (i j : ι) (m : ℤ) {d : ℤ} (hd : μ j - μ i = d) :
    ((blockMul (fun i j => convShift q (X i j)) (diagPart μ a) i j : convLaurent R) :
      HahnSeries ℤ R).coeff (m + μ i) =
      ((q ^ (m - d) : Rˣ) : R) *
        blockMul (fun i j => (X i j : HahnSeries ℤ R).coeff (m - d)) a i j := by
  rw [blockMul, coeff_sum, blockMul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  change ((convShift q (X i l) : HahnSeries ℤ R) * single (μ l) (a l j)).coeff _ = _
  by_cases h : μ l = μ j
  · rw [show m + μ i = (m - d) + μ l by omega, coeff_mul_single_add, convShift_coeff, mul_assoc]
  · rw [ha l j h, single_eq_zero, mul_zero, mul_zero, mul_zero]; rfl

end MathlibExt.BirkhoffGuenther
