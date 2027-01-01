import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:clausen-unit-circle-pentagon",
  title: "The unit-circle five-term relation reduces to the Clausen duplication formula",
  lean: {
    ref: "qou:QOU.Archimedean.Cl2PentagonUnitCircle.pentagonSum_eq",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:clausen-unit-circle-pentagon"],
  cites: ["zagier1986"],
  tags: ["dilogarithm", "clausen", "five-term-relation"],
});
