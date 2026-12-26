import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-triality-selection",
  title: "Colour-neutral composites are exactly mesons and baryons",
  lean: {
    ref: "qou:QOU.Eightfold.TrialitySelectionRule.neutral_decomposition",
  },
  uses: ["prop:flavour-colour-object-gates-blind"],
  cites: ["fulton-harris1991"],
  tags: ["eightfold-way", "colour", "triality", "confinement"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb group 9). Covers TrialitySelectionRule (statement and proof). Sorry-free." },
  ],
});
