import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The critical-point equation and the edge lengths: the algebra

Two groups of four angles have the sums `P` and `-P`, with `c = cos P` and `s = sin P`. Here `cp`,
`cq`, `cp'`, `cq'` and `sp`, …, are the cosines and sines of the partial sums, and `a₁`, `b₁`, `a₂`,
`b₂` are products of two sines. The critical-point equation is `a₁ a₂ = b₁ b₂`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedChain

variable {R : Type*} [CommRing R]

/-- The sum and the difference of the two sides, on the critical-point equation. -/
theorem critical_edge {a₁ b₁ a₂ b₂ cp cq cp' cq' sp sq sp' sq' c s d N M : R}
    (h : a₁ * a₂ = b₁ * b₂)
    (q₀ : cp ^ 2 + cq ^ 2 - 2 * c * cp * cq = s ^ 2)
    (q₁ : cp' ^ 2 + cq' ^ 2 - 2 * c * cp' * cq' = s ^ 2)
    (b₀ : cp * cq' + cq * cp' - c * (cp * cp' + cq * cq') = s ^ 2 * d)
    (r₁ : cp - c * cq = s * sq) (r₂ : cq - c * cp = s * sp) (r₃ : cq' - c * cp' = -(s * sp'))
    (r₄ : cp' - c * cq' = -(s * sq'))
    (hN : 4 * N = (cp + 2 * a₁) ^ 2 + (cq + 2 * b₁) ^ 2 -
      2 * c * (cp + 2 * a₁) * (cq + 2 * b₁) - s ^ 2)
    (hM : 4 * M = (cp' + 2 * a₂) ^ 2 + (cq' + 2 * b₂) ^ 2 -
      2 * c * (cp' + 2 * a₂) * (cq' + 2 * b₂) - s ^ 2) :
    4 * (N * a₂ ^ 2 + M * b₁ ^ 2) = 2 * ((cp + 2 * a₁) * (cq' + 2 * b₂) +
      (cp' + 2 * a₂) * (cq + 2 * b₁) - c * ((cp + 2 * a₁) * (cp' + 2 * a₂) +
        (cq + 2 * b₁) * (cq' + 2 * b₂)) - s ^ 2 * d) * (a₂ * b₁) ∧
    4 * (N * a₂ ^ 2 - M * b₁ ^ 2) =
      4 * s * (a₂ * b₁ * (b₂ * sq + a₂ * sp + a₁ * sp' + b₁ * sq')) := by
  constructor
  · linear_combination a₂ ^ 2 * hN + b₁ ^ 2 * hM + a₂ ^ 2 * q₀ + b₁ ^ 2 * q₁ - 2 * a₂ * b₁ * b₀ +
      2 * (2 * a₁ * a₂ - 2 * a₂ * c * cq + 2 * a₂ * cp - 2 * b₁ * b₂ + 2 * b₁ * c * cp' -
        2 * b₁ * cq') * h
  · linear_combination a₂ ^ 2 * hN - b₁ ^ 2 * hM + a₂ ^ 2 * q₀ - b₁ ^ 2 * q₁ +
      4 * a₁ * a₂ ^ 2 * r₁ + 4 * b₁ * a₂ ^ 2 * r₂ - 4 * b₁ ^ 2 * b₂ * r₃ - 4 * b₁ ^ 2 * a₂ * r₄ +
      2 * (2 * a₁ * a₂ - 4 * a₂ * b₁ * c + 2 * a₂ * s * sq + 2 * b₁ * b₂ - 2 * b₁ * s * sp') * h

end QOU.HyperbolicVolume.TruncatedChain
