import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:thrice-punctured-exceptional-divisor",
  title: "$R$-points of the thrice-punctured exceptional divisor $\\mathbb{P}(V) \\setminus \\{0, 1, \\infty\\}$",
  uses: ["def:exceptional-divisor"],
  proofs: ["prf:thrice-punctured-exceptional-divisor"],
  cites: ["kim2005-motivic-siegel"],
  lean: {
    ref: "qou:QOU.MassTheory.ThricePuncturedLineHalf.framed_weight_eq",
    validation: "leanok",
  },
  tags: [
    "exceptional-divisor",
    "thrice-punctured-line",
    "unit-equation",
    "motivic-chabauty",
    "framed-weight",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Wires the existing pure [CommRing R] module `QOU.MassTheory.ThricePuncturedLineHalf` (`no_int_points`, `one_sub_mem`, `inv_mem`, `neg_one_mem_iff`, `two_mem`, `half_mem`, `neg_qsq_mem`, `framed_weight_eq`) directly onto `def:exceptional-divisor` alongside Kim (2005) `kim2005-motivic-siegel`.",
    },
  ],
});
