import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Tactic.Ring

/-!
# The vacuum volume scale, and why no element of the ground ring equals it

The vacuum volume scale of a number `v` is `v / ħ ^ 2`, where `ħ = 1 - q⁻¹` is the quantum Planck constant
(`def:vacuum-volume-scale`). It exists wherever `ħ` is a unit, and there it is the unique solution of
`m * ħ ^ 2 = v`.

At `q = 1` the constant `ħ` vanishes. So if `m * ħ ^ 2 = v` holds in a ring that can be evaluated at
`q = 1`, then `v` vanishes there (`value_eq_zero`). An element of such a ring is therefore never the
vacuum volume scale of a number with non-zero value at `q = 1` (`ne_vacuumVolumeScale`).
-/

set_option autoImplicit false

namespace QCalculus.VolumeScale

variable {R K L : Type*} [CommRing R] [CommRing K] [CommRing L]

/-- The vacuum volume scale `v / ħ ^ 2`, for a unit `ħ`. -/
def vacuumVolumeScale (hbar : Lˣ) (v : L) : L := v * (↑hbar⁻¹ : L) ^ 2

/-- The vacuum volume scale times `ħ ^ 2` is `v`. -/
theorem vacuumVolumeScale_mul_sq (hbar : Lˣ) (v : L) : vacuumVolumeScale hbar v * (hbar : L) ^ 2 = v := by
  rw [vacuumVolumeScale, mul_assoc, ← mul_pow, Units.inv_mul, one_pow, mul_one]

/-- The vacuum volume scale is the only solution of `m * ħ ^ 2 = v`. -/
theorem eq_vacuumVolumeScale_iff (hbar : Lˣ) (m v : L) :
    m = vacuumVolumeScale hbar v ↔ m * (hbar : L) ^ 2 = v := by
  refine ⟨fun h => by rw [h, vacuumVolumeScale_mul_sq], fun h => ?_⟩
  rw [vacuumVolumeScale, ← h, mul_assoc, ← mul_pow, Units.mul_inv, one_pow, mul_one]

/-- The vacuum volume scale is additive in `v`. -/
theorem vacuumVolumeScale_add (hbar : Lˣ) (v w : L) :
    vacuumVolumeScale hbar (v + w) = vacuumVolumeScale hbar v + vacuumVolumeScale hbar w := by
  simp only [vacuumVolumeScale, add_mul]

/-- Exchanging `q` and `q⁻¹` sends `ħ = 1 - q⁻¹` to `1 - q = -q ħ`. The square removes the sign, and
the vacuum volume scale is multiplied by `q⁻²`. -/
theorem vacuumVolumeScale_bar (q hbar hbar' : Lˣ) (hh : (hbar : L) = 1 - ↑q⁻¹) (hh' : (hbar' : L) = 1 - q)
    (v : L) : vacuumVolumeScale hbar' v = (↑q⁻¹ : L) ^ 2 * vacuumVolumeScale hbar v := by
  have h : (hbar' : L) = -((q : L) * hbar) := by rw [hh', hh, mul_sub, Units.mul_inv]; ring
  symm
  rw [eq_vacuumVolumeScale_iff, h, neg_sq, mul_pow]
  calc (↑q⁻¹ : L) ^ 2 * vacuumVolumeScale hbar v * ((q : L) ^ 2 * (hbar : L) ^ 2)
      = ((↑q⁻¹ : L) * q) ^ 2 * (vacuumVolumeScale hbar v * (hbar : L) ^ 2) := by ring
    _ = v := by rw [Units.inv_mul, one_pow, one_mul, vacuumVolumeScale_mul_sq]

/-- With the loop value `δ = q + q⁻¹`, one has `q ħ² = δ - 2`, so `δ - 2` times the vacuum volume scale is
`q v`. -/
theorem loop_sub_two_mul_vacuumVolumeScale (q hbar : Lˣ) (hh : (hbar : L) = 1 - ↑q⁻¹) (v : L) :
    ((q : L) + ↑q⁻¹ - 2) * vacuumVolumeScale hbar v = q * v := by
  have h : (q : L) + ↑q⁻¹ - 2 = q * (hbar : L) ^ 2 := by
    rw [hh]; linear_combination (2 - (↑q⁻¹ : L)) * (Units.mul_inv q)
  rw [h, mul_assoc, mul_comm ((hbar : L) ^ 2), vacuumVolumeScale_mul_sq]

/-- A solution of `m ħ² = v` forces `v` to vanish at `q = 1`. -/
theorem value_eq_zero (ev : R →+* K) {q qi m v : R}
    (hq : q * qi = 1) (h1 : ev q = 1) (h : m * (1 - qi) ^ 2 = v) : ev v = 0 := by
  have hi : ev qi = 1 := by
    have := congrArg ev hq
    rwa [map_mul, h1, one_mul, map_one] at this
  rw [← h, map_mul, map_pow, map_sub, map_one, hi]; ring

/-- **No ring element is a vacuum volume scale.** Let `R` be a ring that can be evaluated at `q = 1`, inside a
ring `L` where `ħ` is a unit. If `v` is non-zero at `q = 1`, then no `m` in `R` is the vacuum volume scale
of `v`. -/
theorem ne_vacuumVolumeScale (ev : R →+* K) {i : R →+* L} (hi : Function.Injective i) {q qi v : R}
    (hq : q * qi = 1) (h1 : ev q = 1) (hv : ev v ≠ 0) {hbar : Lˣ} (hh : (hbar : L) = i (1 - qi))
    (m : R) : i m ≠ vacuumVolumeScale hbar (i v) := by
  intro h
  rw [eq_vacuumVolumeScale_iff, hh, ← map_pow, ← map_mul] at h
  exact hv (value_eq_zero ev hq h1 (hi h))

end QCalculus.VolumeScale
