import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-knot-inflections",
  title: "All inflections of the standard torus knots",
  lean: {
    ref: "qou:QOU.Mass.TorusKnotInflections.inflection_point_iff",
  },
  uses: [],
  tags: ["torus-knots", "total-curvature", "framing"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Issue #20704, bean qou-tkin. Module QOU.MassTheory.TorusKnotInflections. Item 1: D_curve and D_velocity, for a derivation of a commutative ring. Item 2: cross_eq, over a commutative ring. Item 3: inflection_point_iff and velocity_ne_zero, over a linearly ordered commutative ring. The count of q parameters in the last sentence of item 3 is elementary; QOU.Transcendental.MassTheory.TorusInflectionReal has the values of the cosine there and that the parameters are different. Sorry-free." },
  ],
});
