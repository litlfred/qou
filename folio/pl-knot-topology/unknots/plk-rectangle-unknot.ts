import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plk-rectangle-unknot",
  title: "Axis-parallel rectangles are unknots",
  lean: { ref: "qou:BraidKnotOctonion.Topology.PL.Unknot.rect_deltaEquiv_unknot" },
  uses: ["prop:plk-triangle-unknot", "prop:plk-drop-collinear"],
  tags: ["pl-topology", "unknot"],
});
