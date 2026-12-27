/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.ColemanPolylog.PadicComplexRoots
import QOU.Transcendental.MathlibExt.ColemanPolylog.ComplexDense
import QOU.Transcendental.MathlibExt.ColemanPolylog.ComplexResidue
import QOU.Transcendental.MathlibExt.ColemanPolylog.Defs

/-!
# The field `ℂ_p` satisfies the hypotheses

Archimedean step: T3 `isColemanField_complex`

The three preceding results.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

attribute [-instance] UniformSpace.Completion.instNorm UniformSpace.Completion.instDist
  UniformSpace.Completion.instMetricSpace
  UniformSpace.Completion.instNormedAddCommGroup UniformSpace.Completion.instNormedRing
  UniformSpace.Completion.instNormedCommRing
  UniformSpace.Completion.instNormedFieldOfCompletableTopField

variable (p : ℕ) [hp : Fact p.Prime]

/-- The field `ℂ_p` has roots of unity of every order, a dense value group, and residues that are
algebraic over the prime field. -/
theorem isColemanField_complex : IsColemanField p ℂ_[p] :=
  ⟨complex_roots, complex_dense, complex_residue⟩

end MathlibExt.ColemanPolylog
