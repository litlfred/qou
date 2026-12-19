import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Nat.Totient
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.NumberTheory.Divisors
import QOU.Core.NormSumGeneric

/-!
# `KloostermanSelbergDual`, step 1 of 2: `norm_e`

Split from `QOU.Transcendental.Zeta.KloostermanSelbergDual` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KloostermanSelbergDual.lean`.

Archimedean step: T1 norm_e
-/

namespace QOU.Transcendental.Zeta.KloostermanSelbergDual

open Complex

/-- The additive character `e(x) = exp(2π i x)` on the reals. -/
noncomputable def e (x : ℝ) : ℂ := Complex.exp (2 * Real.pi * Complex.I * x)

/-- The **Kloosterman sum** `S(m, n; c) = Σ_{0 ≤ x < c, gcd(x, c) = 1} e((m x + n x̄)/c)`, where
`x̄` is the inverse of `x` modulo `c` (Mathlib's `ZMod` inverse, read back as a natural number). -/
noncomputable def kloostermanSum (m n : ℤ) (c : ℕ) : ℂ :=
  ∑ x ∈ (Finset.range c).filter c.Coprime,
    e (((m * (x : ℤ) + n * ((((x : ZMod c)⁻¹ : ZMod c)).val : ℤ) : ℤ) : ℝ) / c)

theorem norm_e (x : ℝ) : ‖e x‖ = 1 := by
  unfold e
  rw [show (2 * Real.pi * Complex.I * x : ℂ) = ((2 * Real.pi * x : ℝ) : ℂ) * Complex.I by
    push_cast; ring]
  exact Complex.norm_exp_ofReal_mul_I _

end QOU.Transcendental.Zeta.KloostermanSelbergDual
