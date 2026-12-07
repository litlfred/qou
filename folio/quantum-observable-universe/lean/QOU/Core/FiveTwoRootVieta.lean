import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Vieta for the 5₂ unit cubic's root labelling, over a commutative ring

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.FiveTwoRootLabelling`**
(per-theorem transcendental strangler, milestone `qou-tnz0`; `skills/local/qou-lean-rules.md`
§7e). In the source file these were stated at the concrete labelling
`t = realRootPath φ`, `(y₂, y₃) = Ypair φ`, `c = cos φ`, over `ℂ`. Nothing in them uses
analysis: each is a polynomial identity in `ℤ[c, t, y₂, y₃, x]` modulo the relations

    y₂ + y₃ = −(t − 2c),     y₂·y₃ = t² − 2ct + 2c + 1,     t³ − 2ct² + (2c+1)t − 1 = 0,

that is, `t` is a root of the unit cubic and `y₂, y₃` are the roots of its quadratic
cofactor `Y² + βY + γ`, `β = t − 2c`, `γ = t² − 2ct + 2c + 1`. So each is proved here over
any commutative ring `R`, with those relations as hypotheses. The Transcendental file
supplies them once at the concrete labelling (`Ypair_vieta`). Names and namespace are kept.

-- Ref: [leitner2026] bean qou-glbl
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle

variable {R : Type*} [CommRing R] {c t y₂ y₃ x : R}

/-- `e₁ = t + y₂ + y₃ = 2c`. -/
theorem vieta_e1 (hs : y₂ + y₃ = -(t - 2 * c)) : t + y₂ + y₃ = 2 * c := by
  linear_combination hs

/-- `e₂ = t·y₂ + t·y₃ + y₂y₃ = 2c + 1`. -/
theorem vieta_e2 (hs : y₂ + y₃ = -(t - 2 * c))
    (hp : y₂ * y₃ = t ^ 2 - 2 * c * t + 2 * c + 1) :
    t * y₂ + t * y₃ + y₂ * y₃ = 2 * c + 1 := by
  linear_combination t * hs + hp

/-- `e₃ = t·y₂·y₃ = 1`: `t·γ = 1` is the cubic at `t`. -/
theorem vieta_e3 (hp : y₂ * y₃ = t ^ 2 - 2 * c * t + 2 * c + 1)
    (ht : t ^ 3 - 2 * c * t ^ 2 + (2 * c + 1) * t - 1 = 0) :
    t * y₂ * y₃ = 1 := by
  linear_combination t * hp + ht

/-- **`hv₁`**, the `x`-cleared form of `e₁` on `2cx = x² + 1` (the unit circle, `c = Re x`). -/
theorem vieta_hv1 (hx : 2 * c * x = x ^ 2 + 1) (hs : y₂ + y₃ = -(t - 2 * c)) :
    x * (t + y₂ + y₃) = x ^ 2 + 1 := by
  linear_combination x * hs + hx

/-- **`hv₂`**, the `x`-cleared form of `e₂`. -/
theorem vieta_hv2 (hx : 2 * c * x = x ^ 2 + 1) (hs : y₂ + y₃ = -(t - 2 * c))
    (hp : y₂ * y₃ = t ^ 2 - 2 * c * t + 2 * c + 1) :
    x * (t * y₂ + t * y₃ + y₂ * y₃) = x ^ 2 + x + 1 := by
  linear_combination x * (t * hs + hp) + hx

/-- **The quadratic cofactor vanishes at both members of the pair.** -/
theorem pair_quadratic_zero (hs : y₂ + y₃ = -(t - 2 * c))
    (hp : y₂ * y₃ = t ^ 2 - 2 * c * t + 2 * c + 1) :
    y₂ ^ 2 + (t - 2 * c) * y₂ + (t ^ 2 - 2 * c * t + 2 * c + 1) = 0 ∧
    y₃ ^ 2 + (t - 2 * c) * y₃ + (t ^ 2 - 2 * c * t + 2 * c + 1) = 0 := by
  constructor
  · linear_combination y₂ * hs - hp
  · linear_combination y₃ * hs - hp

/-- **A root of the cofactor is a root of the cubic.**
`p(Y) = (Y − t)(Y² + βY + γ) + p(t)`, so `p(t) = 0` and a cofactor root give `p(Y) = 0`. -/
theorem cubic_of_cofactor {Y : R} (ht : t ^ 3 - 2 * c * t ^ 2 + (2 * c + 1) * t - 1 = 0)
    (hY : Y ^ 2 + (t - 2 * c) * Y + (t ^ 2 - 2 * c * t + 2 * c + 1) = 0) :
    Y ^ 3 - 2 * c * Y ^ 2 + (2 * c + 1) * Y - 1 = 0 := by
  linear_combination (Y - t) * hY + ht

end QOU.QBeta.FiveTwoDeformedSaddle
