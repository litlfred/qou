import { chapter, section } from "../../schema/builders";

/**
 * Chapter: One strand of any degree.
 *
 * The general theory, one short section per piece (definition, example,
 * theorem, meaning), for a strand of degree k over a commutative ring. It
 * names no particle and proves nothing twice: each statement links to the
 * page that has the proof. M is the double crossing throughout, T is time.
 */
export default chapter({
  title: "One Strand of Any Degree",
  label: "chap:one-strand-of-any-degree",
  sections: [
    section({
      title: "Time",
      label: "sec:strand-time",
      blocks: [
        "strand-chapter-intro",
        "strand-time",
      ],
    }),
    section({
      title: "The aether",
      label: "sec:strand-aether",
      blocks: [
        "strand-aether",
      ],
    }),
    section({
      title: "Antistrand, cap and cup",
      label: "sec:strand-antistrand",
      blocks: [
        "strand-antistrand",
      ],
    }),
    section({
      title: "Crossing, the parameter q, and exclusion",
      label: "sec:strand-crossing",
      blocks: [
        "strand-crossing",
      ],
    }),
    section({
      title: "The Koszul pair and the Dirac operator",
      label: "sec:strand-dirac",
      blocks: [
        "strand-dirac",
      ],
    }),
    section({
      title: "The volume form",
      label: "sec:strand-volume-form",
      blocks: [
        "strand-volume-form",
      ],
    }),
    section({
      title: "Laws of motion",
      label: "sec:strand-laws",
      blocks: [
        "strand-laws",
      ],
    }),
    section({
      title: "Carrier, phase and force",
      label: "sec:strand-phase-force",
      blocks: [
        "strand-phase-force",
      ],
    }),
    section({
      title: "Trace and mass",
      label: "sec:strand-trace-mass",
      blocks: [
        "strand-trace-mass",
      ],
    }),
    section({
      title: "Two strands together",
      label: "sec:strand-two-together",
      blocks: [
        "strand-two-together",
      ],
    }),
    section({
      title: "Where the hyperbolic volume comes from",
      label: "sec:strand-hyperbolic-volume",
      blocks: [
        "strand-hyperbolic-volume",
      ],
    }),
  ],
});
