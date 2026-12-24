/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.ContinuousOnAff

set_option autoImplicit false

/-!
# Topology of the zeros of homogeneous polynomials: `isOpen_coord`

Archimedean step: T3 `isOpen_coord`
-/

open MvPolynomial Topology

namespace ProjectiveZeros

variable {n : ℕ}

variable {I : Set (MvPolynomial (Fin n) ℂ)}

theorem isOpen_coord (l : Fin n) : IsOpen {x : zeros I | x.1 l l ≠ 0} :=
  _root_.isOpen_ne.preimage ((continuous_apply l).comp ((continuous_apply l).comp continuous_subtype_val))

end ProjectiveZeros
