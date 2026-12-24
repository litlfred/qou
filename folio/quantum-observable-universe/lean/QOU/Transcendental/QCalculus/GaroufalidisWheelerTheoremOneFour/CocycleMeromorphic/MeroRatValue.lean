/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.CocycleMeromorphic.MeroMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `mero_ratValue`

The continued cocycle of `S` is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `mero_ratValue`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ}

theorem mero_ratValue (A B : Fin (n + 1) → ℂ) (q : ℂ) {t : ℂ → ℂ} {x : ℂ} (ht : MeromorphicAt t x) (m : ℕ) :
    MeromorphicAt (fun y => ratValue (n + 1) (diffCoef A B q) q (t y) m) x := by
  have hP : ∀ s k, MeromorphicAt (fun y => diffCoef A B q s (q ^ k * t y)) x := fun s k =>
    (MeromorphicAt.const _ x).sub (((MeromorphicAt.const _ x).mul ht).mul (MeromorphicAt.const _ x))
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    by_cases hm : m < n + 1
    · by_cases h2 : m = 0
      · have : (fun y => ratValue (n + 1) (diffCoef A B q) q (t y) m) = fun y => (1 - t y)⁻¹ := by funext y; rw [ratValue, dif_pos hm, if_pos h2]
        rw [this]; exact ((MeromorphicAt.const 1 x).sub ht).inv
      · have : (fun y => ratValue (n + 1) (diffCoef A B q) q (t y) m) = fun y => 0 := by funext y; rw [ratValue, dif_pos hm, if_neg h2]
        rw [this]; exact MeromorphicAt.const 0 x
    · have : (fun y => ratValue (n + 1) (diffCoef A B q) q (t y) m) = fun y =>
          -(∑ s : Fin (n + 1), diffCoef A B q s (q ^ (m - (n + 1)) * t y) * ratValue (n + 1) (diffCoef A B q) q (t y) (m - (n + 1) + s)) / diffCoef A B q (n + 1) (q ^ (m - (n + 1)) * t y) := by
        funext y; rw [ratValue, dif_neg hm]
      rw [this]
      exact (mero_sum _ fun s _ => (hP _ _).mul (ih _ (by have := s.2; omega))).neg.div (hP _ _)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
