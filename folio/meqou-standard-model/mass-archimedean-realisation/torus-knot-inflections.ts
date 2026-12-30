import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-knot-inflections",
  title: "All inflections of the standard torus knots",
  lean: {
    ref: "qou:QOU.Mass.TorusKnotInflections.torus_knot_inflections",
  },
  uses: [],
  tags: ["torus-knots", "total-curvature", "framing"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "The whole statement is now one theorem (bean qou-sdpr): torus_knot_inflections in QOU/Transcendental/MassTheory/TorusKnotInflectionsReal.lean, for the real curve, with the derivatives, the cross product, the velocity, the zero set of the curvature and its number q. New: cos_mul_eq_neg_one_iff (TorusInflectionCount.lean), there are no other solutions of cos(qt) = -1 in one period. The versions over a ring with a derivation and over an ordered ring stay in QOU.MassTheory.TorusKnotInflections (D_curve, D_velocity, cross_eq, inflection_point_iff)." },
    { kind: "status", date: "2026-12-27", body: "Issue #20704, bean qou-tkin. Module QOU.MassTheory.TorusKnotInflections. Item 1: D_curve and D_velocity, for a derivation of a commutative ring. Item 2: cross_eq, over a commutative ring. Item 3: inflection_point_iff and velocity_ne_zero, over a linearly ordered commutative ring. The count of q parameters in the last sentence of item 3 is elementary; QOU.Transcendental.MassTheory.TorusInflectionReal proves that the cosine is -1 at these q parameters and that they are different; that there are no others for 0 <= t < 2 pi is the elementary part and is not in Lean. Sorry-free." },
  ],
});
