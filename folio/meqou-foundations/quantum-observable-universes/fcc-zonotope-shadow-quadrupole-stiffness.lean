import QOU.Nuclear.FCCMissingBondStiffness
import QOU.Transcendental.Nuclear.FCCMissingBondStiffness

/-!
Sibling Lean file for
[`prop:fcc-missing-bond-quadrupole-stiffness`](fcc-missing-bond-quadrupole-stiffness.md).

The algebraic declarations (the shadow jet, the per-axis coefficients for any `CircleMean`,
the six-axis sums, `stiffness_closed_form`, the spheroid and axis values, the Lebedev-26
average, and the Wulff integer sums `wulff_smooth_part`, `wulff_cusp`) live in
[`QOU.Nuclear.FCCMissingBondStiffness`](../../quantum-observable-universe/lean/QOU/Nuclear/FCCMissingBondStiffness.lean);
the one archimedean step, `circle_quartic_integral` (the real circle mean is a `CircleMean`),
lives in
[`QOU.Transcendental.Nuclear.FCCMissingBondStiffness`](../../quantum-observable-universe/lean/QOU/Transcendental/Nuclear/FCCMissingBondStiffness.lean).
`lean.ref` is `qou:QOU.Nuclear.FCCMissingBondStiffness.stiffness_closed_form`.

-- Ref: [leitner2026] prop:fcc-missing-bond-quadrupole-stiffness — content block
-/
