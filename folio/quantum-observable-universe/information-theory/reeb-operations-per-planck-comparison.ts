import { remark } from "../../schema/builders";

export default remark({
  label: "rem:reeb-operations-per-planck-comparison",
  interprets: "prop:reeb-operations-per-planck",
  title: "Comparison of the Reeb iteration count with measurement",
  uses: ["prop:reeb-operations-per-planck"],
});
