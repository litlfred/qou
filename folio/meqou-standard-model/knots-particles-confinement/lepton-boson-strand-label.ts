import { remark } from "../../schema/builders";

export default remark({
  label: "rem:lepton-boson-strand-label",
  lean: { ref: "qou:QOU.MassTheory.AnnularLabelStrandCount.muon_label_ne_W" },
  title: "Telling the muon and tau from the W and Z on the same torus links",
  uses: [
    "def:annular-particle-label",
    "ident:electroweak-higgs-torus-link-triplet",
    "prop:three-generations-even-ladder",
  ],
  tags: ["lepton", "electroweak", "annulus", "named-choice", "conditional"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body:
        "Owner, verbatim (01:43Z 2026-12-07): \"Fix issues and resolving anomalies\", read as option C of the card on the lepton/boson label (thread \"Force hypercharge and generation count from anomalies\"; issue #12662; PR #12663). Conditional on N31 and on the cited winding grading of the annular skein (Lean class AnnularLabelGraded, no instance). No number moves. Audit: docs/audits/2026-12-07-anomaly-forcing-lepton-number-generations.md.",
    },
  ],
});
