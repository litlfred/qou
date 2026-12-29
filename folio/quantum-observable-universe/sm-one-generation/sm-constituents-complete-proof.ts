import { proof } from "../../schema/builders";

export default proof({
  of: "prop:sm-constituents-complete",
  label: "prf:sm-constituents-complete",
  title: "Proof that the list of constituents is complete",
  lean: { ref: "qou:QOU.StandardModel.Axioms.complete", validation: "leanok" },
  uses: ["prop:sm-constituents-complete", "prop:phase-or-force", "prop:sector-independence", "def:strand-degree", "def:standard-model", "prop:sm-charge", "prop:elementary-strand-force", "prop:independent-strands-meet"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (project chat, 05:06 ET): \"with 'Pull all definitions back to the category' that also lets us show completeness for SM of identified constituents\". Relative to the assumptions table rem:sm-fc-assumptions, since replaced by the axioms of def:standard-model; the operator-level comparison is prop:qou-flat-d4-operator-exhaustion. Epic qou-x2v3." },
  ],
});
