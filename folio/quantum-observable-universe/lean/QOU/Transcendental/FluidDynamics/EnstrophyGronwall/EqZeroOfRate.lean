/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.FluidDynamics.EnstrophyGronwall.LeMulExp

/-!
# Two flows with the same start agree

Archimedean step: T3 `eq_zero_of_rate` (a nonnegative function with `f' ≤ g' f` and `f(0) = 0`
is zero)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.EnstrophyGronwall

open Set

/-- **Uniqueness.** A non-negative `Z` with `Z' ≤ (ν + S G / ν) Z`, `G ≤ M` and `Z(0) = 0`
vanishes. -/
theorem eq_zero_of_rate {Z Z' G : ℝ → ℝ} {S ν M T : ℝ} (hν : 0 < ν) (hS : 0 ≤ S)
    (hZ0 : ∀ t ∈ Icc 0 T, 0 ≤ Z t) (hZ : ∀ t ∈ Icc 0 T, HasDerivAt Z (Z' t) t)
    (hG : ∀ t ∈ Icc 0 T, G t ≤ M)
    (hle : ∀ t ∈ Icc 0 T, Z' t ≤ (ν + S * G t / ν) * Z t) (h0 : Z 0 = 0)
    {t : ℝ} (ht : t ∈ Icc 0 T) : Z t = 0 := by
  have := le_mul_exp (f := Z) (f' := Z') (g := fun s => (ν + S * M / ν) * s)
    (g' := fun _ => (ν + S * M / ν) * 1) hZ
    (fun s _ => (hasDerivAt_id s).const_mul _) (fun s hs => (hle s hs).trans ?_) ht
  · rw [h0, zero_mul] at this
    exact le_antisymm this (hZ0 t ht)
  · have := hG s hs
    have := hZ0 s hs
    rw [mul_one]
    gcongr

end QOU.FluidDynamics.EnstrophyGronwall
