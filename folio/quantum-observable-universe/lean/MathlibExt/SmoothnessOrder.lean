import Mathlib.Analysis.Calculus.ContDiff.Defs

/-!
# The orders of smoothness 2 and 3 are below `∞`
-/

namespace MathlibExt

open scoped ContDiff

theorem two_le_infty : (2 : WithTop ℕ∞) ≤ ∞ :=
  WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)

theorem three_le_infty : (3 : WithTop ℕ∞) ≤ ∞ :=
  WithTop.coe_le_coe.2 (le_top : (3 : ℕ∞) ≤ ⊤)

end MathlibExt
