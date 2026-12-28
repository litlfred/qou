import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-triality-selection",
  title: "Colour-neutral composites are exactly mesons and baryons",
  lean: {
    ref: "qou:QOU.Eightfold.TrialitySelectionRule.colour_triality_selection",
  },
  uses: ["prop:singlet-criterion"],
  tags: ["eightfold-way", "colour", "triality", "confinement"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Eightfold.TrialitySelectionRule.colour_triality_selection. Axioms propext, Classical.choice, Quot.sound at most. Issue #21160." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 9). Covers TrialitySelectionRule (statement and proof). Sorry-free." },
    { kind: "note", date: "2026-12-27", body: "That neutrality is equivalent to containing a singlet was cited; it is now prop:singlet-criterion (bean qou-sgcr)." },
  ],
});
