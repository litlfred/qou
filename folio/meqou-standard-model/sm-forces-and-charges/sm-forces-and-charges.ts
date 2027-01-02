import { chapter, section } from "../../schema/builders";

/**
 * Chapter: Forces and Charges. Volume II Standard Model conceptual guide (guide 1).
 *
 * Owner, 2026-12-18: Volume II explains the Standard Model for a reader with
 * only a passing acquaintance, as a tutorial in outline form that summarises
 * free courseware as a guide, not a rule, each item with a deep link
 *  (owner 2026-12-18: card tap "Yes, both chapters"; "the existing courseware is only a GUIDE, not a RULE ... conceptual guides around particles, forces, QED, QCD").
 * Owner, 2026-12-29: "use this language to simplify Vol 2 exposition, rewrite SM in
 * terms of this". The guides use the strands, degrees and sectors of Volume I
 * (sec:vacuum-forces); def:standard-model gives the axioms.
 */
export default chapter({
  title: "Forces and Charges",
  label: "chap:sm-forces-and-charges",
  sections: [
    section({
      title: "Reading guide",
      label: "sec:sm-fc-reading-guide",
      blocks: ["sm-fc-intro"],
    }),
    section({
      title: "Three strands and three axioms",
      label: "sec:sm-fc-forces",
      blocks: ["sm-fc-forces", "standard-model", "ribbon-strands-figure", "standard-model-consequences", "standard-model-strands-suffice", "standard-model-notes"],
    }),
    section({
      title: "Charges",
      label: "sec:sm-fc-groups",
      blocks: ["sm-fc-groups", "sm-fc-example", "sm-charge", "sm-charge-proof", "sm-anomalies", "sm-anomalies-proof"],
    }),
    section({
      title: "Left and right",
      label: "sec:sm-fc-handedness",
      blocks: ["sm-fc-handedness", "sm-handedness", "sm-handedness-proof"],
    }),
    section({
      title: "What follows, and other forces",
      label: "sec:sm-fc-assumptions",
      blocks: ["sm-three-generations-complete", "sm-three-generations-complete-proof", "sm-axioms-account", "sm-fc-other-forces"],
    }),
    section({
      title: "Beyond the Standard Model",
      label: "sec:sm-beyond",
      blocks: ["beyond-by-relation", "strands-joined", "strands-joined-proof", "joined-strands-su5", "further-line", "further-line-proof", "sm-beyond-table"],
    }),
    section({
      title: "In this paper",
      label: "sec:sm-fc-this-paper",
      blocks: ["sm-fc-this-paper"],
    }),
    section({
      title: "Further reading",
      label: "sec:sm-fc-further-reading",
      blocks: ["sm-fc-reading"],
    }),
    section({
      title: "A beyond-the-Standard-Model threshold theorem",
      label: "sec:sm-fc-beyond-sm",
      blocks: [
        "sm-fc-beyond-sm-intro",
        "coupled-qou-beyond-sm-predictive-system",
        "coupled-qou-beyond-sm-predictive-system-proof",
        "nonabelian-koszul-and-generic-strand-pullback",
        "nonabelian-koszul-and-generic-strand-pullback-proof",
        "generic-qou-asymptotic-freedom-banks-zaks-hierarchy",
        "generic-qou-asymptotic-freedom-banks-zaks-hierarchy-proof",
      ],
    }),
  ],
});
