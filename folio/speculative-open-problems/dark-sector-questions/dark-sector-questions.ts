import { chapter, section } from "../../schema/builders";

export default chapter({
  title: "Open Questions on a Dark Sector",
  label: "chap:dark-sector-questions",
  sections: [
    section({
      title: "The sum over all particles",
      label: "sec:sum-over-all-particles",
      blocks: [
        "dark-sector-questions-intro",
        "generic-qou-supertrace-diophantine-and-veltman",
        "generic-qou-supertrace-diophantine-and-veltman-proof",
        "generic-qou-supertrace-diophantine-and-veltman-comparison",
      ],
    }),
    section({
      title: "Other numbers of colours",
      label: "sec:other-numbers-of-colours",
      blocks: [
        "confinement-for-other-numbers-of-colours",
      ],
    }),
  ],
});
