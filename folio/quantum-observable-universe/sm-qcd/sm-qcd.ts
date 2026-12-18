import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Colour: QCD. Volume II Standard Model conceptual guide (guide 3).
 *
 * Owner, 2026-12-18: Volume II explains the Standard Model for a reader with
 * only a passing acquaintance, as a tutorial in outline form that summarises
 * free courseware as a guide, not a rule, each item with a deep link
 *  (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD").
 * Prose only: no statement block is added or changed.
 */
export default chapter({
  title: "Colour: QCD",
  label: "chap:sm-qcd",
  sections: [
    section({
      title: "Reading this chapter",
      label: "sec:sm-qcd-reading-guide",
      blocks: ["sm-qcd-intro"],
    }),
    section({
      title: "Colour and gluons",
      label: "sec:sm-qcd-colour",
      blocks: ["sm-qcd-colour"],
    }),
    section({
      title: "Confinement",
      label: "sec:sm-qcd-confinement",
      blocks: ["sm-qcd-confinement", "sm-qcd-example"],
    }),
    section({
      title: "In this paper",
      label: "sec:sm-qcd-this-paper",
      blocks: ["sm-qcd-this-paper"],
    }),
    section({
      title: "Further reading",
      label: "sec:sm-qcd-further-reading",
      blocks: ["sm-qcd-reading"],
    }),
  ],
});
