/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.Real.Sqrt
import QOU.MassTheory.LeptonEquipartitionIndependence

/-!
# Independence of the tau's balance over the real numbers

`LeptonReading.balance_independent` over `ℝ`, where the square roots it needs exist. So its
hypotheses are not empty: for every `q ≠ 0, 1`, every `v > ħ_q²` and every electron root `x > 0`
there is a muon obeying the volume rule, one tau with the balance and one without it. The volume
`v` and `q` are free parameters. No measured value is used.
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.LeptonEquipartitionIndependenceReal

open QOU.MassTheory.MuonRelation QOU.MassTheory.LeptonReading

/-- **Independence over `ℝ`.** -/
theorem balance_independent_real {q v x : ℝ} (hq : hbarQ q ≠ 0) (hv : hbarQ q ^ 2 < v)
    (hx : 0 < x) :
    ∃ y, x < y ∧ (∃ t, y < t ∧ LeptonTwoRuleReading q v ![x, y, t]) ∧
      ∃ t, y < t ∧ PremisesWithoutBalance q v ![x, y, t] ∧ ¬ KoideBalance ![x, y, t] := by
  have hh : 0 < hbarQ q ^ 2 := by positivity
  have hvh : 1 < v / hbarQ q ^ 2 := (one_lt_div hh).mpr hv
  have hs : 1 < √(v / hbarQ q ^ 2) := by
    rw [Real.lt_sqrt zero_le_one]; simpa using hvh
  have hxy : x < x * √(v / hbarQ q ^ 2) := lt_mul_of_one_lt_right hx hs
  have hpos : 0 < 3 * (x ^ 2 + 4 * x * (x * √(v / hbarQ q ^ 2)) +
      (x * √(v / hbarQ q ^ 2)) ^ 2) := by positivity
  refine ⟨_, hxy, balance_independent (fun a ha => isUnit_iff_ne_zero.mpr ha.ne') hx hxy
    ⟨isUnit_iff_ne_zero.mpr hq, ?_⟩ (Real.sqrt_pos.mpr hpos) (Real.sq_sqrt hpos.le)⟩
  rw [mul_pow, Real.sq_sqrt (by positivity), Ring.inverse_eq_inv']
  ring

end QOU.Transcendental.MassTheory.LeptonEquipartitionIndependenceReal
