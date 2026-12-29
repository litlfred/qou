import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-constituents-complete",
  title: "Completeness of the constituents of the Standard Model",
  tags: ["sector", "force", "completeness", "one-generation", "exterior-power"],
  proofs: ["prf:sm-constituents-complete"],
  lean: { ref: "qou:QOU.StandardModel.Axioms.complete", validation: "leanok" },
  uses: ["def:standard-model", "rem:sm-axioms-account", "meqou-foundations:def:exterior-states", "meqou-foundations:prop:phase-or-force", "meqou-foundations:prop:sector-independence", "meqou-foundations:prop:raising-maps", "prop:sm-charge", "meqou-foundations:prop:elementary-strand-force", "meqou-foundations:prop:independent-strands-meet"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (project chat, 05:06 ET): \"with 'Pull all definitions back to the category' that also lets us show completeness for SM of identified constituents\". Relative to the assumptions table rem:sm-fc-assumptions, since replaced by the axioms of def:standard-model; the operator-level comparison is prop:qou-flat-d4-operator-exhaustion. Epic qou-x2v3." },
  ],
});
