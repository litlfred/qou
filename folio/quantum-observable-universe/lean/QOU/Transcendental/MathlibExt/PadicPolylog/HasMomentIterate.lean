/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.HasMomentShift

/-!
# The integral after `N` translations

Archimedean step: T3 `HasMoment.iterate`

`∫ g(x) = ∑_{a < N} g(a) z^a + z^N ∫ g(x + N)`.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]
variable [IsUltrametricDist R] [CompleteSpace R]

theorem HasMoment.iterate {g : C(ℤ_[p], ℤ_[p])} {z u m m' : R} (hz : ‖z‖ ≤ 1) (hu : ‖u‖ ≤ 1)
    (h : u * (1 - z) = 1) (hm : HasMoment g z u m) (N : ℕ)
    (hm' : HasMoment (translate N g) z u m') :
    m = ∑ a ∈ range N, coeff p R (g a) * z ^ a + z ^ N * m' := by
  induction N generalizing m' with
  | zero =>
    have : translate 0 g = g := by ext x; simp [translate]
    rw [this] at hm'
    simp [HasSum.unique hm hm']
  | succ N ih =>
    have : translate 1 (translate N g) = translate (N + 1) g := by
      ext x; simp only [translate, ContinuousMap.comp_apply, ContinuousMap.coe_mk]
      push_cast; rw [add_assoc, add_comm (1 : ℤ_[p])]
    obtain ⟨m₁, h₁⟩ := exists_hasMoment (translate N g) hz hu
    have h₂ := h₁.shift h (by rw [this]; exact hm')
    rw [ih h₁, h₂, sum_range_succ]
    have h₃ : (translate N g) 0 = g N := by simp [translate]
    rw [h₃]; ring

end MathlibExt.PadicPolylog
