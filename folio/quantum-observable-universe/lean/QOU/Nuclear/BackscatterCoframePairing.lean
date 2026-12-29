import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Pairing counting from back-scatter and the coframe action

A like pair closed by a cup-cap (a strand and its back-scatter) returns to frame label `0`. On the
coframe calculus the part of `dx = θx − xθ` along `θ` is the quantum Casimir of the total label, less
its vacuum value (`CompactQuantumMetrics/FourDCalculus/ThetaPartIsCasimir.lean`): `[2]·(1 + c(a)) =
q^(a+1) + q^(−a−1)`. A proton strand and a neutron strand cannot close on each other, so on an odd-odd
nucleus the two open strands couple to label `0` or `2`.

* `averaged_theta_multiplicative`: averaged over that coupling with the `q`-dimensions `1` and `[3]`,
  the `θ`-weights multiply, `avg(1 + c) = (1 + c(1))²` (denominators cleared; `qi` is `q⁻¹`).
* `oddodd_residual`: so, in the form `B_pair = s_Z P + s_N P + r·[odd-odd]` with one unit `U`
  (`2P = U·c`), the odd-odd residual is `r = −2P·c`.

Nothing here fixes `U` or its dependence on the mass number; no measured value enters.

-- Ref: [heckenberger-schmudgen1998] (the calculus); S. Majid, https://arxiv.org/abs/hep-th/0507271
-/

namespace QOU.Nuclear.BackscatterCoframePairing

variable {R : Type*} [CommRing R]

/-- `[2]·(1 + c(a))`, the `θ`-weight of frame label `a` times `q + q⁻¹`, with `qi` standing for `q⁻¹`. -/
def cas (q qi : R) (a : ℕ) : R := q ^ (a + 1) + qi ^ (a + 1)

/-- Identity I: the `q`-dimension average of the `θ`-weight over `V ⊗ V = (0) ⊕ (2)` is the square
of the weight of one strand, `(cas 0 + [3] cas 2) / ([2] (1 + [3])) = (cas 1 / [2])²`. -/
theorem averaged_theta_multiplicative (q qi : R) (h : q * qi = 1) :
    (q + qi) * (cas q qi 0 + (q ^ 2 + 1 + qi ^ 2) * cas q qi 2)
      = (1 + (q ^ 2 + 1 + qi ^ 2)) * (cas q qi 1) ^ 2 := by
  unfold cas
  linear_combination
    (q ^ 4 - 2 * q ^ 3 * qi + 2 * q ^ 2 * qi ^ 2 - q ^ 2 - 2 * q * qi ^ 3 - 2 * q * qi
      + qi ^ 4 - qi ^ 2) * h

/-- `1 + [3] = [2]²`, so identity I is an average with total weight `[2]²`. -/
theorem one_add_three_eq_two_sq (q qi : R) (h : q * qi = 1) :
    1 + (q ^ 2 + 1 + qi ^ 2) = (q + qi) ^ 2 := by
  linear_combination (-2 : R) * h

/-- Counting consequence: odd-A costs `U·c`, odd-odd costs `U·((1 + c)² − 1)`. In the form
`B_pair = s_Z P + s_N P + r·[odd-odd]` (even-even `2P`, odd-A `0`, odd-odd `−2P + r`) this forces
`r = −2P·c`. -/
theorem oddodd_residual (U c P r : R) (hP : 2 * P = U * c)
    (hr : 2 * P - (-2 * P + r) = U * ((1 + c) ^ 2 - 1)) : r = -(2 * P) * c := by
  linear_combination (-1 : R) * hr + (2 + c) * hP

/-- **Odd-odd residual with a closing weight.** The two open strands of an odd-odd nucleus close in a
cup–cap with weight `w` (no cost) and stay open with weight `1 - w` (cost `U((1+c)² - 1)`). With the
odd-A cost `2P = U c`, the residual is `r = 2P (2w - (1 - w) c)`. At `w = 0` this is `oddodd_residual`. -/
theorem oddodd_residual_weighted (U c P r w : R) (hP : 2 * P = U * c)
    (hr : 2 * P - (-2 * P + r) = (1 - w) * (U * ((1 + c) ^ 2 - 1))) :
    r = 2 * P * (2 * w - (1 - w) * c) := by
  linear_combination (-1 : R) * hr + (1 - w) * (2 + c) * hP

end QOU.Nuclear.BackscatterCoframePairing
