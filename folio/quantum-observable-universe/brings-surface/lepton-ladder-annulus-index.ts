import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-ladder-annulus-index",
  title: "The charged-lepton ladder takes the three values of the orientation-annulus index",
  tags: ["generation", "leptons", "annulus", "two-component-link", "three-braid", "alexander-polynomial"],
  lean: { ref: "qou:QOU.BringsSurface.LinkAnnulusGenerationIndex.ladder_genIndex_of_span", validation: "not_checked" },
  uses: ["def:orientation-annulus-index", "prop:annulus-index-classification", "rem:knot-particle-dictionary"],
  cites: ["rolfsen"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "Owner ruling 2026-11-28: no citation in place of a proof. The span-equals-genus step is carried as the named hypothesis H4 (Lean class `LadderSpanHypothesis`); the index values are derived from it. The Alexander polynomials are tabulated input, and the least-crossing statement is read from the link table, not proved. No measured value enters.",
    },
  ],
});
