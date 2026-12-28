import { remark } from "../../schema/builders";

export default remark({
  label: "rem:bond-as-curvature",
  title: "The bond as curvature",
  interprets: "lem:commutator-second-order",
  uses: ["lem:commutator-second-order", "prop:bond-commutator-of-meetings"],
  tags: ["curvature", "nucleon-bond"],
});
