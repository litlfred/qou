import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sm-constituents-complete",
  title: "Completeness of the constituents, given the strands",
  tags: ["sector", "force", "completeness", "one-generation", "exterior-power"],
  proofs: ["prf:sm-constituents-complete"],
  lean: { ref: "qou:QOU.StandardModel.StrandGrid.constituents_complete", validation: "leanok" },
  uses: ["def:standard-model-sectors", "def:exterior-states", "prop:phase-or-force", "prop:sector-independence", "prop:raising-maps"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (project chat, 05:06 ET): \"with 'Pull all definitions back to the category' that also lets us show completeness for SM of identified constituents\". Relative to the assumptions table rem:sm-fc-assumptions; the operator-level comparison is prop:qou-flat-d4-operator-exhaustion. Epic qou-x2v3." },
  ],
});
