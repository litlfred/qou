/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SelfDualityMatrix.NodeConstSelf

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Proposition 3.1: `nodeSol_denom_self`

A step of the proof of equation (119), the self-duality of the solution matrices.

Archimedean step: T3 `nodeSol_denom_self`

-- Ref: [garoufalidis-wheeler-modular] §3.2, Proposition 3.1.
-/

open Finset

open Polynomial (aeval)

open MathlibExt.QPochhammerTheta MathlibExt.QDifference

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {n : ℕ} {A B : Fin (n + 1) → ℂ} {q t β : ℂ}

namespace Separated

/-- A denominator parameter is divided by `q`, at its own node. -/
theorem nodeSol_denom_self (h : Separated A B q) {i : Fin (n + 1)}
    (h' : Separated A (Function.update B i β) q) (hi : i ≠ 0) (hB : B i = q * β)
    (ht : ‖t‖ < 1) (h0 : t ≠ 0) :
    nodeSol A B q i t - β * nodeSol A B q i (q * t)
      = (1 - β) * nodeSol A (Function.update B i β) q i t := by
  have hq := h.q0
  have hb0 := h'.b0 i
  rw [Function.update_self] at hb0
  have hr : β * (q / B i) = 1 := by rw [hB]; field_simp
  have h1 := qhSeries_succ (h.ok i t) ht i (by
    change q * B i / B i = q; rw [mul_div_assoc, div_self (h.b0 i), mul_one])
  rw [h.nodeSol_series i ht h0, hr, one_mul, nodeParam, nodeParam, h1, ← mul_assoc,
    nodeConst_self h h' hi hB h0, nodeSol,
    qhCont_eq_qhSeries (w := nodeParam A (Function.update B i β) q i t) ht, nodeParam,
    Function.update_self, ← mul_assoc]
  have e4 : (t, (fun m => q * (q * A m / B i)), (fun m => if m = i then q else q * (q * B m / B i)),
      q) = ((t, (fun m => q * A m / β), (fun m => q * Function.update B i β m / β), q) :
        SeriesParam (Fin (n + 1))) := by
    refine congrArg (Prod.mk t) (congrArg₂ Prod.mk (funext fun m => ?_)
      (congrArg₂ Prod.mk (funext fun m => ?_) rfl))
    · simp only [hB]; field_simp
    · by_cases hm : m = i
      · subst hm; simp only [if_true, Function.update_self]; field_simp
      · simp only [if_neg hm, Function.update_of_ne hm, hB]; field_simp
  rw [e4]
  ring

end Separated

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
