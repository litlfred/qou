import QOU.Observations.CoulombFineStructure
import QOU.Observations.DiracCoulombStates

/-!
# QOU.Observations.DiracCoulombExpansion — the exact levels and the fine-structure terms agree

The Dirac levels satisfy `E² (N² + α²) = N²`, `N = n + ν`, `ν² = κ² − α²`
(`DiracCoulombStates.dirac_level`). The three fine-structure terms, averaged on the Coulomb states,
give the shift `(3κ − 4M) p⁴ / 8κ` with `κ = j + ½`, `M = n + κ`, `p = α/M`
(`CoulombFineStructure.shift_upper`, `shift_lower`, `shift_S`). Here the two are compared at order
`α⁴`: the ring is any commutative ring in which `α⁶ = 0`, so the comparison is exact.

* `level4 M κ α = 8M⁴κ − 4α²M²κ + α⁴(3κ − 4M)` is `8M⁴κ` times
  `1 − α²/2M² + α⁴(3κ − 4M)/8κM⁴`, rest energy, Bohr level and fine-structure shift;
* `level4_sq`: `level4² (N² + α²) = (8M⁴κ)² N²`, the Dirac relation;
* `level4_eq`: so `8M⁴κ E = level4` for the root `E` of the Dirac relation on the positive branch.

No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.DiracCoulombExpansion

variable {R : Type*} [CommRing R]

/-- Rest energy, Bohr level and fine-structure shift, times `8M⁴κ`. -/
def level4 (M κ α : R) : R :=
  8 * M ^ 4 * κ - 4 * α ^ 2 * M ^ 2 * κ + α ^ 4 * (3 * κ - 4 * M)

/-- **Agreement at order `α⁴`.** `ε` is the shift `κ − ν = α² ε`; its equation
`ε (2κ − α² ε) = 1` is `ν² = κ² − α²` divided by `α²`. -/
theorem level4_sq {M κ α ε : R} (hα : α ^ 6 = 0) (hε : ε * (2 * κ - α ^ 2 * ε) = 1) :
    level4 M κ α ^ 2 * ((M - α ^ 2 * ε) ^ 2 + α ^ 2)
      = (8 * M ^ 4 * κ) ^ 2 * (M - α ^ 2 * ε) ^ 2 := by
  rw [level4]
  linear_combination (64 * M ^ 7 * ε ^ 2 * κ - 64 * M ^ 6 * ε ^ 2 * κ ^ 2 + 128 * M ^ 6 * ε * κ - 64 * M ^ 5 *
      α ^ 2 * ε ^ 2 * κ - 128 * M ^ 5 * ε * κ ^ 2 - 32 * M ^ 5 * κ + 64 * M ^ 4 * α ^ 2 * ε ^
      2 * κ ^ 2 - 64 * M ^ 4 * α ^ 2 * ε * κ + 16 * M ^ 4 * α ^ 2 + 40 * M ^ 4 * κ ^ 2 + 32 *
      M ^ 3 * α ^ 4 * ε ^ 2 * κ - 32 * M ^ 3 * α ^ 4 * ε + 48 * M ^ 3 * α ^ 2 * ε * κ ^ 2 + 8
      * M ^ 3 * α ^ 2 * κ + 16 * M ^ 2 * α ^ 6 * ε ^ 2 - 24 * M ^ 2 * α ^ 4 * ε ^ 2 * κ ^ 2 +
      48 * M ^ 2 * α ^ 4 * ε * κ + 16 * M ^ 2 * α ^ 4 - 15 * M ^ 2 * α ^ 2 * κ ^ 2 - 24 * M *
      α ^ 6 * ε ^ 2 * κ - 18 * M * α ^ 4 * ε * κ ^ 2 - 24 * M * α ^ 4 * κ + 9 * α ^ 6 * ε ^ 2
      * κ ^ 2 + 9 * α ^ 4 * κ ^ 2) * hα + (64 * M ^ 7 * κ * α ^ 4) * hε

/-- `ν = κ − α² ε` solves `ν² = κ² − α²`. -/
theorem nu_sq {κ α ε : R} (hε : ε * (2 * κ - α ^ 2 * ε) = 1) :
    (κ - α ^ 2 * ε) ^ 2 = κ ^ 2 - α ^ 2 := by
  linear_combination (-(α ^ 2)) * hε

/-- The Dirac energy is `level4 / 8M⁴κ` on the positive branch: the regularity hypothesis says that
`E` is not the opposite root. -/
theorem level4_eq {M κ α ε E : R} (hα : α ^ 6 = 0) (hε : ε * (2 * κ - α ^ 2 * ε) = 1)
    (hE : E ^ 2 * ((M - α ^ 2 * ε) ^ 2 + α ^ 2) = (M - α ^ 2 * ε) ^ 2)
    (hreg : (8 * M ^ 4 * κ * E + level4 M κ α) * ((M - α ^ 2 * ε) ^ 2 + α ^ 2)
      ∈ nonZeroDivisors R) :
    8 * M ^ 4 * κ * E = level4 M κ α := by
  have h : (8 * M ^ 4 * κ * E + level4 M κ α) * ((M - α ^ 2 * ε) ^ 2 + α ^ 2)
      * (8 * M ^ 4 * κ * E - level4 M κ α) = 0 := by
    linear_combination (8 * M ^ 4 * κ) ^ 2 * hE - level4_sq (M := M) hα hε
  exact sub_eq_zero.1 ((mul_left_mem_nonZeroDivisors_eq_zero_iff hreg).1 h)

/-- The averaged fine-structure terms are the `α⁴` part of `level4`: with `α = p M` and
`κ · 8δE = (3κ − 4M) p⁴`, one has `M⁴ κ · 8δE = α⁴ (3κ − 4M)`. -/
theorem shift_is_alpha_four {M κ α p δ8 : R} (hp : p * M = α)
    (h : κ * δ8 = (3 * κ - 4 * M) * p ^ 4) : M ^ 4 * κ * δ8 = α ^ 4 * (3 * κ - 4 * M) := by
  rw [← hp]; linear_combination M ^ 4 * h

end QOU.Observations.DiracCoulombExpansion
