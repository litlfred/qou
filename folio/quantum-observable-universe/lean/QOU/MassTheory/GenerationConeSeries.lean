/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.MuonConeBlochMass

/-!
# The cone sum in `n` Jackson directions

`QOU.MassTheory.MuonRelation.coneSeries` is the cone sum over `ℕ²`, which inverts `(1 − p)²`. The
per-generation length-scale probe (`computations/probes/generation_length_scale`, rule S1) reads a
generation with `n` cone directions; this file proves that the cone sum in `n` directions inverts
`(1 − p)ⁿ`, so it is `ħ_q⁻ⁿ` under `p ↦ q⁻¹`, and that one more direction multiplies it by `1/ħ_q`.

Ring-first, formal power series, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.MuonRelation

open PowerSeries

variable (R : Type*) [CommRing R]

/-- The cone sum in `n` directions: the product of `n` geometric series. -/
noncomputable def coneSeriesN (n : ℕ) : R⟦X⟧ := geomSeries R ^ n

/-- **It inverts `(1 − p)ⁿ`.** -/
theorem one_sub_X_pow_mul_coneSeriesN (n : ℕ) : (1 - X) ^ n * coneSeriesN R n = 1 := by
  rw [coneSeriesN, ← mul_pow, one_sub_X_mul_geomSeries, one_pow]

/-- Two directions give the muon's cone sum. -/
theorem coneSeriesN_two : coneSeriesN R 2 = coneSeries R := by
  rw [coneSeriesN, coneSeries, sq]

/-- **One more direction is one more factor `1/(1 − p)`.** -/
theorem coneSeriesN_succ (n : ℕ) : coneSeriesN R (n + 1) = geomSeries R * coneSeriesN R n := by
  rw [coneSeriesN, coneSeriesN, pow_succ, mul_comm]

variable {R} {K : Type*} [CommRing K]

/-- Under `φ(p) = q⁻¹`, `ħ_qⁿ · φ(cone_n) = 1`. -/
theorem hbarQ_pow_mul_coneSeriesN (φ : R⟦X⟧ →+* K) {q : K} (hp : φ X = Ring.inverse q) (n : ℕ) :
    hbarQ q ^ n * φ (coneSeriesN R n) = 1 := by
  rw [hbarQ_eq_map φ hp, ← map_pow, ← map_mul, one_sub_X_pow_mul_coneSeriesN, map_one]

end QOU.MassTheory.MuonRelation
