import { definition } from "../../schema/builders";

export default definition({
  label: "def:orientation-annulus-index",
  title: "Orientation-annulus index of a two-component link",
  tags: ["generation", "two-component-link", "annulus", "orientation", "seifert-surface", "leptons"],
  defines: ["orientation-annulus-index"],
  lean: { ref: "qou:QOU.BringsSurface.LinkAnnulusGenerationIndex.genIndex", validation: "not_checked" },
  uses: ["rem:knot-particle-dictionary"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Not a generation criterion for the ruled lepton words: the tau closure $T(2,6)$ (word $\\sigma_0^6\\sigma_1^{-1}$) has index $1$, the same as the muon closure $T(2,4)$, so the index does not separate the muon from the tau (audit docs/audits/2026-12-18-tau-word-sweep.md). It is kept as a definition because the classification cites it. The formal sibling encodes the index on the pair of oriented Seifert genera.",
    },
  ],
});
