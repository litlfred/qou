import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import QOU.Core.RingInverse
import QOU.BringsSurface.PlanckStepAtomicity
import QOU.Core.QStep

/-!
# Unified Layer-I Grain, Thomae–Jackson UV Ceiling, and Atomic Clock Scaling

Bridge backing `rem:spacetime-length-distance-layers`:
1. **Tier 1 (`[CommRing K]`, `q` and `q - 1` units):** the single dimensionless grain
   `hbarQ q = 1 - q⁻¹` generates the full-circuit tick `planckTick q = (hbarQ q)⁻¹`
   with `hbarQ q * planckTick q = 1`, internal `G_Planck = 1`, and the exact
   Thomae–Jackson geometric partial sum `∑_{j < N} (q⁻¹)^j = (1 - (q⁻¹)^N) / (1 - q⁻¹)`.
   Inverses are `Ring.inverse`.
2. **Tier 2 (the same with a linear order, `1 < q`):**
   every finite Thomae–Jackson proper-time partial sum is strictly bounded above
   by `planckTick q = (1 - q⁻¹)⁻¹`.
3. **Atomic-step clock scaling (`PlanckStepAtomicity` → `SubstrateClockUniqueness`):**
   on an atomic step monoid, any additive clock is an exact scalar multiple of a
   Reeb circuit clock calibrated to `planckTick q` per generator step.
-/

-- Ref: [leitner2026] information-theory, rem:spacetime-length-distance-layers
namespace QOU.InformationTheory.UnifiedClockScaleLayers

open scoped BigOperators
open QOU.AlgebraicSubstrate.SubstrateClock

section GenericRing

variable {K : Type*} [CommRing K]

/-- Dimensionless Layer-I substrate grain `ℏ_q = 1 - q⁻¹`. -/
noncomputable def hbarQ (q : K) : K := QStep.stepBwd (Ring.inverse q)

/-- Full-circuit Reeb/Planck tick `t_P(q) = ℏ_q⁻¹`. -/
noncomputable def planckTick (q : K) : K := Ring.inverse (hbarQ q)

/-- `q · ℏ_q = q - 1`. -/
theorem mul_hbarQ {q : K} (hq : IsUnit q) : q * hbarQ q = q - 1 := by
  unfold hbarQ QStep.stepBwd
  linear_combination -Ring.mul_inverse_cancel q hq

/-- `ℏ_q` is a unit exactly when `q - 1` is. -/
theorem hbarQ_isUnit {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) : IsUnit (hbarQ q) :=
  isUnit_of_mul_isUnit_right (by rw [mul_hbarQ hq]; exact hq1)

/-- Exact Layer-I circuit identity `ℏ_q · t_P(q) = 1` wherever `q` and `q - 1` are units. -/
theorem hbarQ_mul_planckTick {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    hbarQ q * planckTick q = 1 :=
  Ring.mul_inverse_cancel _ (hbarQ_isUnit hq hq1)

/-- Rational form `t_P(q) = q / (q - 1)`. -/
theorem planckTick_eq_div {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    planckTick q = q * Ring.inverse (q - 1) := by
  apply QOU.Core.RingInverse.inverse_eq_of_mul_eq_one
  linear_combination Ring.inverse (q - 1) * mul_hbarQ hq + Ring.mul_inverse_cancel _ hq1

/-- Thomae–Jackson UV geometric partial sum, division-free:
`ℏ_q · ∑_{j < N} (q⁻¹)^j = 1 - (q⁻¹)^N` over any commutative ring. -/
theorem hbarQ_mul_jackson_sum (q : K) (N : ℕ) :
    hbarQ q * (∑ j ∈ Finset.range N, Ring.inverse q ^ j) = 1 - Ring.inverse q ^ N := by
  unfold hbarQ QStep.stepBwd
  exact mul_neg_geom_sum _ _

/-- Thomae–Jackson UV geometric partial sum `(1 - (q⁻¹)^N) · t_P(q)`. -/
theorem jackson_uv_geom_sum {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1)) (N : ℕ) :
    (∑ j ∈ Finset.range N, Ring.inverse q ^ j) = (1 - Ring.inverse q ^ N) * planckTick q := by
  linear_combination planckTick q * hbarQ_mul_jackson_sum q N
    - (∑ j ∈ Finset.range N, Ring.inverse q ^ j) * hbarQ_mul_planckTick hq hq1

end GenericRing

section OrderedRing

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Over any ordered commutative ring with `1 < q` and `q`, `q - 1` units, the finite
Thomae–Jackson UV partial sum is strictly bounded above by the full-circuit tick
`t_P(q) = (1 - q⁻¹)⁻¹`. -/
theorem jackson_uv_sum_lt_planckTick {q : K} (hq : 1 < q) (hu : IsUnit q)
    (hu1 : IsUnit (q - 1)) (N : ℕ) :
    (∑ j ∈ Finset.range N, Ring.inverse q ^ j) < planckTick q := by
  have hq0 : (0 : K) < q := lt_trans zero_lt_one hq
  have hpow : 0 < Ring.inverse q ^ N :=
    pow_pos (QOU.Core.RingInverse.inverse_pos_of_pos hq0 hu) N
  have htick : 0 < planckTick q := by
    rw [planckTick_eq_div hu hu1]
    exact mul_pos hq0 (QOU.Core.RingInverse.inverse_pos_of_pos (sub_pos.mpr hq) hu1)
  rw [jackson_uv_geom_sum hu hu1]
  linarith [mul_pos hpow htick]

end OrderedRing

section AtomicClockBridge

variable {M : Type*} [AddCommMonoid M] {K : Type*} [CommRing K] [CharZero K]

/-- Under `PlanckStepAtomicity`, any additive substrate clock `T` (e.g. Borel or
Thomae–Jackson proper time) scales strictly proportionally to a Reeb clock `T_reeb`
calibrated to `planckTick q` on the atomic generator `g`, with ratio `T g * hbarQ q`. -/
theorem atomic_clock_scales_with_planckTick [PlanckStepAtomicity M]
    {q : K} (hq : IsUnit q) (hq1 : IsUnit (q - 1))
    (T_reeb T : M → K) (hR : IsClock T_reeb) (hT : IsClock T) :
    ∃ lam : K, lam ≠ 0 ∧ ∀ a : M, T a = (lam * (hbarQ q * planckTick q)) * T_reeb a := by
  obtain ⟨lam, hlam, hprop⟩ := clocks_agree_up_to_scale (M := M) (K := K) T T_reeb hT hR
  refine ⟨lam, hlam, fun a => ?_⟩
  rw [hbarQ_mul_planckTick hq hq1, mul_one]
  exact hprop a

end AtomicClockBridge

end QOU.InformationTheory.UnifiedClockScaleLayers
