/-
F12j (1): complete-graph Ursell decomposition of a bond-additive chain.

Identical-particle Ursell functions: B₂ = u₂, B₃ = 3u₂ + u₃, B₄ = 6u₂ + 4u₃ + u₄. If the
binding is assembled bond by bond along a chain, B_A = (A − 1)·b (the production rule), the
connected parts are forced: u₃ = −u₂ and u₄ = +u₂. Proved here (sorry-free, any commutative
ring). The diagnostic AME pattern is u₃ ≈ +0.8u₂, u₄ ≈ +3.5u₂, so no bond-additive chain
reaches it.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

namespace F12j

theorem chain_ursell {R : Type*} [CommRing R] (b u₂ u₃ u₄ : R)
    (h2 : u₂ = b) (h3 : 3 * u₂ + u₃ = 2 * b) (h4 : 6 * u₂ + 4 * u₃ + u₄ = 3 * b) :
    u₃ = -u₂ ∧ u₄ = u₂ := by
  constructor
  · linear_combination h3 - 2 * h2
  · linear_combination h4 - 4 * h3 + 5 * h2

end F12j
