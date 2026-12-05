import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.Core.QStep

/-!
# The energy reading of a jet-level weight `ℏ_q^k`

The brane tower weights a level-`n` state by a power of `ℏ_q = 1 − q⁻¹`. This file computes what
such a factor does to the energy reading `U(m) = −q ∂_q log m` (`def:mass-identity`, energy
chart), with no `ℝ` and no measured value.

Setting: a commutative ring `F` with a derivation `D` and an element `q` with `D q = 1` (so
`D = ∂_q` and `q • D` is the Euler operator `q ∂_q`, the invariant vector field of `G_m`). Nothing
here fixes `F`. Base ring (§7c, owner ruling 2026-11-27): `1/m` is `Ring.inverse m`, readings are
taken on units, and integer powers are powers in the unit group `Fˣ` (over a field: `m ≠ 0`,
`q ≠ 0, 1`, and the usual `zpow`).

Results.
* `energy_mul`: `U` turns products into sums (the `G_m` logarithm), as in
  `QOU.MassTheory.EnergyReadingTower.invLogDeriv_mul`.
* `energy_hbar`: `U(ℏ_q) = −1/(q − 1)`.
* `energy_zpow`: `U(aⁿ) = n U(a)`.
* `energy_hbar_zpow_mul`: `U(ℏ_q^k · m) = U(m) − k/(q − 1)`.
* `energy_level_mul`: `U(ℏ_q^(−2n) · m) = U(m) + 2n/(q − 1)`.

So in the coordinate `t = q − 1` a level factor `ℏ_q^k` adds a simple pole at the classical point
`q = 1` with coefficient `−k`. The sign of the exponent is the sign of that pole. Which sign is
allowed is an extra condition (energy bounded below as `q → 1⁺`), treated in
`QOU.Transcendental.MassTheory.LevelWeightSign`; it is not derived here.

Why the power-series chart of `EnergyReadingTower` cannot see this: `ℏ_q = t/(1 + t)` has zero
constant term, so it is not a unit of `K⟦t⟧`. The level weight lives one step out, in a ring
where `q − 1` is a unit (for instance the fraction field), which is why this file asks for that
unit.
-/

namespace QOU.MassTheory.LevelWeightEnergy

variable {k F : Type*} [CommRing k] [CommRing F] [Algebra k F]

/-- The energy reading `U(m) = −q D m / m` (with `D = ∂_q`, this is `−q ∂_q log m`). -/
noncomputable def energy (D : Derivation k F F) (q m : F) : F := -(q * D m * Ring.inverse m)

/-- `ℏ_q = 1 − q⁻¹`. -/
noncomputable def hbarQ (q : F) : F := QOU.Core.QStep.stepBwd (Ring.inverse q)

/-- **`U` is additive on products** of unit factors. -/
theorem energy_mul (D : Derivation k F F) (q : F) {m n : F} (hm : IsUnit m) (hn : IsUnit n) :
    energy D q (m * n) = energy D q m + energy D q n := by
  have em : m * Ring.inverse m = 1 := Ring.mul_inverse_cancel _ hm
  have en : n * Ring.inverse n = 1 := Ring.mul_inverse_cancel _ hn
  unfold energy
  rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul, Ring.mul_inverse_rev]
  linear_combination (-(q * D n * Ring.inverse n)) * em - q * D m * Ring.inverse m * en

/-- `ℏ_q = (q − 1) q⁻¹` is a unit when `q` and `q − 1` are. -/
theorem hbar_isUnit {q : F} (hq0 : IsUnit q) (hq1 : IsUnit (q - 1)) : IsUnit (hbarQ q) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq0
  unfold hbarQ QOU.Core.QStep.stepBwd
  rw [show 1 - Ring.inverse q = (q - 1) * Ring.inverse q by linear_combination -e]
  exact hq1.mul hq0.ringInverse

/-- **`U(ℏ_q) = −1/(q − 1)`.** -/
theorem energy_hbar (D : Derivation k F F) {q : F} (hD : D q = 1) (hq0 : IsUnit q)
    (hq1 : IsUnit (q - 1)) :
    energy D q (hbarQ q) = -1 * Ring.inverse (q - 1) := by
  have e : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq0
  have e1 : (q - 1) * Ring.inverse (q - 1) = 1 := Ring.mul_inverse_cancel _ hq1
  have hDi : D (Ring.inverse q) = -Ring.inverse q ^ 2 • D q :=
    Derivation.leibniz_of_mul_eq_one D (by rw [mul_comm]; exact e)
  have hinv : Ring.inverse (1 - Ring.inverse q) = q * Ring.inverse (q - 1) := by
    have h : (1 - Ring.inverse q) * (q * Ring.inverse (q - 1)) = 1 := by
      linear_combination e1 - Ring.inverse (q - 1) * e
    have := Ring.inverse_mul_cancel_left (1 - Ring.inverse q) (q * Ring.inverse (q - 1))
      (isUnit_of_mul_eq_one _ _ h)
    rwa [h, mul_one] at this
  unfold energy hbarQ QOU.Core.QStep.stepBwd
  rw [map_sub, Derivation.map_one_eq_zero, hDi, hD, smul_eq_mul, hinv]
  linear_combination (-(Ring.inverse (q - 1) * (q * Ring.inverse q + 1))) * e

