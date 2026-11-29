import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plk-triangle-unknot",
  title: "Triangles are unknots",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.Unknot.tri_deltaEquiv_unknot" },
  uses: ["def:plk-unknot", "prop:plk-path-of-simple-polygons"],
  tags: ["pl-topology", "unknot"],
});
