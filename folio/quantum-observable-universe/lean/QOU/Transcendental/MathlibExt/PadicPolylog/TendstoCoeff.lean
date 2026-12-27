/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.PadicPolylog.InvPow

/-!
# The Mahler coefficients tend to zero

Archimedean step: T3 `tendsto_coeff`

Mahler: the iterated differences at `0` of a continuous function on `ℤ_p` tend to zero.

-- Ref: [besser2000] library/arxiv-math-0006051v1, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.PadicPolylog

open Finset PadicInt fwdDiff Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {R : Type*} [NormedCommRing R] [NormOneClass R]
  [NormedAlgebra ℚ_[p] R]

theorem tendsto_coeff (g : C(ℤ_[p], ℤ_[p])) :
    Tendsto (fun k => coeff p R (Δ_[1]^[k] g 0)) atTop (𝓝 0) := by
  refine squeeze_zero_norm (fun k => (norm_coeff _).le) ?_
  simpa using (fwdDiff_tendsto_zero g).norm

end MathlibExt.PadicPolylog
