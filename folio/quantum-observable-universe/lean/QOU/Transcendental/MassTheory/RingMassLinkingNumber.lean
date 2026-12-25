/-
# `U(1) = 3·lk` on two-strand torus links

Analytic half of `QOU.Observations.RingMassLinkingNumber`. With the ring mass
`m_n(q) = [3] q⁻ⁿ + (−1)ⁿ q^{−3n}` of the closure of `σ₁ⁿ`, the energy reading
`U = −q ∂_q log m` at `q = 1` is

* `uAtOne_even`: `U(1) = 3k` for `n = 2k`, the torus link `T(2, 2k)` with `lk = k`;
* `uAtOne_odd`: `U(1) = 0` for `n = 2k + 1`, a knot;
* `not_const_three`: so no constant (in particular not `N² − 1 = 3`) matches the family.

This is the two-strand case of the Jones-derivative identity `V′(1) = −3·lk·V(1)` (Murakami). The
general link case is not proved here.
-/
import QOU.Observations.RingMassLinkingNumber
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-! Archimedean step: T3 `hasDerivAt_inv_pow_one`. The remaining 7 statement(s) of this file are one per module in the `RingMassLinkingNumber/` chain; import `QOU.Transcendental.MassTheory.RingMassLinkingNumber.NotConstThree` for all of them. -/

namespace QOU.Transcendental.MassTheory.RingMassLinkingNumber

open QOU.Observations.RingMassLinkingNumber

/-- The ring mass of `σ₁ⁿ` as a real function of `q`. -/
noncomputable def massFn (n : ℕ) (x : ℝ) : ℝ := qInt3 x * x⁻¹ ^ n + (-1) ^ n * x⁻¹ ^ (3 * n)

theorem hasDerivAt_inv_pow_one (m : ℕ) :
    HasDerivAt (fun x : ℝ => x⁻¹ ^ m) (-(m : ℝ)) 1 := by
  have h := (hasDerivAt_inv (one_ne_zero : (1 : ℝ) ≠ 0)).pow m
  convert h using 1
  simp

/-- The energy reading at `q = 1`: `U(1) = −m′(1)/m(1)`. -/
noncomputable def uAtOne (n : ℕ) : ℝ := -(deriv (massFn n) 1) / massFn n 1

theorem massFn_one (n : ℕ) : massFn n 1 = 3 + (-1) ^ n := by
  unfold massFn qInt3; norm_num


end QOU.Transcendental.MassTheory.RingMassLinkingNumber
