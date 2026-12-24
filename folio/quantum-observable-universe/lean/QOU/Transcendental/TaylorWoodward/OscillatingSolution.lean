/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingSolution.WkbResidual

/-!
# The oscillating approximate solution of a three-term recurrence

`A cos (φ/h + c)` with `φ' = θ` and `A² sin θ` constant solves `u (x+h) + u (x-h) = 2 cos θ(x) u x` up to
`O(h²)`. The statement is about the values at the three points, so it needs no differentiability: `A₁` and
`θ₁` stand for the derivatives, and `2 A₁ sin θ + A₀ θ₁ cos θ = 0` for `A² sin θ` constant.
-/
