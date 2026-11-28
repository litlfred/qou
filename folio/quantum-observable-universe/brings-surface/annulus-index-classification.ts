import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:annulus-index-classification",
  title: "Classification of two-component three-braid closures by the orientation-annulus index",
  tags: ["generation", "two-component-link", "annulus", "torus-link", "three-braid"],
  uses: ["def:orientation-annulus-index"],
  cites: ["rolfsen", "murasugi1996", "kawauchi1996"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body: "The proof is classical knot theory and is written in the narrative only. The finite part (the torus-link genera for twist numbers 1 to 8, computed from the braid word and, for 1 to 3, also from the Alexander span) is checked in `QOU/BringsSurface/LinkAnnulusGenerationIndex.lean`; the cabling argument for the converse is not formalised.",
    },
  ],
});
