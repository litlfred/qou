import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pre-bloch-pentagon-quotient",
  renamedFrom: ["prop:bloch-group-quotient-construction"],
  title: "Concrete presentation of the pre-Bloch group $\\mathcal{P}(F)$ by Suslin--Rogers pentagon relations",
  lean: {
    ref: "qou:QOU.Archimedean.BlochQuotient.bloch_group_quotient_construction",
    validation: "not_checked",
  },
  uses: [],
  proofs: ["prf:pre-bloch-pentagon-quotient"],
  cites: ["bloch2000", "suslin1991"],
  tags: ["bloch-group", "free-abelian-group", "quotient-group", "pentagon-relation"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex E (`prop:bloch-group-quotient-construction`) under bean `qou-axp1` Tranche A14 (owner move-not-copy ruling, 2027-01-01); kind (`proposition`) and `validation: \"not_checked\"` preserved from source. Lean module moved alongside as `pre-bloch-pentagon-quotient.lean`.",
    },
    {
      kind: "caveat",
      body: "**Over-permissive pentagon shapes.** The older unconstrained `PentagonShape F` allowed arbitrary 5-tuples; restricting to `RogersPair F` enforces Suslin's five-term shape relations $(x, y, y/x, (1-x^{-1})/(1-y^{-1}), (1-x)/(1-y))$.",
    },
  ],
});
