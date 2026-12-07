import QOU.Transcendental.QCalculus.PhiBProd.TprodNumShift

/-!
# `PhiBProd`, step 11 of 22: `tprod_den_shift`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T2 tprod_den_shift
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

/-- Denominator telescoping under the `1/b`-shift: the `+i/(2b)` product
carries the extra dual prefactor. -/
theorem tprod_den_shift (hb0 : b ≠ 0) (z : ℂ)
    (hmul : Multipliable (denFactor b (z - I / (2 * b)))) :
    (∏' k, denFactor b (z + I / (2 * b)) k)
      = (1 + Complex.exp (2 * (Real.pi : ℂ) * z / b))
        * ∏' k, denFactor b (z - I / (2 * b)) k := by
  have hdown : (fun k => denFactor b (z - I / (2 * b)) k)
      = fun k => denEven b z (k + 1) := funext (denFactor_shift_down hb0 z)
  have hup : (fun k => denFactor b (z + I / (2 * b)) k) = denEven b z :=
    funext (denFactor_shift_up hb0 z)
  have hmul' : Multipliable fun k => denEven b z (k + 1) := hdown ▸ hmul
  calc (∏' k, denFactor b (z + I / (2 * b)) k)
      = ∏' k, denEven b z k := by rw [hup]
    _ = denEven b z 0 * ∏' k, denEven b z (k + 1) := tprod_eq_zero_mul_succ hmul'
    _ = (1 + Complex.exp (2 * (Real.pi : ℂ) * z / b))
        * ∏' k, denFactor b (z - I / (2 * b)) k := by rw [denEven_zero, hdown]

end QOU.MathlibExt.PhiBProd
