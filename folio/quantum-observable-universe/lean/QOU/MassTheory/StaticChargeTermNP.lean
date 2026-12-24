import QOU.MassTheory.HolonomyConnectionSplit

/-!
# n − p of the static quark-charge term `S = QPair · hol`

On the proton block `QPair = 0`, on the neutron block `QPair = −3·1`
(`NucleonWeightSpaceTwoTerm` §8, in ninth-units `(3Q) ⊗ (3Q)`; `−⅓·1` in charge units). With
`hol = V³` the n − p of `tr S` is `−3·tr(Vn³) = −3·tr(Vp³) = −9 + 3(q²−1)⁴(q⁴+q²+1)/q⁶`, which
is `−9` at `q = 1` (`−1` in charge units).
So unlike every `𝒟`-term (`NucleonDiracVanishesAtOne`), this n − p survives at `q = 1`.
`q` is a unit of any commutative ring. Pre-registration:
`computations/probes/mn_own_identity/PREREGISTRATION-static-charge-term.md`.
-/

namespace QOU.MassTheory.StaticChargeTermNP

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
open QOU.MassTheory.HolonomyConnectionSplit

variable {R : Type*} [CommRing R]

theorem delta_static (q : R) (hq : IsUnit q) :
    trace (QPairN * Vn q ^ 3) - trace (QPairP * Vp q ^ 3) =
      -9 + 3 * (q ^ 2 - 1) ^ 4 * (q ^ 4 + q ^ 2 + 1) * Ring.inverse q ^ 6 := by
  have h3 := trace_Vp3_sub_three q hq
  simp only [QPairN, QPairP, Matrix.zero_mul, Matrix.trace_zero, sub_zero, Matrix.smul_mul,
    Matrix.one_mul, Matrix.trace_smul, smul_eq_mul, trace_Vn3_eq_trace_Vp3 q hq]
  linear_combination -3 * h3

/-- At `q = 1` the static n − p is `−9` (`−1` in charge units): it survives. -/
theorem delta_static_one :
    trace (QPairN * Vn (1 : R) ^ 3) - trace (QPairP * Vp (1 : R) ^ 3) = -9 := by
  rw [delta_static 1 isUnit_one]; ring

/-- Any static charge-quadratic term `a·Σqᵢ² + b·Σ_{i<j} qᵢqⱼ` (times `hol`) has
n − p equal to `−3(a+b) · tr V³` in ninth-units (`−(a+b)/3 · tr V³` in charge units). It is neutron-heavier only if `a + b < 0`, i.e. with the
opposite sign to the total charge squared `Q² = Σqᵢ² + 2Σqᵢqⱼ` (which has `a + b = 3`). -/
theorem delta_charge_quadratic (q a b : R) (hq : IsUnit q) :
    trace ((a • QSelfN + b • QPairN) * Vn q ^ 3) - trace ((a • QSelfP + b • QPairP) * Vp q ^ 3) =
      -(3 * (a + b)) * trace (Vp q ^ 3) := by
  simp only [QSelfN, QSelfP, QPairN, QPairP, smul_zero, add_zero, smul_smul, ← add_smul,
    Matrix.smul_mul, Matrix.one_mul, Matrix.trace_smul, smul_eq_mul, trace_Vn3_eq_trace_Vp3 q hq]
  ring

end QOU.MassTheory.StaticChargeTermNP
