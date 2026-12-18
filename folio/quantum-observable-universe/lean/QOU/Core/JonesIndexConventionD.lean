/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Group.Units.Defs
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Convention D is the Jones / Temperley–Lieb Markov trace, with index `[2]_q²`

Let `σ` be a Hecke generator with eigenvalues `q` and `-q⁻¹`, and let
`e = s⁻¹ (q - σ)` (`(s : K) = q + q⁻¹`) be the projection onto the `-q⁻¹` eigenspace. A Markov
trace `tr (x σ) = z tr x` then gives `tr (x e) = τ_J tr x` with
`τ_J = (q - z) · s⁻¹` (`trace_mul_proj`) over any commutative ring.

At convention D, `z = q³ · (q² + 1)⁻¹`:
* `jonesParam_convD`: `τ_J = q² · (q² + 1)⁻²`;
* `jonesIndex_convD`: `1/τ_J = (q + q⁻¹)² = [2]_q²`;
* `four_le_jonesIndex`: over any strictly ordered commutative ring, for every unit `q`,
  `(q + q⁻¹)² ≥ 4`.

-- Ref: [jones1983] Jones, Index for subfactors, Invent. Math. 72 (1983) 1–25
-- Ref: [leitner2026] §1 Categorical foundations
-/

namespace QOU.QuantumObservableUniverse.JonesIndex

section Generic

variable {K : Type*} [CommRing K] {B : Type*} [Ring B] [Algebra K B]

/-- A Markov trace evaluated against the projection `e = s⁻¹ (q - σ)`. -/
theorem trace_mul_proj (tr : B →ₗ[K] K) (σ x : B) (q z : K) (s : Kˣ)
    (hM : tr (x * σ) = z * tr x) :
    tr (x * ((↑s⁻¹ : K) • (q • (1 : B) - σ))) = ((q - z) * (↑s⁻¹ : K)) * tr x := by
  rw [Algebra.mul_smul_comm, mul_sub, Algebra.mul_smul_comm, mul_one, map_smul, map_sub,
    map_smul, hM, smul_eq_mul, smul_eq_mul]
  ring

/-- At convention D (`(u : K) = q² + 1`, `(s : K) = q + q⁻¹`) the Jones parameter is `q² · u⁻²`. -/
theorem jonesParam_convD (q u s : Kˣ) (hu : (u : K) = (q : K) ^ 2 + 1)
    (hs : (s : K) = (q : K) + (↑q⁻¹ : K)) :
    ((q : K) - (q : K) ^ 3 * (↑u⁻¹ : K)) * (↑s⁻¹ : K) = (q : K) ^ 2 * (↑u⁻¹ : K) ^ 2 := by
  have hsu : (s : K) * (q : K) = (u : K) := by
    rw [hs, hu]
    linear_combination q.mul_inv
  have hnum : (q : K) - (q : K) ^ 3 * (↑u⁻¹ : K) = (q : K) * (↑u⁻¹ : K) := by
    calc (q : K) - (q : K) ^ 3 * (↑u⁻¹ : K)
        = (q : K) * ((u : K) * (↑u⁻¹ : K)) - (q : K) ^ 3 * (↑u⁻¹ : K) := by
            rw [u.mul_inv, mul_one]
      _ = (q : K) * (↑u⁻¹ : K) := by rw [hu]; ring
  have hsinv : (↑s⁻¹ : K) = (q : K) * (↑u⁻¹ : K) := by
    calc (↑s⁻¹ : K) = (↑s⁻¹ : K) * ((u : K) * (↑u⁻¹ : K)) := by rw [u.mul_inv, mul_one]
      _ = ((↑s⁻¹ : K) * (s : K)) * ((q : K) * (↑u⁻¹ : K)) := by rw [← hsu]; ring
      _ = (q : K) * (↑u⁻¹ : K) := by rw [s.inv_mul, one_mul]
  rw [hnum, hsinv]
  ring

/-- The index `1/τ_J` at convention D is `[2]_q² = (q + q⁻¹)²`. -/
theorem jonesIndex_convD (q : Kˣ) :
    ((q : K) ^ 2 + 1) ^ 2 * (↑q⁻¹ : K) ^ 2 = ((q : K) + (↑q⁻¹ : K)) ^ 2 := by
  have h1 : ((q : K) ^ 2 + 1) * (↑q⁻¹ : K) = (q : K) + (↑q⁻¹ : K) := by
    linear_combination (q : K) * q.mul_inv
  calc ((q : K) ^ 2 + 1) ^ 2 * (↑q⁻¹ : K) ^ 2
      = (((q : K) ^ 2 + 1) * (↑q⁻¹ : K)) ^ 2 := by ring
    _ = ((q : K) + (↑q⁻¹ : K)) ^ 2 := by rw [h1]

end Generic

/-- Over any strictly ordered commutative ring, for every unit `q`,
the convention-D index `(q + q⁻¹)²` is at least `4`. -/
theorem four_le_jonesIndex {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (q : Kˣ) : 4 ≤ ((q : K) + (↑q⁻¹ : K)) ^ 2 := by
  have h1 : (q : K) * (↑q⁻¹ : K) = 1 := q.mul_inv
  nlinarith [sq_nonneg ((q : K) - (↑q⁻¹ : K))]

end QOU.QuantumObservableUniverse.JonesIndex
