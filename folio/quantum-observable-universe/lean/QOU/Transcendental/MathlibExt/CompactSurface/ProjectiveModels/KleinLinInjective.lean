/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Projective curves as Riemann surfaces: `kleinLin_injective`

Archimedean step: T3 `kleinLin_injective`
-/

open Complex

namespace CompactSurface

/-- The circulant change of coordinates that carries Klein's quartic to `𝒞_t`. -/
def kleinLin (w : ℂ) : (Fin 3 → ℂ) →ₗ[ℂ] (Fin 3 → ℂ) where
  toFun v := ![(1 + w + w ^ 3 + w ^ 4) * v 1 + (w ^ 2 + w ^ 3) * v 0 + v 2,
    (1 + w + w ^ 3 + w ^ 4) * v 0 + (w ^ 2 + w ^ 3) * v 2 + v 1,
    (1 + w + w ^ 3 + w ^ 4) * v 2 + (w ^ 2 + w ^ 3) * v 1 + v 0]
  map_add' v v' := funext fun i => by
    fin_cases i <;> simp <;> ring
  map_smul' c v := funext fun i => by
    fin_cases i <;> simp <;> ring

theorem kleinLin_injective {w : ℂ} (hw : 1 + w + w ^ 2 + w ^ 3 + w ^ 4 + w ^ 5 + w ^ 6 = 0) : Function.Injective (kleinLin w) := by
  refine (injective_iff_map_eq_zero _).2 fun v h => ?_
  set a := 1 + w + w ^ 3 + w ^ 4 with ha
  set b := w ^ 2 + w ^ 3 with hb
  have e0 : a * v 1 + b * v 0 + v 2 = 0 := congrFun h 0
  have e1 : a * v 0 + b * v 2 + v 1 = 0 := congrFun h 1
  have e2 : a * v 2 + b * v 1 + v 0 = 0 := congrFun h 2
  have hd : a ^ 3 + b ^ 3 + 1 - 3 * a * b ≠ 0 := fun h0 => by
    have h2 : (1 : ℂ) = 0 := by
      rw [ha, hb] at h0
      linear_combination (3*w^5/14 + w^4/28 + w^3/14 + 5*w^2/28 - w/28 + 2/7) * h0 + (-3*w^11/14
          - 13*w^10/28 - w^9/7 - 3*w^8/4 - 53*w^7/28 + w^6/28 + 11*w^5/28 - 55*w^4/28 + w^3/7 +
          15*w^2/28 - 17*w/14 + 3/7) * hw
    exact one_ne_zero h2
  have z1 : v 1 = 0 := (mul_eq_zero.1 (show (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * v 1 = 0 by
    linear_combination (a ^ 2 - b) * e0 + (1 - a * b) * e1 + (b ^ 2 - a) * e2)).resolve_left hd
  have z0 : v 0 = 0 := (mul_eq_zero.1 (show (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * v 0 = 0 by
    linear_combination (b ^ 2 - a) * e0 + (a ^ 2 - b) * e1 + (1 - a * b) * e2)).resolve_left hd
  have z2 : v 2 = 0 := (mul_eq_zero.1 (show (a ^ 3 + b ^ 3 + 1 - 3 * a * b) * v 2 = 0 by
    linear_combination (1 - a * b) * e0 + (b ^ 2 - a) * e1 + (a ^ 2 - b) * e2)).resolve_left hd
  funext i
  fin_cases i <;> assumption

end CompactSurface
