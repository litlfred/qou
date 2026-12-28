import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:germ-commutator-q-curvature-conjecture",
  title: "Independent fermionic observations at a point disagree",
  uses: ["prop:germ-commutator-q-curvature", "def:probe-increment", "rem:two-observer-parallelogram"],
  tags: ["observation", "q-connection", "curvature", "fermion", "conditional"],
  tracking: ["qou-a0bs"],
});
