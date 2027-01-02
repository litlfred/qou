import { proposition } from "../../schema/builders";

/**
 * The trace equation of prop:gravity-trace-equation-dim3 fixes no value of the
 * gravitational coupling, and the action depends on the coupling, the weight
 * coefficient and the contact form only up to a common rescaling (owner card
 * 2026-12-26).
 */
export default proposition({
  label: "prop:gravitational-coupling-scale",
  title: "The gravitational coupling is a scale in contact dimension $3$",
  lean: {
    ref: "qou:QOU.GravitySpacetime.CouplingScale.coupling_is_scale",
  },
  uses: ["meqou-geometry-and-mass:prop:gravity-trace-equation-dim3", "meqou-foundations:def:q-yang-mills-levi"],
  cites: ["jerison-lee1987"],
  proofs: ["prf:gravitational-coupling-scale"],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-12-26",
      body: "Owner card 2026-12-26 12:56Z, option \"Labels, wording and Lean\". Lean proves the algebra over a commutative ring, with the rescaling rules of the Webster curvature and the curvature coefficient as the way the rescaled fields are written; those rules are the constant case of the ones used in prop:gravity-trace-equation-dim3. The passage from squares of units to all couplings of one sign uses a real square root and is in the narrative only.",
    },
  ],
  tags: ["gravity", "newton-constant", "webster-curvature", "trace-equation", "scope"],
});
