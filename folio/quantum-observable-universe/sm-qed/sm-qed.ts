import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Light and Charge: QED. Volume II Standard Model conceptual guide (guide 2).
 *
 * Owner, 2026-12-18: Volume II explains the Standard Model for a reader with
 * only a passing acquaintance, as a tutorial in outline form that summarises
 * free courseware as a guide, not a rule, each item with a deep link
 *  (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD").
 * Prose only: no statement block is added or changed.
 */
export default chapter({
  title: "Light and Charge: QED",
  label: "chap:sm-qed",
  sections: [
    section({
      title: "Reading this chapter",
      label: "sec:sm-qed-reading-guide",
      blocks: ["sm-qed-intro"],
    }),
    section({
      title: "Charge, phase and the photon",
      label: "sec:sm-qed-exchange",
      blocks: ["sm-qed-exchange"],
    }),
    section({
      title: "One vertex",
      label: "sec:sm-qed-vertex",
      blocks: ["sm-qed-vertex", "sm-qed-example"],
    }),
    section({
      title: "In this paper",
      label: "sec:sm-qed-this-paper",
      blocks: ["sm-qed-this-paper"],
    }),
    section({
      title: "Further reading",
      label: "sec:sm-qed-further-reading",
      blocks: ["sm-qed-reading"],
    }),
  ],
});
