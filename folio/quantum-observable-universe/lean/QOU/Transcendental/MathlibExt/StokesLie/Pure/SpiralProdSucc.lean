import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Normed.Operator.Basic
import Mathlib.Topology.Algebra.Module.Equiv
import MathlibExt.StokesLie.PureShift
import QOU.Transcendental.MathlibExt.QAlien.Theta

/-!
# Solutions of a pure equation on a sector: `spiralProd_succ`

A step of `Pure`.

Archimedean step: T2 spiralProd_succ
-/

set_option autoImplicit false

namespace MathlibExt.StokesLie

open Filter Topology MathlibExt.QAlien

/-- The product of the absolute values of `q^{-1} z, …, q^{-m} z`. -/
noncomputable def spiralProd (q : ℂˣ) (z : ℂˣ) (m : ℕ) : ℝ :=
  ∏ l ∈ Finset.range m, ‖((back q (l + 1) z : ℂˣ) : ℂ)‖

theorem spiralProd_succ (q z : ℂˣ) (m : ℕ) :
    spiralProd q z (m + 1) = spiralProd q z m * ‖((back q (m + 1) z : ℂˣ) : ℂ)‖ :=
  Finset.prod_range_succ _ _

end MathlibExt.StokesLie
