import { remark } from "../../schema/builders";

export default remark({
  label: "rem:force-carrier-spectral-interpretation",
  uses: ["rem:force-knot-identification"],
  title:
    "Force-carrier sector has no degrees of freedom",
  interprets: "prop:force-carrier-bring-uniqueness",
  tags: [
    "interpretation",
    "force-carrier",
    "topological-invariant",
    "no-fitting",
  ],
});
