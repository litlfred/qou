/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.ProjectiveZeros.IsCompactZeros

set_option autoImplicit false

/-!
# Topology of the zeros of homogeneous polynomials: `continuousOn_aff`

Archimedean step: T3 `continuousOn_aff`
-/

open MvPolynomial Topology

namespace ProjectiveZeros

variable {n : ℕ}

variable {I : Set (MvPolynomial (Fin n) ℂ)}

theorem continuousOn_aff (l : Fin n) : ContinuousOn (aff (I := I) l) {x | x.1 l l ≠ 0} :=
  have h : ∀ a b, Continuous fun x : zeros I => x.1 a b := fun a b =>
    (continuous_apply b).comp ((continuous_apply a).comp continuous_subtype_val)
  continuousOn_pi.2 fun a => (h a l).continuousOn.div (h l l).continuousOn fun _ hx => hx

end ProjectiveZeros
