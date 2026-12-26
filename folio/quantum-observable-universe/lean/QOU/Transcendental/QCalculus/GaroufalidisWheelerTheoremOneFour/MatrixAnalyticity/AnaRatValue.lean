/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.MatrixAnalyticity.AnaDiffCoef

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ana_ratValue`

Analyticity of matrices of functions.

Archimedean step: T3 `ana_ratValue`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev Module.End

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

open QOU.QCalculus.GaroufalidisWheelerHypergeometric (Param a b)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]

theorem ana_ratValue {A B : E → Fin (n + 1) → ℂ} {q t : E → ℂ} {x : E} (integrand : ∀ i, MultiAnalytic (fun y => A y i) x) (hB : ∀ i, MultiAnalytic (fun y => B y i) x)
    (hq : MultiAnalytic q x) (ht : MultiAnalytic t x) (h0 : q x ≠ 0) (h1 : 1 - t x ≠ 0) (hP : ∀ k : ℕ, diffCoef (A x) (B x) (q x) (n + 1) (q x ^ k * t x) ≠ 0) (m : ℕ) :
    MultiAnalytic (fun y => ratValue (n + 1) (diffCoef (A y) (B y) (q y)) (q y) (t y) m) x := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    by_cases hm : m < n + 1
    · by_cases h2 : m = 0
      · have : (fun y => ratValue (n + 1) (diffCoef (A y) (B y) (q y)) (q y) (t y) m) = fun y => (1 - t y)⁻¹ := by
          funext y; rw [ratValue, dif_pos hm, if_pos h2]
        rw [this]; exact ((MultiAnalytic.const 1).sub ht).inv h1
      · have : (fun y => ratValue (n + 1) (diffCoef (A y) (B y) (q y)) (q y) (t y) m) = fun y => 0 := by
          funext y; rw [ratValue, dif_pos hm, if_neg h2]
        rw [this]; exact MultiAnalytic.const 0
    · have : (fun y => ratValue (n + 1) (diffCoef (A y) (B y) (q y)) (q y) (t y) m) = fun y =>
          -(∑ s : Fin (n + 1), diffCoef (A y) (B y) (q y) s (q y ^ (m - (n + 1)) * t y) * ratValue (n + 1) (diffCoef (A y) (B y) (q y)) (q y) (t y) (m - (n + 1) + s)) /
            diffCoef (A y) (B y) (q y) (n + 1) (q y ^ (m - (n + 1)) * t y) := by
        funext y; rw [ratValue, dif_neg hm]
      rw [this]
      have ht' := (hq.pow (m - (n + 1))).mul ht
      refine MultiAnalytic.div (MultiAnalytic.neg (MultiAnalytic.sum _ fun s _ => (ana_diffCoef integrand hB hq ht' h0 s).mul (ih _ (by have := s.2; omega)))) (ana_diffCoef integrand hB hq ht' h0 _) (hP _)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
