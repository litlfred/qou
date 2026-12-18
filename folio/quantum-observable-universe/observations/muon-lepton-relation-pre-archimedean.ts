import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:muon-lepton-relation-pre-archimedean",
  title: "The lepton relation for the muon before the archimedean step",
  lean: { ref: "qou:QOU.MassTheory.MuonRelation.MuonBlochRelation.toLeptonRelation" },
  uses: [
    "conj:muon-lepton-relation",
    "prop:pre-archimedean-figure-eight-bloch-class",
    "rem:vol41-from-connector",
  ],
  cites: ["neumann-zagier1985", "suslin1991", "zagier-dilogarithm"],
  tags: ["muon", "cal-q", "bloch-group", "pre-archimedean", "ring-first"],
  proofs: ["prf:muon-lepton-relation-pre-archimedean"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner card 2026-12-15, \"Yes: Bloch class + restated premise\" (thread \"Build the muon premise instance\"), after the owner's \"archimedian limit?   Vol(4_1) pre-archimedan\" and \"motivic approach?\". Lean `QOU/MassTheory/MuonBlochRelation.lean`: lean-direct exit 0, sorry-free, axioms propext, Classical.choice, Quot.sound. The restated premise has no instance; conj:muon-lepton-relation stays a conjecture and the muon row stays Conditional. Audit docs/audits/2026-12-15-muon-premise-instance.md. Bean qou-sd9s.",
    },
  ],
});
