/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsHasMoment

/-!
# The integral of a translate

Archimedean step: T3 `HasMoment.shift`

`∫ g(x) = g(0) + z ∫ g(x + 1)`, from `Δ^k g(x + 1) = Δ^k g(x) + Δ^{k+1} g(x)`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]

theorem HasMoment.shift {g : C(ℤ_[p], ℤ_[p])} {z u m m' : R} (h : u * (1 - z) = 1)
    (h1 : HasMoment g z u m) (h2 : HasMoment (translate 1 g) z u m') :
    m = coeff p R (g 0) + z * m' := by
  unfold HasMoment at h1 h2
  have h3 : HasSum (fun k => coeff p R (Δ_[1]^[k] g 0) * z ^ k * u ^ k)
      ((1 - z) * m) := by
    convert h1.mul_left (1 - z) using 1
    funext k
    linear_combination (-(coeff p R (Δ_[1]^[k] g 0) * z ^ k * u ^ k)) * h
  have h4 := (hasSum_nat_add_iff' 1).2 h3
  have h5 := (h1.mul_left z).add h4
  have h6 : (fun k => z * (coeff p R (Δ_[1]^[k] (translate 1 g) 0) * z ^ k * u ^ (k + 1))) =
      fun k => z * (coeff p R (Δ_[1]^[k] g 0) * z ^ k * u ^ (k + 1)) +
        coeff p R (Δ_[1]^[k + 1] g 0) * z ^ (k + 1) * u ^ (k + 1) := by
    funext k
    have : Δ_[1]^[k] (translate 1 g) (0 : ℤ_[p]) = Δ_[1]^[k] g 0 + Δ_[1]^[k + 1] g 0 := by
      have e : (⇑(translate 1 g)) = ⇑g + Δ_[1] ⇑g := by
        funext x; simp [translate, fwdDiff]
      rw [e, fwdDiff_iter_add, ← Function.iterate_succ_apply]; rfl
    rw [this, map_add]; ring
  have h7 := (h2.mul_left z)
  rw [h6] at h7
  have h8 := h7.unique h5
  simp only [range_one, sum_singleton, Function.iterate_zero, id_eq, pow_zero, mul_one] at h8
  linear_combination -h8

end MathlibExt.PadicPolylog
