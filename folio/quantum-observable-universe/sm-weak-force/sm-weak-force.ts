import { chapter, section } from "../../schema/builders";

/**
 * Chapter: The Weak Force. Volume II Standard Model conceptual guide (guide 4).
 *
 * Owner, 2026-12-18: Volume II explains the Standard Model for a reader with
 * only a passing acquaintance, as a tutorial in outline form that summarises
 * free courseware as a guide, not a rule, each item with a deep link
 *  (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD").
 * Prose only: no statement block is added or changed.
 */
export default chapter({
  title: "The Weak Force",
  label: "chap:sm-weak-force",
  sections: [
    section({
      title: "Reading this chapter",
      label: "sec:sm-wk-reading-guide",
      blocks: ["sm-wk-intro"],
    }),
    section({
      title: "W and Z",
      label: "sec:sm-wk-carriers",
      blocks: ["sm-wk-carriers"],
    }),
    section({
      title: "Only the left",
      label: "sec:sm-wk-handedness",
      blocks: ["sm-wk-handedness"],
    }),
    section({
      title: "Where the mass comes from",
      label: "sec:sm-wk-higgs",
      blocks: ["sm-wk-higgs"],
    }),
    section({
      title: "In this paper",
      label: "sec:sm-wk-this-paper",
      blocks: ["sm-wk-this-paper"],
    }),
    section({
      title: "Further reading",
      label: "sec:sm-wk-further-reading",
      blocks: ["sm-wk-reading"],
    }),
  ],
});
