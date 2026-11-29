import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plk-embedded-of-meets-properly",
  title: "Embeddedness is a statement about pairs of triangles",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.TriangleComplex.TriComplex.embedded_of_meetsProperly" },
  uses: ["def:plk-triangle-complex"],
  tags: ["pl-topology", "surface"],
});
