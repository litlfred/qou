import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-ladder-annulus-index",
  title: "The charged-lepton ladder takes the three values of the orientation-annulus index",
  tags: ["generation", "leptons", "annulus", "two-component-link", "three-braid", "alexander-polynomial"],
  lean: { ref: "qou:QOU.BringsSurface.LinkAnnulusGenerationIndex.ladder_genIndex", validation: "not_checked" },
  uses: ["def:orientation-annulus-index", "prop:annulus-index-classification", "rem:knot-particle-dictionary"],
  cites: ["rolfsen", "kawauchi1996", "murasugi1996"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-28",
      body: "The formal sibling takes the two-variable Alexander polynomials of the three links as tabulated input, reads off the oriented genera from their spans, and evaluates the index by `decide`. The span-equals-genus step (alternating links, or fibred homogeneous-braid closures) is cited, not formalised. No measured value enters.",
    },
  ],
});
