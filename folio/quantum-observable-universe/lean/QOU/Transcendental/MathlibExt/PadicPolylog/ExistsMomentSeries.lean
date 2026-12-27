/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsHasMoment

/-!
# The integral as a power series in `u - 1`

Archimedean step: T3 `exists_moment_series`

With `u = 1 / (1 - z)` one has `z u = u - 1`, so `z^k u^{k+1} = (u - 1)^k u`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

/-- The integral as a power series in `u - 1 = z / (1 - z)`. -/
theorem exists_moment_series (g : C(ℤ_[p], ℤ_[p])) :
    ∃ a : ℕ → R, Tendsto a atTop (𝓝 0) ∧ ∀ z u : R, ‖z‖ ≤ 1 → ‖u‖ ≤ 1 → u * (1 - z) = 1 →
      ∀ m, HasMoment g z u m → HasSum (fun j => a j * (u - 1) ^ j) m := by
  set a : ℕ → R := fun k => coeff p R (Δ_[1]^[k] g 0) with ha
  have ha0 : Tendsto a atTop (𝓝 0) := tendsto_coeff g
  set b : ℕ → R := fun j => if j = 0 then 0 else a (j - 1) with hb
  have hb1 (j : ℕ) : b (j + 1) = a j := by simp [hb]
  have hb0 : Tendsto b atTop (𝓝 0) := by
    refine (tendsto_add_atTop_iff_nat 1).1 ?_
    simpa only [hb1] using ha0
  refine ⟨fun j => a j + b j, by simpa using ha0.add hb0, fun z u hz hu h m h1 => ?_⟩
  have e : z * u = u - 1 := by linear_combination -h
  unfold HasMoment at h1
  have h2 : HasSum (fun k => a k * (u - 1) ^ k * u) m := by
    convert h1 using 1
    funext k
    rw [← e, mul_pow]; ring
  have hv : ‖u - 1‖ ≤ 1 := by rw [← e]; exact norm_mul_le_one hz hu
  have h3 : Summable fun k => a k * (u - 1) ^ k := summable_of_bounded ha0 (norm_pow_le_one hv)
  have h4 : HasSum (fun k => b k * (u - 1) ^ k) ((∑' k, a k * (u - 1) ^ k) * (u - 1)) := by
    rw [← hasSum_nat_add_iff' 1]
    simp only [range_one, sum_singleton, hb1]
    have : b 0 = 0 := by simp [hb]
    rw [this, zero_mul, sub_zero]
    convert h3.hasSum.mul_right (u - 1) using 1
    funext k; ring
  have h5 := h3.hasSum.add h4
  have h6 := h3.hasSum.mul_right u
  rw [h2.unique h6]
  convert h5 using 1
  · funext k; ring
  · ring

end MathlibExt.PadicPolylog
