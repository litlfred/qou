import { remark } from "../../schema/builders";

export default remark({
  label: "rem:molecular-strand-partition-remark",
  title: "Strand-partitions are fixed by connectivity",
  interprets: "meqou-geometry-and-mass:def:molecular-strand-partition",
  tags: ["definition-commentary"],
  uses: [
    "meqou-geometry-and-mass:def:molecular-strand-partition",
    "ex:benzene-symmetric-projector",
  ],
});
