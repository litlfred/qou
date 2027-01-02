import BraidKnotOctonion.HeckeTrivialBlockWeight
import QOU.Nuclear.WeightSpaceMarkov

/-!
# The weight-space `y₃` is the trace of the Hecke trivial central idempotent

`QOU.QBeta.WeightSpaceMarkov.y3 = 1 − 2/[2]²` is obtained from the four weight spaces of
`V^{⊗3}` and is forced by the convention-D moment equations (`D_moments_force_weights`).
`HeckeTrivialBlockWeight.p3` is the central idempotent of the trivial block in `H₃(q)` itself,
built from the q-symmetriser.

`jimboTrace_p3_eq_y3`: the convention-D trace of `p3` equals `y3`. So the weight that the
electron unit split uses (`ElectronUnitSplit.tau_electron_eq_framing_mul_y3`, `τ_e = q³·y₃`) is
the trace of an element of the Hecke algebra, not only a solution of moment equations.

Generic field. No measured value enters.
-/

namespace QOU.IwahoriHecke.WeightSpaceY3IsHeckeIdempotent

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.JimboActionKernel
open QOU.IwahoriHecke.TLKernelRootOfUnity QOU.IwahoriHecke.HeckeTrivialBlockWeight

variable {K : Type*} [CommRing K] (q qi : K) (hqi : q * qi = 1)

include hqi in
theorem y3_closed (hq21 : IsUnit (q ^ 2 + 1)) :
    QOU.QBeta.WeightSpaceMarkov.y3R q = (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  have hqu : IsUnit q := IsUnit.of_mul_eq_one qi hqi
  have hri : Ring.inverse q = qi :=
    hqu.mul_left_cancel ((Ring.mul_inverse_cancel q hqu).trans hqi.symm)
  have h21sq : IsUnit ((q ^ 2 + 1) ^ 2) := hq21.pow 2
  have hq2sq : IsUnit ((q + qi) ^ 2) := by
    have hq_add : IsUnit (q + qi) :=
      IsUnit.of_mul_eq_one (q * Ring.inverse (q ^ 2 + 1)) (by
        linear_combination Ring.mul_inverse_cancel (q ^ 2 + 1) hq21
          + Ring.inverse (q ^ 2 + 1) * hqi)
    exact hq_add.pow 2
  unfold QOU.QBeta.WeightSpaceMarkov.y3R
  rw [hri]
  apply h21sq.mul_right_cancel
  have e1 := Ring.inverse_mul_cancel _ h21sq
  have e2 := Ring.inverse_mul_cancel _ hq2sq
  have hrel : (q ^ 2 + 1) ^ 2 = q ^ 2 * (q + qi) ^ 2 := by
    linear_combination -(2 * q ^ 2 + 1 + q * qi) * hqi
  calc (1 - 2 * Ring.inverse ((q + qi) ^ 2)) * (q ^ 2 + 1) ^ 2
      = (q ^ 2 + 1) ^ 2 - 2 * q ^ 2 * (Ring.inverse ((q + qi) ^ 2) * (q + qi) ^ 2) := by
        rw [hrel]; ring
    _ = (q ^ 2 + 1) ^ 2 - 2 * q ^ 2 := by rw [e2, mul_one]
    _ = q ^ 4 + 1 := by ring
    _ = (q ^ 4 + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) * (q ^ 2 + 1) ^ 2 := by
        rw [mul_assoc, e1, mul_one]

include hqi in
theorem jimboTrace_p3_eq_y3 (hq21 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    jimboTraceOf q qi hqi 2 (p3 q qi) = QOU.QBeta.WeightSpaceMarkov.y3R q := by
  rw [jimboTrace_p3 q qi hqi hq21 h3, y3_closed q qi hqi hq21]

end QOU.IwahoriHecke.WeightSpaceY3IsHeckeIdempotent
