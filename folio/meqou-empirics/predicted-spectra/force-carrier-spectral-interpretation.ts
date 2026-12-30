import { remark } from "../../schema/builders";

export default remark({
  label: "rem:force-carrier-spectral-interpretation",
  uses: ["meqou-standard-model:rem:force-knot-identification"],
  title:
    "Force-carrier sector has no degrees of freedom",
  interprets: "meqou-standard-model:prop:force-carrier-bring-uniqueness",
  tags: [
    "interpretation",
    "force-carrier",
    "topological-invariant",
    "no-fitting",
  ],
});
