import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Asymptotic.PowIsBigO

/-!
# `isAsymptoticAt_of_large`

A step of `Asymptotic`.

Archimedean step: T2 isAsymptoticAt_of_large
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

/-- It is enough to have the expansion to all large orders. -/
theorem isAsymptoticAt_of_large {g : ℂ → ℂ} {x : ℝ} {φ : PowerSeries ℂ} (ℓ : ℕ)
    (h : ∀ k, ℓ ≤ k → (fun t : ℝ => g (x + I * t) -
      ∑ n ∈ Finset.range k, PowerSeries.coeff n φ * (I * t) ^ n) =O[𝓝[>] 0]
        fun t : ℝ => (t : ℂ) ^ k) : IsAsymptoticAt g x φ := fun k => by
  have h1 := (h (k + ℓ) (Nat.le_add_left _ _)).trans (g := fun t : ℝ => (t : ℂ) ^ (k + ℓ))
    (k := fun t : ℝ => (t : ℂ) ^ k) (by
      have := (pow_isBigO (Nat.le_add_right k ℓ) 1)
      refine (IsBigO.of_bound 1 (.of_forall fun t => ?_)).trans this
      simp [mul_pow])
  have h2 : (fun t : ℝ => ∑ n ∈ Finset.range ℓ, PowerSeries.coeff (k + n) φ * (I * t) ^ (k + n))
      =O[𝓝[>] 0] fun t : ℝ => (t : ℂ) ^ k :=
    IsBigO.fun_sum fun n _ => pow_isBigO (Nat.le_add_right k n) _
  refine (h1.add h2).congr_left fun t => ?_
  rw [Finset.sum_range_add]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
