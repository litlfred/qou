import { chapter, section } from "../../schema/builders";

/**
 * Chapter: One Generation. Volume II Standard Model conceptual guide (guide 5).
 *
 * Owner, 2026-12-18: Volume II explains the Standard Model for a reader with
 * only a passing acquaintance, as a tutorial in outline form that summarises
 * free courseware as a guide, not a rule, each item with a deep link
 *  (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD").
 * One statement block, the completeness of the constituents (owner 2026-12-29).
 */
export default chapter({
  title: "One Generation",
  label: "chap:sm-one-generation",
  sections: [
    section({
      title: "Reading guide",
      label: "sec:sm-og-reading-guide",
      blocks: ["sm-og-intro"],
    }),
    section({
      title: "Sixteen states",
      label: "sec:sm-og-states",
      blocks: ["sm-og-states"],
    }),
    section({
      title: "Hypercharge",
      label: "sec:sm-og-hypercharge",
      blocks: ["sm-og-hypercharge", "sm-og-example"],
    }),
    section({
      title: "Nothing missing, nothing extra",
      label: "sec:sm-og-complete",
      blocks: [
        "sm-constituents-complete",
        "sm-constituents-complete-proof",
        "sm-constituents-scope",
        "sm-completeness-as-qou-corollary",
        "sm-completeness-as-qou-corollary-proof",
        "chiral-matter-anomaly-exhaustion-and-sm-uniqueness",
        "chiral-matter-anomaly-exhaustion-and-sm-uniqueness-proof",
        "chiral-matter-anomaly-exhaustion-and-sm-uniqueness-comparison",
        "sm-new-observations",
      ],
    }),
    section({
      title: "The neutrino",
      label: "sec:sm-og-neutrino",
      blocks: [
        "sm-neutrino",
        "sm-neutrino-self-dual",
        "sm-neutrino-self-dual-proof",
        "sm-no-hidden-label",
        "sm-no-hidden-label-proof",
        "sm-neutrino-scope",
      ],
    }),
    section({
      title: "In this paper",
      label: "sec:sm-og-this-paper",
      blocks: ["sm-og-this-paper"],
    }),
    section({
      title: "Further reading",
      label: "sec:sm-og-further-reading",
      blocks: ["sm-og-reading"],
    }),
  ],
});
