/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.HasMomentPowerSeries

/-!
# The polylogarithm series without the multiples of `p`

Archimedean step: T3 `hasMoment_series_sub_series`

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- On the open unit disc the terms of `∑ z^k / k^n` with `p ∤ k` add up to the integral. -/
theorem hasMoment_series_sub_series {n : ℕ} {z u L M : R} (hz : ‖z‖ < 1) (hu : ‖u‖ ≤ 1)
    (h : u * (1 - z) = 1)
    (hL : HasSum (fun k : ℕ => algebraMap ℚ_[p] R (((k + 1 : ℕ) : ℚ_[p]) ^ n)⁻¹ * z ^ (k + 1)) L)
    (hM : HasSum
      (fun k : ℕ => algebraMap ℚ_[p] R (((k + 1 : ℕ) : ℚ_[p]) ^ n)⁻¹ * (z ^ p) ^ (k + 1)) M) :
    HasMoment (invPow p n) z u (L - algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * M) := by
  obtain ⟨m, hm⟩ := exists_hasMoment (R := R) (invPow p n) hz.le hu
  set f : ℕ → R := fun a => if a = 0 then 0 else algebraMap ℚ_[p] R ((a : ℚ_[p]) ^ n)⁻¹ * z ^ a
    with hf
  have hp0 : p ≠ 0 := hp.out.ne_zero
  have h1 : HasSum f L := by
    rw [← hasSum_nat_add_iff' 1]
    simpa [hf] using hL
  have h2 : HasSum (fun k => f (p * k)) (algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * M) := by
    rw [← hasSum_nat_add_iff' 1]
    have e0 : ∑ i ∈ range 1, f (p * i) = 0 := by simp [hf]
    rw [e0, sub_zero]
    convert hM.mul_left (algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹) using 1
    funext k
    have : p * (k + 1) ≠ 0 := by positivity
    simp only [hf, if_neg this]
    rw [Nat.cast_mul, mul_pow, _root_.mul_inv, map_mul, pow_mul]; ring
  have h3 : HasSum (fun a => if p ∣ a then f a else 0)
      (algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * M) := by
    refine (Function.Injective.hasSum_iff (g := fun k : ℕ => p * k)
      (fun a b hab => Nat.eq_of_mul_eq_mul_left hp.out.pos hab) ?_).1 ?_
    · intro a ha
      refine if_neg fun ⟨c, hc⟩ => ha ⟨c, hc.symm⟩
    · convert h2 using 1
      funext k
      simp
  suffices e : L - algebraMap ℚ_[p] R ((p : ℚ_[p]) ^ n)⁻¹ * M = m by rw [e]; exact hm
  refine (h1.sub h3).unique ?_
  convert hm.hasSum_of_norm_lt_one hz hu h using 1
  funext a
  rw [coeff_invPow_natCast]
  by_cases hd : p ∣ a
  · simp [hd]
  · have : a ≠ 0 := fun h0 => hd (h0 ▸ dvd_zero p)
    simp [hd, hf, this]

end MathlibExt.PadicPolylog
