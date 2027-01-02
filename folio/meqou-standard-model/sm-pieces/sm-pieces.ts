import { chapter, section } from "../../schema/builders";

/**
 * Chapter: The pieces, for V, W and L.
 *
 * Applies each section of "One strand of any degree" (Volume I) to the three
 * strands of axioms S0 to S2. It names no measured value. Statements link to
 * the page with the proof; the turn of an exterior state is argued in place.
 */
export default chapter({
  title: "The Pieces, for V, W and L",
  label: "chap:sm-pieces",
  sections: [
    section({
      title: "What the axioms put in",
      label: "sec:pieces-axioms",
      blocks: ["pieces-axioms"],
    }),
    section({
      title: "Time",
      label: "sec:pieces-time",
      blocks: ["pieces-time"],
    }),
    section({
      title: "The antistrand",
      label: "sec:pieces-antistrand",
      blocks: ["pieces-antistrand"],
    }),
    section({
      title: "Crossing and exclusion",
      label: "sec:pieces-exclusion",
      blocks: ["pieces-exclusion"],
    }),
    section({
      title: "The Dirac operator",
      label: "sec:pieces-dirac",
      blocks: ["pieces-dirac"],
    }),
    section({
      title: "Volume form, neutral composites and laws",
      label: "sec:pieces-volume-form",
      blocks: ["pieces-volume-form", "matter-without-roots", "matter-without-roots-proof", "strength-of-the-line", "strength-of-the-line-proof", "strength-of-the-line-reading", "field-of-light"],
    }),
    section({
      title: "Phase and force",
      label: "sec:pieces-phase-force",
      blocks: ["pieces-phase-force"],
    }),
    section({
      title: "Several strands together: one generation",
      label: "sec:pieces-generation",
      blocks: ["pieces-generation"],
    }),
    section({
      title: "Closing up",
      label: "sec:pieces-closing",
      blocks: ["pieces-closing"],
    }),
    section({
      title: "Hyperbolic volume",
      label: "sec:pieces-hyperbolic-volume",
      blocks: ["pieces-hyperbolic-volume"],
    }),
  ],
});
