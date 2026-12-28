import { remark } from "../../schema/builders";

export default remark({
  label: "rem:pairing-cases",
  title: "What the pairing covers and what is chosen",
  tags: ["category-theory", "ribbon", "pairing", "dirac", "pre-transcription"],
  interprets: "def:categorical-pairing",
  uses: ["def:categorical-pairing", "prop:categorical-pairing-forms", "prop:pairing-one-exchange", "prop:braiding-dirac-twist-defect", "def:categorical-dirac-operator"],
  cites: ["joyal1993"],
  authorNotes: [
    { kind: "note", date: "2026-12-28", body: "The graded example is checked by hand, not in Lean. Coverage of the whole chain from action to selection, folding and the Stokes theorem is tracked in bean qou-bs8c." },
  ],
});
