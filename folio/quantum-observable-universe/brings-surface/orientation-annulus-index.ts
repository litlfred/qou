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
      date: "2026-11-28",
      body: "Candidate generation criterion, proposed after the charged-lepton ladder was fixed (owner ruling 2026-11-28). It is recorded as a definition so the classification and the conjecture can cite it; adopting it as the generation count is the owner's decision (ident:annulus-index-generation-count). The formal sibling encodes the index on the pair of oriented Seifert genera, which is what the ladder computation needs.",
      see: "https://github.com/litlfred/qou/pull/10137",
    },
  ],
});
