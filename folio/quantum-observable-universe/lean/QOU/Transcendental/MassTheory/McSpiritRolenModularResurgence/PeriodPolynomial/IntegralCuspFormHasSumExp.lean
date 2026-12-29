import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Flat

/-!
# `IntegralCuspForm.hasSum_exp`

A step of `PeriodPolynomial`.

Archimedean step: T2 IntegralCuspForm.hasSum_exp
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- **Foundation: a cusp form of integral weight `k` on `Γ₀(N)`**, by its `q`-expansion. Vanishing
is asked at `i∞` only; the statements below do not use it at the other cusps. -/
structure IntegralCuspForm (N k : ℕ) where
  f : ℂ → ℂ
  a : ℕ → ℂ
  a_zero : a 0 = 0
  qExpansion : ∀ z ∈ upperHalf, HasSum (fun n => a n * qpow n z) (f z)
  modular : ∀ γ ∈ Gamma0 N, ∀ z ∈ upperHalf,
    f (moebius γ z) = ((γ.c : ℂ) * z + γ.d) ^ k * f z

end QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N k : ℕ} (F : IntegralCuspForm N k)

/-- The Eichler integral `Σ aₙ n^{1-k} qⁿ`. The series `Σ cₙ n^{-s} qⁿ` is `qser c s`. -/
noncomputable def IntegralCuspForm.eichler (z : ℂ) : ℂ := qser F.a ((k : ℝ) - 1) z

theorem IntegralCuspForm.hasSum_exp {z : ℂ} (hz : 0 < z.im) :
    HasSum (fun n : ℕ => F.a n * exp (2 * π * I * n * z)) (F.f z) := F.qExpansion z hz

end QOU.MassTheory.McSpiritRolenModularResurgence
