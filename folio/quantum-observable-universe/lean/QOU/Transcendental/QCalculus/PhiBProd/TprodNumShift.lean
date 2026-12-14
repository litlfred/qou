import QOU.Transcendental.QCalculus.PhiBProd.DenEvenZero

/-!
# `PhiBProd`, step 10 of 22: `tprod_num_shift`

Split from `QOU.Transcendental.QCalculus.PhiBProd` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhiBProd.lean`.

Archimedean step: T2 tprod_num_shift
-/

namespace QOU.MathlibExt.PhiBProd
open Complex
open QOU.MathlibExt.FaddeevQuantumDilogarithm
variable {b z : ℂ}

/-! ## Telescoped product identities -/

/-- Numerator telescoping under the `b`-shift: the `−ib/2` product carries one
extra factor — exactly the shift prefactor. -/
theorem tprod_num_shift (b z : ℂ)
    (hmul : Multipliable (numFactor b (z + I * (b / 2)))) :
    (∏' k, numFactor b (z - I * (b / 2)) k)
      = (1 + Complex.exp (2 * (Real.pi : ℂ) * b * z))
        * ∏' k, numFactor b (z + I * (b / 2)) k := by
  have hdown : (fun k => numFactor b (z - I * (b / 2)) k) = numEven b z :=
    funext (numFactor_shift_down b z)
  have hup : (fun k => numFactor b (z + I * (b / 2)) k)
      = fun k => numEven b z (k + 1) := funext (numFactor_shift_up b z)
  have hmul' : Multipliable fun k => numEven b z (k + 1) := hup ▸ hmul
  calc (∏' k, numFactor b (z - I * (b / 2)) k)
      = ∏' k, numEven b z k := by rw [hdown]
    _ = numEven b z 0 * ∏' k, numEven b z (k + 1) := tprod_eq_zero_mul_succ hmul'
    _ = (1 + Complex.exp (2 * (Real.pi : ℂ) * b * z))
        * ∏' k, numFactor b (z + I * (b / 2)) k := by rw [numEven_zero, hup]

end QOU.MathlibExt.PhiBProd
