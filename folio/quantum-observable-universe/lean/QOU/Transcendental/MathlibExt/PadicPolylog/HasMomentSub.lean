/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.PadicPolylog.ExistsHasMoment

/-!
# The integral of a difference

Archimedean step: T3 `HasMoment.sub`

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]

theorem HasMoment.sub {g h : C(ℤ_[p], ℤ_[p])} {z u m m' : R} (hm : HasMoment g z u m)
    (hm' : HasMoment h z u m') : HasMoment (g - h) z u (m - m') := by
  unfold HasMoment at hm hm' ⊢
  convert HasSum.sub hm hm' using 1
  funext k
  have : Δ_[1]^[k] (⇑(g - h)) (0 : ℤ_[p]) = Δ_[1]^[k] (⇑g) 0 - Δ_[1]^[k] (⇑h) 0 := by
    have := fwdDiff_iter_add (1 : ℤ_[p]) (⇑(g - h)) (⇑h) k
    have h2 : (⇑(g - h) + ⇑h) = ⇑g := by funext x; simp
    rw [h2] at this
    rw [this]; simp
  rw [this, map_sub]; ring

end MathlibExt.PadicPolylog
