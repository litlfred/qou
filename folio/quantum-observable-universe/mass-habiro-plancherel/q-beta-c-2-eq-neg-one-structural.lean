/-
  # c_2 = -1 in the Q_β precision ladder is STRUCTURAL

  Sibling .lean for the `prop:q-beta-c-2-eq-neg-one-structural`
  block.  The operator-valued N=2 correction to Q_β is the factor
  `(1 - b²·ℏ_q⁴)`.  Setting `u := b·ℏ_q²`, direct algebra gives

      1 - b²·ℏ_q⁴ = 1 - (b·ℏ_q²)² = 1 - u²

  as a one-line `ring` identity.  Comparing to the ladder ansatz
  `1 + c_2·u² + O(u³)` at order u² forces `c_2 = -1` *structurally*
  — no fit, no CODATA-Q_β input, no q_0 evaluation required.

  This refines PR #1602's bar-even c_2 = -1 finding from an
  empirical near-match to a categorical algebraic identity.  The
  k = 2 instance of the c_k structural-derivation programme; higher
  k requires identifying the operator-valued N=k correction factor.

  Sorry-free.  Three results:

  * `c_2_eq_neg_one_structural` — the (1 - b²·ℏ⁴) factor IS 1 - u²
    with u = b·ℏ²; one-line `ring`.
  * `c_2_value` — corollary: the coefficient of u² in the N=2
    factor equals -1.
  * `partial_ladder_N2_factor` — the N=2 partial-ladder factor
    `(1 + c_2·u²)` with c_2 = -1 is the same as `1 - u²`.

  Ref: [pr1602] https://github.com/litlfred/qou/pull/1602
       [pr1769] https://github.com/litlfred/qou/pull/1769
       [pr1786] https://github.com/litlfred/qou/pull/1786
       [jones1987] https://doi.org/10.2307/1971403
       [wenzl1988] https://doi.org/10.1007/BF02101492
       computations/probe_q_beta_operator_valued_N3.py
       computations/qbeta/qbeta_symbolic_chain_alpha_b.py
-/

import Mathlib.Algebra.Ring.Defs
import Mathlib.Tactic.Ring

namespace QOU.QBeta.C2Structural

universe u

/-- **Structural identity for the $N{=}2$ correction factor.**

    Setting $u := b \cdot \hbar_q^2$, the operator-valued $N{=}2$
    correction $(1 - b^2 \cdot \hbar_q^4)$ to $Q_\beta$ is identically
    $(1 - u^2)$.  Pure ring identity, holds over any commutative
    ring containing $b$ and $\hbar_q$. -/
theorem c_2_eq_neg_one_structural {R : Type u} [CommRing R]
    (b hbar : R) :
    (1 : R) - b^2 * hbar^4 = 1 - (b * hbar^2)^2 := by
  ring

/-- **Corollary: $c_2 = -1$.**

    Reading the $N{=}2$ factor as $1 + c_2 \cdot u^2$ with
    $u = b \cdot \hbar_q^2$, the structural identity above forces
    $c_2 = -1$. -/
theorem c_2_value {R : Type u} [CommRing R] (b hbar : R) :
    (1 : R) - b^2 * hbar^4 = 1 + (-1 : R) * (b * hbar^2)^2 := by
  ring

/-- **The ladder-ansatz form $(1 + c_2 u^2)$ with $c_2 = -1$.**

    This is the rewriting that turns the operator-valued $N{=}2$
    factor into the precision-ladder normal form `(1 + c_k · u^k)`,
    confirming the $c_2 = -1$ identification independently of any
    numerical $q_0$ evaluation.  Direct consequence of `c_2_value`
    above. -/
theorem partial_ladder_N2_factor {R : Type u} [CommRing R]
    (b hbar : R) :
    let u := b * hbar^2;
    let c_2 := (-1 : R);
    (1 : R) - b^2 * hbar^4 = 1 + c_2 * u^2 := by
  show (1 : R) - b^2 * hbar^4 = 1 + (-1) * (b * hbar^2)^2
  ring

/-- **Uniqueness of $c_2 = -1$ when $u_{\mathrm{ladder}}^2$ is regular.**
    Over any commutative ring in which multiplication by $(b \cdot \hbar_q^2)^2$
    has trivial kernel (for instance a polynomial ring over an integral domain),
    matching $1 + c_2 (b \cdot \hbar_q^2)^2 = 1 - b^2 \hbar_q^4$ uniquely forces
    $c_2 = -1$. -/
theorem c_2_unique_of_mul_right_cancel {R : Type u} [CommRing R]
    (b hbar c_2 : R)
    (hreg : ∀ x : R, x * (b * hbar ^ 2) ^ 2 = 0 → x = 0)
    (h : 1 + c_2 * (b * hbar ^ 2) ^ 2 = (1 : R) - b ^ 2 * hbar ^ 4) :
    c_2 = -1 := by
  have hdiff : (c_2 + 1) * (b * hbar ^ 2) ^ 2 =
      (1 + c_2 * (b * hbar ^ 2) ^ 2) - ((1 : R) - b ^ 2 * hbar ^ 4) := by
    ring
  rw [h, sub_self] at hdiff
  have h0 : c_2 + 1 = 0 := hreg (c_2 + 1) hdiff
  calc
    c_2 = (c_2 + 1) - 1 := by ring
    _ = 0 - 1 := by rw [h0]
    _ = -1 := by ring

end QOU.QBeta.C2Structural
