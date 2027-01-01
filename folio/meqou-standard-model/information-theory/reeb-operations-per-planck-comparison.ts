import { remark } from "../../schema/builders";

export default remark({
  label: "rem:reeb-operations-per-planck-comparison",
  interprets: "meqou-geometry-and-mass:prop:reeb-operations-per-planck",
  title: "Comparison of the Reeb iteration count with measurement",
  uses: ["meqou-geometry-and-mass:prop:reeb-operations-per-planck"],
});
