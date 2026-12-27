import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Level.CoeffSum

/-!
# One difference of slopes can be reduced over the convergent Laurent series: `coeff_diag_mul`

A step of `Level`.

Archimedean step: T2 coeff_diag_mul
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [Fintype ι] [NormedCommRing R]

variable {μ : ι → ℤ} {a : ι → ι → R}

/-- The coefficient of `z^(m + μ i)` in `B X`. -/
theorem coeff_diag_mul (X : ι → ι → convLaurent R) (i j : ι) (m : ℤ) :
    ((blockMul (diagPart μ a) X i j : convLaurent R) : HahnSeries ℤ R).coeff (m + μ i) =
      blockMul a (fun i j => (X i j : HahnSeries ℤ R).coeff m) i j := by
  rw [blockMul, coeff_sum]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [add_comm]
  change (single (μ i) (a i l) * (X l j : HahnSeries ℤ R)).coeff _ = _
  rw [add_comm, coeff_single_mul_add]

end MathlibExt.BirkhoffGuenther
