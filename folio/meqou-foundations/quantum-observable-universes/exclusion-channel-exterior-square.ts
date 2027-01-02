import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:exclusion-channel-exterior-square",
  renamedFrom: ["prop:fermi-pair-wedge"],
  title: "Exclusion-channel exchange places a strand pair in the exterior square $\\Lambda^2 R^5$",
  lean: {
    ref: "qou:QOU.EightfoldWay.FermiPairWedge.fermi_pair_wedge",
  },
  uses: ["prop:split-bundle-five-unique"],
  tags: ["exterior-algebra", "exclusion-channel", "levi-grading", "split-bundle"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref names one theorem that states every item of the block: QOU.EightfoldWay.FermiPairWedge.fermi_pair_wedge. Axioms propext, Classical.choice, Quot.sound at most. Issue #21117." },
    { kind: "status", date: "2026-11-27", body: "Sorry-free (`FermiPairWedge.lean`). Inputs stated: antisymmetric (Fermi) exchange, one strand for 5bar and one strand pair for Lambda^2 5, and vanishing cubic trace." },
  ],
});
