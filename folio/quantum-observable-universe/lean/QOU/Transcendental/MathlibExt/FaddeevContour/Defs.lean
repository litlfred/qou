/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevExtensionBound

/-!
# The integrand of the state integral: definitions

-- Ref: [garoufalidis-wheeler-modular] §3.3.

`extension b` has its poles on the cone `-(m b⁻¹ + n b)`, `m, n ≥ 0`. `recip b` is its reciprocal, written without a
division, so that its poles lie on the opposite cone. The integrand is a product of `r` factors of each kind and an
exponential. Definitions only.
-/

set_option autoImplicit false

open Set Filter Topology

namespace Complex.Faddeev

/-- `w` is on the cone `-(m b⁻¹ + n b)`, `m, n ≥ 0`: the poles of `extension b`. -/
def Pole (b w : ℂ) : Prop := ∃ m n : ℕ, w = -(m * b⁻¹ + n * b)

/-- The reciprocal of `extension b`. -/
noncomputable def recip (b w : ℂ) : ℂ := extension b (b + b⁻¹ - w) / gauss b w

/-- `Π_j E(w + B_j) · Π_i E(w + A_i)⁻¹ · e^{-2πi z w}`. -/
noncomputable def integrand {ι : Type*} [Fintype ι] (b z : ℂ) (A B : ι → ℂ) (w : ℂ) : ℂ :=
  (∏ j, extension b (w + B j)) * (∏ i, recip b (w + A i)) * exp (-(2 * Real.pi * I * z * w))

end Complex.Faddeev