/-- The logarithmic derivative `D u / u` is additive on the unit group, hence a `ℤ`-linear map
on `zpow`. -/
theorem logDeriv_zpow (D : Derivation k F F) (u : Fˣ) (n : ℤ) :
    D ((u ^ n : Fˣ) : F) * ((u ^ n)⁻¹ : Fˣ) = n * (D (u : F) * (u⁻¹ : Fˣ)) := by
  have hmul : ∀ v w : Fˣ, D ((v * w : Fˣ) : F) * ((v * w)⁻¹ : Fˣ) =
      D (v : F) * (v⁻¹ : Fˣ) + D (w : F) * (w⁻¹ : Fˣ) := by
    intro v w
    have ev : (v : F) * (v⁻¹ : Fˣ) = 1 := v.mul_inv
    have ew : (w : F) * (w⁻¹ : Fˣ) = 1 := w.mul_inv
    rw [Units.val_mul, Derivation.leibniz, smul_eq_mul, smul_eq_mul, mul_inv_rev, Units.val_mul]
    linear_combination (D (w : F) * (w⁻¹ : Fˣ)) * ev + D (v : F) * (v⁻¹ : Fˣ) * ew
  have hinv : D ((u⁻¹ : Fˣ) : F) * ((u⁻¹)⁻¹ : Fˣ) = -(D (u : F) * (u⁻¹ : Fˣ)) := by
    have eu : (u : F) * (u⁻¹ : Fˣ) = 1 := u.mul_inv
    have h := Derivation.leibniz_of_mul_eq_one D (show ((u⁻¹ : Fˣ) : F) * u = 1 from u.inv_mul)
    rw [h, inv_inv, smul_eq_mul]
    linear_combination (-(D (u : F) * ((u⁻¹ : Fˣ) : F))) * eu
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih =>
    rw [zpow_add_one, hmul, ih]; push_cast; ring
  | pred n ih =>
    rw [zpow_sub_one, hmul, ih, hinv]; push_cast; ring

/-- **`U(aⁿ) = n U(a)`** for a unit `a` and `n ∈ ℤ` (powers in `Fˣ`). -/
theorem energy_zpow (D : Derivation k F F) (q : F) (a : Fˣ) (n : ℤ) :
    energy D q ((a ^ n : Fˣ) : F) = n * energy D q a := by
  unfold energy
  rw [Ring.inverse_unit, Ring.inverse_unit]
  linear_combination (-q) * logDeriv_zpow D a n

/-- `ℏ_q` as a unit of `F` (given `q`, `q − 1` units). -/
noncomputable def hbarUnit {q : F} (hq0 : IsUnit q) (hq1 : IsUnit (q - 1)) : Fˣ :=
  (hbar_isUnit hq0 hq1).unit

/-- **A level factor shifts the energy by a pole:** `U(ℏ_q^k · m) = U(m) − k/(q − 1)`. -/
theorem energy_hbar_zpow_mul (D : Derivation k F F) {q : F} (hD : D q = 1) (hq0 : IsUnit q)
    (hq1 : IsUnit (q - 1)) {m : F} (hm : IsUnit m) (j : ℤ) :
    energy D q (((hbarUnit hq0 hq1 ^ j : Fˣ) : F) * m) =
      energy D q m - j * Ring.inverse (q - 1) := by
  rw [energy_mul D q (Units.isUnit _) hm, energy_zpow D q, hbarUnit, IsUnit.unit_spec,
    energy_hbar D hD hq0 hq1]
  ring

/-- **Level `n` with weight `ℏ_q^(−2n)`:** `U = U(m) + 2n/(q − 1)`. Pole coefficient `+2n`. -/
theorem energy_level_mul (D : Derivation k F F) {q : F} (hD : D q = 1) (hq0 : IsUnit q)
    (hq1 : IsUnit (q - 1)) {m : F} (hm : IsUnit m) (n : ℕ) :
    energy D q (((hbarUnit hq0 hq1 ^ (-2 * (n : ℤ)) : Fˣ) : F) * m) =
      energy D q m + 2 * n * Ring.inverse (q - 1) := by
  rw [energy_hbar_zpow_mul D hD hq0 hq1 hm]
  push_cast
  ring

/-- **Level `n` with the tower's weight `ℏ_q^(2n)`:** `U = U(m) − 2n/(q − 1)`. Pole coefficient
`−2n`, the opposite sign. -/
theorem energy_tower_level_mul (D : Derivation k F F) {q : F} (hD : D q = 1) (hq0 : IsUnit q)
    (hq1 : IsUnit (q - 1)) {m : F} (hm : IsUnit m) (n : ℕ) :
    energy D q (((hbarUnit hq0 hq1 ^ (2 * (n : ℤ)) : Fˣ) : F) * m) =
      energy D q m - 2 * n * Ring.inverse (q - 1) := by
  rw [energy_hbar_zpow_mul D hD hq0 hq1 hm]
  push_cast
  ring

end QOU.MassTheory.LevelWeightEnergy
