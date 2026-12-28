import { chapter, section } from "../../schema/builders";

/**
 * Two Particles: Interaction. The pairing of two particles, the bond of two
 * nucleons as a commutator of two meetings, its colour reading, and the number
 * of crossings that joining costs. That the pair is joined is an assumption,
 * stated in rem:joined-pair-is-assumed.
 */
export default chapter({
  title: "Two Particles: Interaction",
  label: "chap:particle-particle-interaction",
  sections: [
    section({
      title: "The Pairing of Two Particles",
      label: "sec:two-particle-pairing",
      blocks: [
        "particle-particle-interaction-intro",
        "particle-particle-interaction-chapter-thread",
        "two-particle-pairing-intro",
        "colourless-particle-blind",
        "colourless-particle-blind-proof",
        "meetings-of-single-strands",
      ],
    }),
    section({
      title: "The Bond as a Commutator of Two Meetings",
      label: "sec:bond-as-commutator",
      blocks: [
        "bond-as-commutator-intro",
        "bond-commutator-of-meetings",
        "bond-commutator-of-meetings-proof",
        "bond-stokes-cell",
        "bond-stokes-cell-proof",
        "commutator-second-order",
        "commutator-second-order-proof",
        "bond-as-curvature",
      ],
    }),
    section({
      title: "What the Bond Reads",
      label: "sec:two-particle-reading",
      blocks: [
        "two-particle-reading-intro",
        "colourless-pair-reading",
        "two-nucleon-readings",
        "two-nucleon-readings-proof",
        "two-nucleon-reading-order",
        "two-nucleon-reading-order-proof",
        "third-order-between-nucleons",
        "facing-loop-reading",
        "facing-loop-reading-proof",
        "facing-loop-normalisation",
      ],
    }),
    section({
      title: "The Cost of Joining",
      label: "sec:cost-of-joining",
      blocks: [
        "cost-of-joining-intro",
        "joined-pair",
        "joining-cost",
        "joining-cost-proof",
        "side-by-side-least",
        "side-by-side-least-proof",
        "joined-nucleons-sixteen",
        "joined-nucleons-sixteen-proof",
        "joined-pair-is-assumed",
        "bond-least-reading",
      ],
    }),
  ],
});
