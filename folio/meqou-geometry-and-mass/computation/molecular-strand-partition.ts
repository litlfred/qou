import { definition } from "../../schema/builders";

export default definition({
  label: "def:molecular-strand-partition",
  defines: ["molecular-strand-partition"],
  title: "Strand-partition $\\lambda$ of $N$ strands",
  lean: {
    ref: "qou:QOU.Molecular.StrandPartition",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:rem:hecke-algebra-from-braiding"],
  tags: [
    "strand-partition",
    "young-subgroup",
    "composite",
    "molecular",
    "parabolic",
  ],
});
