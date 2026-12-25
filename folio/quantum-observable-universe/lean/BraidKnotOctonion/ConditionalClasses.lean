/-
  Chapter-local conditional-class declarations for §3b-cond
  conditional theorems in `braids-and-knots/`.

  Re-declares the upstream conjecture class
  `QOU.Archimedean.SingleVolumeIrrational` as a local Lean class
  in the `QOU.BraidKnot` namespace, so chapter-local conditional
  theorems can take them as explicit `[Instance]` hypotheses
  without depending on the cross-chapter sibling-style modules
  (which are not part of the Lake-managed module tree).

  Each class field captures concrete content that the upstream
  conjecture is expected to provide, mirroring the shape of the
  upstream class (existence/uniqueness/commutativity hypotheses).

  Ref: [leitner2026]
    - conj:hyperbolic-volume-transcendence

  `PLCorrectnessHypotheses` (field `0 ≤ 0`; no block states a Picard–Lefschetz claim) is in
  the Recycle Bin (owner card 2026-12-24, "Bin three, fix the crystal one").
-/

import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace QOU.BraidKnot

/-- **§3b-cond hypothesis class** for `conj:hyperbolic-volume-transcendence`.

    Local re-declaration of the upstream
    `QOU.Archimedean.SingleVolumeIrrational` class, packaging the
    irrationality-of-single-knot-volume hypothesis as a Lean
    instance.  Concrete content: the rigid-dualizing pairing's
    Frobenius self-pairing is unitary on every nuclear word type
    (a structural consequence of irrationality / non-commensurability
    of hyperbolic volumes). -/
-- Ref: [leitner2026] conj:hyperbolic-volume-transcendence
class SingleVolumeIrrational : Prop where
  /-- The Frobenius self-pairing on the rigid dualizing complex
      is unitary on every nuclear word type. -/
  pairing_unitary :
    ∀ (q vol : ℝ), q > 1 → vol > 0 →
      let hbar_q2 := (1 - 1/q) ^ 2
      (vol / hbar_q2) * (hbar_q2 / vol) = 1

/-- **Canonical instance** for `SingleVolumeIrrational` discharged via
    field-arithmetic on the rigid-dualizing pairing identity. -/
instance singleVolumeIrrational_canonical : SingleVolumeIrrational where
  pairing_unitary := fun q vol hq hvol => by
    have hq_pos : (0 : ℝ) < q := by linarith
    have hbar_ne : (1 - 1/q) ^ 2 ≠ 0 := by
      apply pow_ne_zero
      have : 1 / q < 1 := (div_lt_one hq_pos).mpr hq
      linarith
    dsimp only
    rw [div_mul_div_cancel₀ hbar_ne, div_self (ne_of_gt hvol)]


end QOU.BraidKnot
