import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:algebraic-filter-classification",
  label: "rem:algebraic-filter",
  title: "The algebraic filter",
  tags: ["fermion", "boson", "algebraic-filter", "curvature"],
  uses: [
    "rem:weight-space-decomposition",
    "def:algebraic-filter-classification",
  ],
});
