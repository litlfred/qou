/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.Real.Sqrt
import QOU.MassTheory.LeptonEquipartitionIndependence

/-!
# Independence of the tau's balance over the real numbers

`LeptonReading.premises_and_balance_iff` over `ℝ`, with the square roots written out. So its
hypotheses are not empty. For every `q` with `ħ_q ≠ 0`, every `v > ħ_q²` and every electron root
`x > 0`, the volume rule gives the muon root `y`. Every `t > y` then satisfies the other premises,
and exactly one of them satisfies the balance. The volume `v` and `q` are free parameters. No
measured value is used.

Archimedean step: `balance_independent_real` (square roots of positive reals).
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.LeptonEquipartitionIndependenceReal

open QOU.MassTheory.MuonRelation QOU.MassTheory.LeptonReading

/-- **Independence over `ℝ`.** -/
theorem balance_independent_real {q v x y : ℝ} (hq : hbarQ q ≠ 0) (hv : hbarQ q ^ 2 < v)
    (hx : 0 < x) (hy : y = x * √(v / hbarQ q ^ 2)) :
    x < y ∧ y < 2 * (x + y) + √(3 * (x ^ 2 + 4 * x * y + y ^ 2)) ∧
      ∀ t, y < t → PremisesWithoutBalance q v ![x, y, t] ∧
        (KoideBalance ![x, y, t] ↔ t = 2 * (x + y) + √(3 * (x ^ 2 + 4 * x * y + y ^ 2))) := by
  have hh : 0 < hbarQ q ^ 2 := by positivity
  have hs : 1 < √(v / hbarQ q ^ 2) := by
    rw [Real.lt_sqrt zero_le_one]; simpa using (one_lt_div hh).mpr hv
  have hxy : x < y := hy ▸ lt_mul_of_one_lt_right hx hs
  have hpos : 0 < 3 * (x ^ 2 + 4 * x * y + y ^ 2) := by
    have := hx.trans hxy
    positivity
  refine ⟨hxy, premises_and_balance_iff (fun a ha => isUnit_iff_ne_zero.mpr ha.ne') hx hxy
    ⟨isUnit_iff_ne_zero.mpr hq, ?_⟩ (Real.sqrt_pos.mpr hpos) (Real.sq_sqrt hpos.le)⟩
  rw [hy, mul_pow, Real.sq_sqrt (div_pos (hh.trans hv) hh).le, Ring.inverse_eq_inv']
  ring

end QOU.Transcendental.MassTheory.LeptonEquipartitionIndependenceReal
