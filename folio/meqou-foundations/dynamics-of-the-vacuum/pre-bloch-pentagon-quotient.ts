import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pre-bloch-pentagon-quotient",
  title: "Concrete presentation of the pre-Bloch group $\\mathcal{P}(F)$ by Suslin--Rogers pentagon relations",
  lean: {
    ref: "qou:QOU.Archimedean.BlochQuotient.bloch_group_quotient_construction",
    validation: "not_checked",
  },
  uses: [],
  cites: ["bloch2000", "suslin1991"],
  tags: ["bloch-group", "free-abelian-group", "quotient-group", "pentagon-relation"],
});
