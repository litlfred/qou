import QOU.MassTheory.HolonomyConnectionSplit
import Mathlib.Tactic.LinearCombination
import QOU.Core.CyclicFunctional

/-!
# The n − p difference of `tr(𝒟²)` on the nucleon weight blocks

`𝒟 = q⁻¹(hol − 1) + (1 − q⁻¹) T³` on the proton and neutron weight spaces (3 × 3 blocks),
with `hol = (σ₀σ₁⁻¹)³` (`Vp`, `Vn` of `HolonomyConnectionSplit`) and `T³ = +½`, `−½` on them.
`∇ = hol − 1` is an identification that has not been ruled.

Result: `tr(𝒟_n²) − tr(𝒟_p²) = 2 q⁻¹ (1 − q⁻¹) (q² − 1)⁴ (q⁴ + q² + 1) / q⁶`,
i.e. `2 q⁻¹ (1 − q⁻¹) h⁴ [3]_q`. The two squared pieces cancel, because the holonomies
are conjugate (`Vn3_conj`), and only the Reeb–holonomy cross term remains.
`q` and `q² + 1` are units of a commutative ring, and `½` is any `t` with `2t = 1` (§7c). No empirical input.
-/

namespace QOU.MassTheory.DeltaNPMatrixIdentity

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
open QOU.MassTheory.HolonomyConnectionSplit

variable {R : Type*} [CommRing R]

/-- `𝒟` on a weight block with holonomy `V³` and Reeb eigenvalue `t`. -/
noncomputable def Dblock (q t : R) (V : Matrix (Fin 3) (Fin 3) R) : Matrix (Fin 3) (Fin 3) R :=
  Ring.inverse q • (V ^ 3 - 1) + ((1 - Ring.inverse q) * t) • (1 : Matrix (Fin 3) (Fin 3) R)

theorem trace_sq_affine (a c : R) (X : Matrix (Fin 3) (Fin 3) R) :
    trace ((a • X + c • (1 : Matrix (Fin 3) (Fin 3) R)) ^ 2) =
      a ^ 2 * trace (X ^ 2) + 2 * a * c * trace X + 3 * c ^ 2 := by
  refine QOU.Core.CyclicFunctional.sq_affine (n := 3) Matrix.trace (fun x y => trace_add x y)
    (fun a x => by simp) (by simp) a c X

theorem trace_conj (P M : Matrix (Fin 3) (Fin 3) R) (hP : IsUnit P.det) :
    trace (P * M * P⁻¹) = trace M :=
  QOU.Core.CyclicFunctional.conj_eq Matrix.trace Matrix.trace_mul_comm
    (Matrix.nonsing_inv_mul _ hP) M

/-- For any connection `∇` on the proton block and its conjugate on the neutron block, the
n − p difference of `tr(𝒟²)` is only the cross term: `−2 q⁻¹ (1 − q⁻¹) tr ∇_p`. So only the
trace of the chosen connection matters, e.g. `log hol` or `(hol − hol⁻¹)/2` (trace 0) give 0. -/
theorem delta_np_general (q t : R) (ht : 2 * t = 1) (Pm Fp : Matrix (Fin 3) (Fin 3) R)
    (hP : IsUnit Pm.det) :
    trace ((Ring.inverse q • (Pm * Fp * Pm⁻¹) +
        ((1 - Ring.inverse q) * (-t)) • (1 : Matrix (Fin 3) (Fin 3) R)) ^ 2)
      - trace ((Ring.inverse q • Fp +
        ((1 - Ring.inverse q) * t) • (1 : Matrix (Fin 3) (Fin 3) R)) ^ 2) =
      -2 * Ring.inverse q * (1 - Ring.inverse q) * trace Fp := by
  have hsq : (Pm * Fp * Pm⁻¹) ^ 2 = Pm * Fp ^ 2 * Pm⁻¹ := by
    rw [sq, sq]
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc Pm⁻¹ Pm, Matrix.nonsing_inv_mul _ hP, Matrix.one_mul]
  rw [trace_sq_affine, trace_sq_affine, hsq, trace_conj _ _ hP, trace_conj _ _ hP]
  linear_combination -2 * Ring.inverse q * (1 - Ring.inverse q) * trace Fp * ht

/-- The difference for `∇ = hol − 1`: the case of `delta_np_general` with the connection `P q`
conjugates, and the trace `trace_Vp3_sub_three`. -/
theorem delta_np_eq (q t : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (ht : 2 * t = 1) :
    trace (Dblock q (-t) (Vn q) ^ 2) - trace (Dblock q t (Vp q) ^ 2) =
      2 * Ring.inverse q * (1 - Ring.inverse q) *
        ((q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1)) * Ring.inverse q ^ 6 := by
  have hdet : IsUnit (P q).det := by
    rw [det_P q hq]
    exact hq2.neg.mul (hq.ringInverse.pow 4)
  have hXn : Vn q ^ 3 - 1 = P q * (Vp q ^ 3 - 1) * (P q)⁻¹ := by
    rw [Vn3_conj q hq hq2, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one,
      Matrix.mul_nonsing_inv _ hdet]
  have htr := trace_Vp3_sub_three q hq
  unfold Dblock
  rw [hXn, delta_np_general q t ht _ _ hdet, trace_sub, trace_one, Fintype.card_fin]
  push_cast
  linear_combination -2 * Ring.inverse q * (1 - Ring.inverse q) * htr

end QOU.MassTheory.DeltaNPMatrixIdentity
