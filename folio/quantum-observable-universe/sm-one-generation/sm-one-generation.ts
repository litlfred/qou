import { chapter, section } from "../../schema/builders";

/**
 * Chapter: One Generation of Matter. Volume II Standard Model conceptual guide (guide 5).
 *
 * Owner, 2026-12-18: Volume II explains the Standard Model for a reader with
 * only a passing acquaintance, as a tutorial in outline form that summarises
 * free courseware as a guide, not a rule, each item with a deep link
 *  (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD").
 * Prose only: no statement block is added or changed.
 */
export default chapter({
  title: "One Generation of Matter",
  label: "chap:sm-one-generation",
  sections: [
    section({
      title: "Reading this chapter",
      label: "sec:sm-og-reading-guide",
      blocks: ["sm-og-intro"],
    }),
    section({
      title: "Sixteen states",
      label: "sec:sm-og-states",
      blocks: ["sm-og-states"],
    }),
    section({
      title: "Hypercharge and electric charge",
      label: "sec:sm-og-hypercharge",
      blocks: ["sm-og-hypercharge", "sm-og-example"],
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
