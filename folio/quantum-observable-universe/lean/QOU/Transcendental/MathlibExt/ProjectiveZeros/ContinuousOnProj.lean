/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.MathlibExt.ProjectiveZeros.Points
import Mathlib.Topology.Algebra.MvPolynomial
import Mathlib.Analysis.Normed.Module.FiniteDimension

set_option autoImplicit false

/-!
# Topology of the zeros of homogeneous polynomials: `continuousOn_proj`

Archimedean step: T3 `continuousOn_proj`
-/

open MvPolynomial Topology

namespace ProjectiveZeros

variable {n : ℕ}

theorem continuousOn_proj : ContinuousOn (proj (n := n)) {u | u ≠ 0} := by
  refine continuousOn_pi.2 fun a => continuousOn_pi.2 fun b => ContinuousOn.div ?_ ?_ fun u hu => sq_ne_zero hu
  · exact ((continuous_apply a).mul (continuous_star.comp (continuous_apply b))).continuousOn
  · exact (continuous_finset_sum _ fun a _ => (continuous_apply a).mul (continuous_star.comp (continuous_apply a))).continuousOn

end ProjectiveZeros
