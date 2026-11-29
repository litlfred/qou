import { definition } from "../../schema/builders";

export default definition({
  label: "def:plk-triangle-complex",
  title: "Triangle complexes and their embedded realizations",
  defines: ["triangle-complex", "embedded-realization", "meet-properly"],
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.TriangleComplex.TriComplex.Embedded" },
  cites: ["lickorish1997"],
  tags: ["pl-topology", "surface"],
});
