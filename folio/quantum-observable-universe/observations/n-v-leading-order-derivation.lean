/-
  # Leading-order N_v from Bring action + tower depth (symbolic)

  Combines the two upstream conjectures:
    conj:n-v-bring-action       (S_5 acts on H_n at the EW slice; the
                                 Markov-trace residual rescales by |S_5|)
    conj:n-v-tower-depth-ninety (depth from m_e to v = 90)

  into the leading-order closure  N_v = |S_5| · q^90 = 120 · q^90.

  Owner ruling 2026-12-11 (verbatim option "Symbolic + remark
  (Recommended)"): no measured number enters this file. `q`, `v`, `m_e`
  and `N_v` are variables in any commutative ring; `m_e` is a unit.
  The two conjectures enter as explicit hypotheses:

    * `hBring : s = 120`, the rescaling factor |S_5|;
    * `hDepth : d = 90`, the tower depth;
    * `hBridge : 3 * v = s * q ^ d * m_e`, the tower law
      v / m_e = (s / 3) · q^d written without division.

  `N_v` enters through its definition N_v := 3 v / m_e, written as
  `N_v * m_e = 3 * v`.

  Once the integers are fixed the step is arithmetic, so the theorem is
  short; the open content is in the two hypotheses (bean `qou-5lib`).
  The comparison with the measured v and m_e (residual about −0.58 %,
  sub-leading exponent 90.0558) is the remark
  rem:n-v-leading-order-measured-comparison, outside any proof.

  Retired by this rewrite (Recycle Bin): the decimal literals
  `q_0_real`, `m_e_real`, `v_ew_real`, the real `N_v`, and the
  `norm_num` theorem `v_over_m_e_bridge`.

  Ref: [leitner2026] `conj:n-v-leading-order-derivation`,
       [leitner2026] `conj:n-v-bring-action`,
       [leitner2026] `conj:n-v-tower-depth-ninety`.
-/

import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring

namespace QOU.Observations

variable {R : Type*} [CommRing R]

/-- **Theorem (leading-order `N_v`, conditional on the two conjectures).**

    Let `s` be the Markov-trace-residual rescaling factor and `d` the
    brane-tower depth. Assume `s = |S_5| = 120` (`conj:n-v-bring-action`),
    `d = 90` (`conj:n-v-tower-depth-ninety`), and the tower law
    `3 v = s · q^d · m_e`. With `N_v · m_e = 3 v` and `m_e` a unit,

      `N_v = 120 · q^90`.

    The `3` in `N_v := 3 v / m_e` and the `s / 3 = 40` prefactor of the
    tower law recombine into the full group order `|S_5| = 120`. -/
theorem n_v_leading_order {q v m_e N_v : R} {s d : ℕ}
    (hBring : s = 120) (hDepth : d = 90)
    (hBridge : 3 * v = (s : R) * q ^ d * m_e)
    (hN : N_v * m_e = 3 * v) (hme : IsUnit m_e) :
    N_v = 120 * q ^ 90 := by
  subst hBring hDepth
  have h : N_v * m_e = (120 * q ^ 90) * m_e := by
    rw [hN, hBridge]; push_cast; ring
  exact hme.mul_right_cancel h

/-- The bridge in ratio form: under the same hypotheses,
    `v · 3 = 120 · q^90 · m_e`, i.e. `v / m_e = 40 · q^90` once `3` is
    inverted. -/
theorem v_over_m_e_bridge {q v m_e : R} {s d : ℕ}
    (hBring : s = 120) (hDepth : d = 90)
    (hBridge : 3 * v = (s : R) * q ^ d * m_e) :
    3 * v = 3 * (40 * q ^ 90 * m_e) := by
  subst hBring hDepth
  rw [hBridge]; push_cast; ring

end QOU.Observations
