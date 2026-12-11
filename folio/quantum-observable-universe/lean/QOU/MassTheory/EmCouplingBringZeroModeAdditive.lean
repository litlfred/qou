import QOU.MassTheory.EmCouplingBringZeroMode
import Mathlib.Tactic.LinearCombination

/-!
# The additive Bring zero-mode form of `1/α_EM`, with the postulate as a hypothesis

Backs `prop:em-coupling-bring-zero-mode`. The statement is conditional on the additive
postulate: `1/α_EM` is the tree term plus the zero-mode density `z = b₁ / Area` of Bring's
surface plus a remainder `r` (the `O(α)` terms, left unspecified). This file takes the
postulate as explicit hypotheses and works ring-first, over any commutative ring in which `2`
is a unit, with a symbol `p` for `π` (the `ℝ` instance is `p = Real.pi`). Every quotient is
cleared: "`z = b₁ / Area`" is the hypothesis `z · Area = b₁`, with `b₁ = 2 - χ` read off the
`(2,4,5)` tiling of Bring's surface and `Area = 4p(g - 1)` at `g = 4` (the Gauss–Bonnet area, written out). It derives

* `b₁ = 2g` at `g = 4` from the tiling counts;
* `z · 4p(g-1) = 2g` at `g = 4`, i.e. `z = 2g/(4p(g-1))`;
* `z · 3p = 2`, i.e. `z = 2/(3p)`;
* the tiling area: if one `(2,4,5)` triangle has area `d` with `20 d = p` (angle defect
  `p - p/2 - p/4 - p/5`, cleared), the `240` triangles have the Gauss–Bonnet area `4p(g-1)`;
* `z · 3·Vol(S³) = Vol(S²)` with `Vol(S²) = 4p`, `Vol(S³) = 2p²`;
* the additive form `1/α_EM · 3p = (tree + r) · 3p + 2`, i.e. `1/α_EM = tree + 2/(3p) + r`.

When `3p` is a unit the cleared equations determine `z` uniquely. The tree value
`q[9]_q[10]_q` enters only as `tree`, which is part of the postulate.

-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
-- Ref: [beardon1983] Theorem 7.13.1 & Theorem 10.4.3 (hyperbolic Gauss–Bonnet)
-/

set_option autoImplicit false

namespace QOU.Archimedean

/-- **Additive Bring zero-mode form, conditional on the additive postulate** (ring-first,
quotients cleared). If the zero-mode density `z` satisfies `z · Area = b₁` with `b₁ = 2 - χ`
of the Bring tiling and `Area = 4p(g-1)` at `g = 4`, and `invAlpha = tree + z + r`, then
`b₁ = 2g`, `z · 4p(g-1) = 2g`, `z · 3p = 2`, the 240-triangle tiling area is the
Gauss–Bonnet area, `z · 3·(2p²) = 4p` (sphere volumes), and `invAlpha · 3p = (tree + r) · 3p + 2`. -/
theorem em_coupling_bring_zero_mode_additive {K : Type*} [CommRing K] (h2 : IsUnit (2 : K))
    (p invAlpha tree z r : K)
    (hz : z * (4 * p * (4 - 1)) = ((2 - bringTilingEuler : ℤ) : K))
    (hpost : invAlpha = tree + z + r) :
    ((2 - bringTilingEuler : ℤ) : K) = firstBettiP (4 : K) ∧
      z * (4 * p * (4 - 1)) = 2 * 4 ∧
      z * (3 * p) = 2 ∧
      (∀ d : K, 20 * d = p → 240 * d = 4 * p * (4 - 1)) ∧
      z * (3 * (2 * p ^ 2)) = 4 * p ∧
      invAlpha * (3 * p) = (tree + r) * (3 * p) + 2 := by
  have hb : ((2 - bringTilingEuler : ℤ) : K) = firstBettiP (4 : K) :=
    bringTiling_b1_eq_firstBettiP
  have h8 : z * (4 * p * (4 - 1)) = 2 * 4 := by
    rw [hz, hb]; simp [firstBettiP]
  have h3 : z * (3 * p) = 2 := by
    have h4 : IsUnit (4 : K) := by
      have : (4 : K) = 2 * 2 := by norm_num
      rw [this]; exact h2.mul h2
    apply h4.mul_left_cancel
    linear_combination h8
  refine ⟨hb, h8, h3, fun d hd => ?_, ?_, ?_⟩
  · rw [← hd]; ring
  · linear_combination (2 * p) * h3
  · rw [hpost]; linear_combination h3

end QOU.Archimedean
