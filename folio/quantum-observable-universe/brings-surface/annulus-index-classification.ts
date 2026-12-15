import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:annulus-index-classification",
  title: "Classification of two-component three-braid closures by the orientation-annulus index (conditional on hypotheses H1–H3)",
  tags: ["generation", "two-component-link", "annulus", "torus-link", "three-braid"],
  uses: ["def:orientation-annulus-index"],
  lean: { ref: "qou:QOU.BringsSurface.LinkAnnulusGenerationIndex.AnnulusHypotheses.classification", validation: "not_checked" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-11-28",
      body: "Owner ruling 2026-11-28: no citation in place of a proof. The three classical inputs are carried as named unproved hypotheses H1–H3, fields of the Lean class `AnnulusHypotheses`; the classification is derived from them sorry-free. H2 is being formalised in #10156; H1 and H3 are open in this corpus.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Hypothesis H2 is pending formalisation: the two components of the closure of any nonempty pure two-strand braid word cobound an embedded PL annulus (`QOU.MathlibExt.PL.closure_cobound`, with `bandMap_embedded` for the annulus, in draft PR #10156, not yet merged). Once it lands, H2 becomes a theorem. H1 (cabling) and H3 (parallel genus) remain open hypotheses.",
      see: "https://github.com/litlfred/qou/pull/10156",
    },
  ],
});
