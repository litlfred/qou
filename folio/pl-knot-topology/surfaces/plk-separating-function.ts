import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plk-separating-function",
  title: "Reduction to a separating wall",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.TriangleComplex.meetsProperly_of_sep" },
  uses: ["def:plk-triangle-complex"],
  tags: ["pl-topology", "surface"],
});
