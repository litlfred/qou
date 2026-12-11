import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The heat factor `2` as the total rate of a `q`-weighted walk: `2 ↦ [2]_q`

Bean `qou-l4t2`. Exploration only (Carl, 2026-12-04: "2 is a normalisation → `[2]_q` as part
of a probability-like reading?"). **Not adopted, not wired.**

In `M(t) = 2π · 2t` (`GaussMassPolarSplit`) the `2` is the variance rate of the diffusion,
i.e. the normalisation `∂_t = Δ`. On the lattice `ℤ` the Laplacian is the nearest-neighbour
walk with step weights `1, 1`, whose total rate and variance rate are `1 + 1 = 2`. Weight the
two steps `q` (step `+1`) and `q⁻¹` (step `−1`), the two eigenvalue weights of the Hecke
generator. Then, over any commutative ring with `q` a unit:

* `rate_eq`: total rate `q + q⁻¹ = [2]_q`;
* `secondMoment_eq`: variance rate `q·(+1)² + q⁻¹·(−1)² = [2]_q`;
* `firstMoment_eq`: drift `q·(+1) + q⁻¹·(−1) = q − q⁻¹`;
* `secondMoment_at_one`: at `q = 1` the variance rate is `2` and the drift is `0`, which is the
  heat factor of `∂_t = Δ`.

So the reading "the `2` of `2t` is `[2]_q` at `q = 1`" is exact at the level of the walk's
moments. The diffusive limit (which would replace `2t` by `[2]_q t`) is not formalised here.
No `ℝ`, no measured value.
-/

set_option autoImplicit false

namespace QOU.Core.QWalkHeatFactor

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- `[2]_q = q + q⁻¹`. -/
def qTwo : R := (q : R) + ((q⁻¹ : Rˣ) : R)

/-- Total jump rate of the walk with weights `q` (step `+1`) and `q⁻¹` (step `−1`). -/
def rate : R := (q : R) + ((q⁻¹ : Rˣ) : R)

/-- Drift: `Σ weight · step`. -/
def firstMoment : R := (q : R) * 1 + ((q⁻¹ : Rˣ) : R) * (-1)

/-- Variance rate: `Σ weight · step²`. -/
def secondMoment : R := (q : R) * 1 ^ 2 + ((q⁻¹ : Rˣ) : R) * (-1) ^ 2

theorem rate_eq : rate q = qTwo q := rfl

theorem secondMoment_eq : secondMoment q = qTwo q := by
  unfold secondMoment qTwo; ring

theorem firstMoment_eq : firstMoment q = (q : R) - ((q⁻¹ : Rˣ) : R) := by
  unfold firstMoment; ring

/-- At `q = 1`: variance rate `2`, drift `0` (the heat factor of `∂_t = Δ`). -/
theorem secondMoment_at_one : secondMoment (1 : Rˣ) = 2 ∧ firstMoment (1 : Rˣ) = 0 := by
  unfold secondMoment firstMoment; simp; norm_num

/-- **Inversion `q ↦ q⁻¹` keeps the rate.** `[2]_q` is bar-invariant. -/
theorem secondMoment_inv : secondMoment q⁻¹ = secondMoment q := by
  unfold secondMoment; rw [inv_inv]; ring

/-- **Inversion flips the preference.** The drift `q − q⁻¹` is bar-odd: its sign is the one
bit that the inversion `q ↦ q⁻¹` reverses. -/
theorem firstMoment_inv : firstMoment q⁻¹ = -firstMoment q := by
  unfold firstMoment; rw [inv_inv]; ring

end QOU.Core.QWalkHeatFactor
