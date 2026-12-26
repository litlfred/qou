/-
  Conditional corollaries under the hyperbolic-volume conjecture.

  Each theorem in this module takes the `[SingleVolumeIrrational]`
  instance hypothesis and proves a conditional consequence using the
  class field directly. The theorems that took `[PLCorrectnessHypotheses]`
  are in the Recycle Bin with that class (owner card 2026-12-24).

  Round 11 deliverable: extends conditional-result coverage in
  `braids-and-knots/`.

  Ref: [leitner2026]
    - conj:hyperbolic-volume-transcendence
-/

import BraidKnotOctonion.ConditionalClasses

namespace QOU.BraidKnot

/-- **Frobenius self-pairing unitarity (conditional)** — direct
    invocation of the `[SingleVolumeIrrational]` class field. -/
theorem singleVolume_pairing_unitary
    [SingleVolumeIrrational]
    (q vol : ℝ) (hq : q > 1) (hvol : vol > 0) :
    let hbar_q2 := (1 - 1/q) ^ 2
    (vol / hbar_q2) * (hbar_q2 / vol) = 1 :=
  SingleVolumeIrrational.pairing_unitary q vol hq hvol

/-- **Volume-positivity preservation**: the pairing-unitary form
    requires `vol > 0`, which is preserved under multiplication
    by any positive scalar. -/
theorem unitary_pairing_scaled
    [SingleVolumeIrrational]
    (q vol c : ℝ) (hq : q > 1) (hvol : vol > 0) (hc : c > 0) :
    let hbar_q2 := (1 - 1/q) ^ 2
    ((c * vol) / hbar_q2) * (hbar_q2 / (c * vol)) = 1 :=
  SingleVolumeIrrational.pairing_unitary q (c * vol) hq
    (mul_pos hc hvol)

end QOU.BraidKnot
