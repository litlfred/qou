import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:clausen-unit-circle-pentagon",
  renamedFrom: ["prop:cl2-pentagon-unit-circle"],
  title: "The unit-circle five-term relation reduces to the Clausen duplication formula",
  lean: {
    ref: "qou:QOU.Archimedean.Cl2PentagonUnitCircle.cl2_pentagon_every_item",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:clausen-unit-circle-pentagon"],
  cites: ["zagier1986"],
  tags: ["dilogarithm", "clausen", "five-term-relation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Archimedean.Cl2PentagonUnitCircle.cl2_pentagon_every_item (QOU/Transcendental/MassTheory/Cl2PentagonEveryItem.lean); before, it named pentagonSum_eq only. Items 1 and 2 and the duplication formula in one theorem. Axioms propext, Classical.choice, Quot.sound at most. Issue #21388." },
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex E (`prop:cl2-pentagon-unit-circle`) under bean `qou-axp1` Tranche A14 (owner move-not-copy ruling, 2027-01-01); kind (`proposition`) and `validation: \"leanok\"` preserved from source.",
    },
  ],
});
