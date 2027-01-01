import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:clausen-unit-circle-pentagon",
  renamedFrom: ["prop:cl2-pentagon-unit-circle"],
  title: "The unit-circle five-term relation reduces to the Clausen duplication formula",
  lean: {
    ref: "qou:QOU.Archimedean.Cl2PentagonUnitCircle.pentagonSum_eq",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:clausen-unit-circle-pentagon"],
  cites: ["zagier1986"],
  tags: ["dilogarithm", "clausen", "five-term-relation"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex E (`prop:cl2-pentagon-unit-circle`) under bean `qou-axp1` Tranche A14 (owner move-not-copy ruling, 2027-01-01); kind (`proposition`) and `validation: \"leanok\"` preserved from source.",
    },
  ],
});
